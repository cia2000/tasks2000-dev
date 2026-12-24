#!/usr/bin/env python3
"""Comprobación Flutter contra API y MongoDB efímeros, sin usar datos de desarrollo."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import socket
import subprocess
import time
from datetime import datetime, timezone
from urllib.error import URLError
from urllib.request import ProxyHandler, build_opener
from uuid import uuid4
from intermediario_c2 import FaultProxy

ROOT = Path(__file__).resolve().parents[5]
CLIENT = ROOT / "dev/clients/flutter"
BACKEND = ROOT / "dev/backend/data-service"
HTTP = build_opener(ProxyHandler({}))


def port():
    with socket.socket() as sock:
        sock.bind(("127.0.0.1", 0))
        return sock.getsockname()[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--api-python", required=True)
    parser.add_argument("--output", required=True, help="Directorio de evidencia nuevo")
    parser.add_argument("--faults", action="store_true", help="Ejecutar pruebas de interrupción con intermediario local")
    args = parser.parse_args()
    output = Path(args.output).resolve()
    output.mkdir(parents=True, exist_ok=False)
    container = process = proxy = None
    result = {"started": datetime.now(timezone.utc).isoformat(), "status": "failed"}
    api_log = (output / "api.log").open("w")
    try:
        container = subprocess.check_output([
            "docker", "run", "-d", "--rm", "--pull=never",
            "--name", "tasks2000-c2client-" + uuid4().hex,
            "-p", "127.0.0.1::27017", "mongo:8.0",
        ], text=True).strip()
        address = subprocess.check_output(["docker", "port", container, "27017/tcp"], text=True).strip()
        mongo_port = int(address.rsplit(":", 1)[1])
        api_port = port()
        base = f"http://127.0.0.1:{api_port}"
        database = "tasks2000_client_test_" + uuid4().hex
        environment = dict(
            os.environ,
            MONGODB_URI=f"mongodb://127.0.0.1:{mongo_port}/?serverSelectionTimeoutMS=2000",
            MONGODB_DATABASE=database,
            APPOINTMENT_TIME_ZONE="Europe/Madrid",
        )
        process = subprocess.Popen(
            [args.api_python, "-m", "uvicorn", "app.main:app", "--host", "127.0.0.1", "--port", str(api_port)],
            cwd=BACKEND, env=environment, stdout=api_log, stderr=subprocess.STDOUT,
        )
        for _ in range(100):
            if process.poll() is not None:
                raise RuntimeError("La API de prueba terminó durante el arranque")
            try:
                with HTTP.open(base + "/health/ready", timeout=1) as response:
                    if json.load(response) == {"status": "ok"}:
                        break
            except (OSError, URLError):
                pass
            time.sleep(0.1)
        else:
            raise RuntimeError("La API de prueba no alcanzó el estado listo")
        if args.faults:
            proxy = FaultProxy(api_port)
            proxy.start()
        test_path = (
            "test/integration/cycle2_faults_test.dart" if args.faults
            else "test/integration/cycle2_real_service_test.dart"
        )
        command = ["flutter", "test", "--no-pub", f"--dart-define=C2_TEST_API={base}"]
        if proxy:
            command.append(f"--dart-define=C2_PROXY_API={proxy.url}")
        command.append(test_path)
        completed = subprocess.run(command, cwd=CLIENT, text=True, capture_output=True, timeout=180)
        (output / "flutter-test.txt").write_text(completed.stdout + completed.stderr)
        print(completed.stdout, end="")
        if completed.stderr:
            print(completed.stderr, end="")
        result.update(
            command=command, exit_code=completed.returncode, database=database,
            source_hashes={
                str(path.relative_to(ROOT)): hashlib.sha256(path.read_bytes()).hexdigest()
                for root in (CLIENT / "lib", BACKEND / "app")
                for path in sorted(root.rglob("*"))
                if path.suffix in (".dart", ".py")
            },
            test_sha256=hashlib.sha256((CLIENT / test_path).read_bytes()).hexdigest(),
            head=subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT, text=True).strip(),
        )
        if completed.returncode:
            raise RuntimeError("Falló la prueba Flutter; consulta flutter-test.txt")
        if proxy:
            with proxy.lock:
                events = list(proxy.events)
            posts = [event for event in events if event.get("method") == "POST"
                     and event.get("path") == "/api/v1/appointments"]
            if len(posts) != 1 or posts[0].get("event") != "response_dropped" or posts[0].get("upstream_status") != 201:
                raise RuntimeError(f"No se observó exactamente una creación con respuesta perdida: {posts}")
            if not any(event.get("event") == "offline" for event in events):
                raise RuntimeError("No se observó ninguna consulta interrumpida")
            result["fault_checks"] = "Una creación 201 con respuesta perdida y una consulta interrumpida"
        result["status"] = "passed"
    finally:
        if proxy is not None:
            proxy.close()
            proxy.save(output / "intermediario.json")
        if process is not None:
            process.terminate()
            try:
                process.wait(timeout=10)
            except subprocess.TimeoutExpired:
                process.kill()
                process.wait()
        api_log.close()
        if container is not None:
            cleanup = subprocess.run(["docker", "rm", "-f", container], text=True, capture_output=True)
            result["container_cleanup_exit_code"] = cleanup.returncode
            if cleanup.returncode:
                result["status"] = "failed"
                print("No se pudo retirar el contenedor de prueba:", container, cleanup.stderr)
        result["finished"] = datetime.now(timezone.utc).isoformat()
        (output / "resultados.json").write_text(json.dumps(result, indent=2, ensure_ascii=False) + "\n")
    if result["status"] != "passed":
        raise SystemExit(1)


if __name__ == "__main__":
    main()
