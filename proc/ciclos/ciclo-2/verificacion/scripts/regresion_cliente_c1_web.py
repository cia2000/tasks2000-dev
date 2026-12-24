#!/usr/bin/env python3
"""Regresión web C1 con API y MongoDB temporales; no usa la base de desarrollo."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import socket
import subprocess
import sys
import tempfile
import traceback
from datetime import datetime, timezone
from urllib.request import ProxyHandler, Request, build_opener
from uuid import uuid4

from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
from selenium.webdriver.common.keys import Keys
from selenium.webdriver.support.ui import WebDriverWait


ROOT = Path(__file__).resolve().parents[5]
CLIENT = ROOT / "dev/clients/flutter"
BACKEND = ROOT / "dev/backend/data-service"
HTTP = build_opener(ProxyHandler({}))


def free_port():
    with socket.socket() as sock:
        sock.bind(("127.0.0.1", 0))
        return sock.getsockname()[1]


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--api-python", required=True, help="Intérprete Python del servicio con dependencias instaladas")
    parser.add_argument("--chromedriver", required=True, help="Ejecutable ChromeDriver compatible con Chrome")
    parser.add_argument("--output", required=True, help="Directorio nuevo para evidencias; no debe existir")
    args = parser.parse_args()
    output = Path(args.output).resolve()
    output.mkdir(parents=True, exist_ok=False)

    # Selenium debe conectar a su ChromeDriver local sin proxies del entorno.
    for key in ("HTTP_PROXY", "HTTPS_PROXY", "ALL_PROXY", "http_proxy", "https_proxy", "all_proxy"):
        os.environ.pop(key, None)
    os.environ["NO_PROXY"] = "127.0.0.1,localhost"

    results, mobile_checks, cleanup_errors = [], [], []
    browser = api = web = None
    container_id = None
    api_log = (output / "api.log").open("w")
    web_log = (output / "web.log").open("w")
    mongo_db = "tasks2000_p204_" + uuid4().hex
    api_port, web_port = free_port(), free_port()
    while web_port == api_port:
        web_port = free_port()
    base = f"http://127.0.0.1:{api_port}"
    web_url = f"http://127.0.0.1:{web_port}/"
    started = datetime.now(timezone.utc).isoformat()

    def request(path, data=None, method=None):
        body = json.dumps(data).encode() if data is not None else None
        req = Request(base + path, data=body, method=method, headers={"Content-Type": "application/json"} if body else {})
        with HTTP.open(req, timeout=5) as response:
            return json.load(response)

    def is_ready():
        if api.poll() is not None or web.poll() is not None:
            raise RuntimeError("Uno de los procesos de prueba terminó antes de estar listo")
        try:
            return request("/health/ready") == {"status": "ok"}
        except OSError:
            return False

    def record(case, message):
        results.append({"case": case, "result": "passed", "detail": message})
        print(f"PASS {case}: {message}", flush=True)

    def start_browser(mobile=False):
        options = Options()
        options.add_argument("--headless=new")
        options.add_argument("--no-sandbox")
        options.add_argument("--disable-dev-shm-usage")
        options.add_argument("--window-size=1200,900")
        driver = webdriver.Chrome(service=Service(args.chromedriver), options=options)
        try:
            if mobile:
                driver.execute_cdp_cmd("Emulation.setDeviceMetricsOverride", {
                    "width": 360, "height": 800, "deviceScaleFactor": 1, "mobile": True,
                })
            driver.get(web_url)
            wait = WebDriverWait(driver, 30)
            wait.until(lambda d: d.find_element(By.CSS_SELECTOR, "flt-semantics-placeholder"))
            driver.execute_script('document.querySelector("flt-semantics-placeholder").click()')
            wait.until(lambda d: d.find_element(By.CSS_SELECTOR, 'input[aria-label="Título"]'))
            return driver
        except Exception:
            driver.quit()
            raise

    def wait():
        return WebDriverWait(browser, 20)

    def html():
        return browser.execute_script('return document.querySelector("flt-semantics-host").outerHTML')

    def group(name):
        return wait().until(lambda d: d.find_element(By.CSS_SELECTOR, f'[role="group"][aria-label*="{name}"]'))

    def button(name):
        return wait().until(lambda d: d.find_element(By.XPATH, f'//*[@role="button" and normalize-space(text())="{name}"]'))

    def input_text(label, value):
        element = wait().until(lambda d: d.find_element(By.CSS_SELECTOR, f'input[aria-label="{label}"]'))
        element.click()
        element.send_keys(Keys.CONTROL, "a")
        element.send_keys(Keys.BACKSPACE)
        if value:
            element.send_keys(value)

    def create(name, description=""):
        input_text("Título", name)
        input_text("Descripción (opcional)", description)
        button("Crear tarea").click()
        group(name.strip())

    def choose(field, value):
        wait().until(lambda d: d.find_element(By.XPATH, f'//*[@role="button" and contains(.,"{field}")]')).click()
        wait().until(lambda d: d.find_element(By.CSS_SELECTOR, f'[role="menuitem"][aria-label="{value}"]')).click()

    def classify(name, important, urgent):
        group(name).find_element(By.XPATH, './/*[@role="button" and text()="Clasificar"]').click()
        choose("Importancia", important)
        choose("Urgencia", urgent)
        button("Guardar").click()
        wait().until(lambda d: not d.find_elements(By.CSS_SELECTOR, '[role="alertdialog"]'))

    def complete(name):
        group(name).find_element(By.XPATH, './/*[@role="button" and text()="Completar"]').click()
        wait().until(lambda d: not d.find_elements(By.CSS_SELECTOR, f'[role="group"][aria-label*="{name}"]'))

    def task(name):
        matches = [item for item in request("/api/v1/tasks?status=pending") if item["title"] == name]
        assert len(matches) == 1, (name, matches)
        return matches[0]

    def assert_section(name, expected):
        groups = browser.find_elements(By.CSS_SELECTOR, f'[role="group"][aria-label*="{name}"]')
        assert len(groups) == 1, (name, len(groups))
        label = groups[0].get_attribute("aria-label")
        assert expected in label and label.count(name) == 1, (name, label)

    def mobile_snapshot(stage):
        def get_bounds(driver):
            return driver.execute_script("""
            const nodes = [...document.querySelectorAll(
                'flt-semantics[role="button"], flt-semantics[role="menuitem"], flt-semantics input'
            )];
            return nodes.map(e => {
                const r = e.getBoundingClientRect();
                return {label: e.getAttribute('aria-label') || e.textContent.trim(),
                        left: r.left, right: r.right, top: r.top, bottom: r.bottom};
            });
            """)
        # Tras cerrar un menú Flutter puede reconstruir el árbol semántico.
        bounds = wait().until(get_bounds, f"Sin controles semánticos en {stage}")
        outside = [item for item in bounds if item["left"] < -0.5 or item["right"] > 360.5]
        assert not outside, (stage, outside)
        viewport = browser.execute_script("return [innerWidth, innerHeight, document.documentElement.scrollWidth]")
        assert viewport == [360, 800, 360], (stage, viewport)
        browser.save_screenshot(str(output / f"movil-{stage}.png"))
        mobile_checks.append({"stage": stage, "viewport": viewport, "controls": bounds})

    try:
        container_id = subprocess.check_output([
            "docker", "run", "-d", "--rm", "--pull=never",
            "--name", "tasks2000-p204-" + uuid4().hex, "-p", "127.0.0.1::27017", "mongo:8.0",
        ], text=True).strip()
        address = subprocess.check_output(["docker", "port", container_id, "27017/tcp"], text=True).strip()
        mongo_port = int(address.rsplit(":", 1)[1])
        service_env = dict(
            os.environ, MONGODB_URI=f"mongodb://127.0.0.1:{mongo_port}/?serverSelectionTimeoutMS=5000",
            MONGODB_DATABASE=mongo_db, CORS_ORIGINS=web_url.rstrip("/"),
            APPOINTMENT_TIME_ZONE="Europe/Madrid",
        )
        with tempfile.TemporaryDirectory(prefix="tasks2000-p204-", dir="/tmp/opencode") as temp:
            web_dir = Path(temp) / "web"
            build = subprocess.run([
                "flutter", "build", "web", "--no-pub", "--output", str(web_dir),
                f"--dart-define=API_BASE_URL={base}",
            ], cwd=CLIENT, capture_output=True, text=True, timeout=180)
            (output / "flutter-build.log").write_text(build.stdout + build.stderr)
            build.check_returncode()
            api = subprocess.Popen(
                [args.api_python, "-m", "uvicorn", "app.main:app", "--host", "127.0.0.1", "--port", str(api_port)],
                cwd=BACKEND, env=service_env, stdout=api_log, stderr=subprocess.STDOUT,
            )
            web = subprocess.Popen(
                [sys.executable, "-m", "http.server", str(web_port), "--bind", "127.0.0.1", "--directory", str(web_dir)],
                stdout=web_log, stderr=subprocess.STDOUT,
            )
            WebDriverWait(None, 30).until(lambda _: is_ready())
            browser = start_browser()
            wait().until(lambda d: "Sin tareas." in html())

            for title, description in (("", ""), ("", "Detalle"), ("   ", ""), ("   ", "Detalle")):
                input_text("Título", title)
                input_text("Descripción (opcional)", description)
                button("Crear tarea").click()
                wait().until(lambda d: "Introduce un título." in html())
                assert request("/api/v1/tasks?status=pending") == []
            record("C1-AC-02", "Cuatro combinaciones de título vacío o espacios, con y sin descripción, rechazadas.")

            create("P204-Q1")
            first = task("P204-Q1")
            assert first["description"] is None and first["status"] == "pending"
            assert first["important"] is None and first["urgent"] is None
            classify("P204-Q1", "Importante", "Urgente")
            classify("P204-Q1", "No importante", "No urgente")
            assert_section("P204-Q1", "No importante y no urgente")
            classify("P204-Q1", "Importante", "Urgente")
            record("C1-AC-03", "Valores manuales indicados y cambiados entre combinaciones opuestas.")

            quadrants = [
                ("P204-Q2", "Importante", "No urgente", "Importante y no urgente"),
                ("P204-Q3", "No importante", "Urgente", "No importante y urgente"),
                ("P204-Q4", "No importante", "No urgente", "No importante y no urgente"),
            ]
            for name, importance, urgency, _ in quadrants:
                create(name)
                classify(name, importance, urgency)
            for name, heading in [("P204-Q1", "Importante y urgente")] + [(q[0], q[3]) for q in quadrants]:
                assert_section(name, heading)
            create("P204-parcial", "Descripción persistente")
            classify("P204-parcial", "Importante", "Sin indicar")
            assert_section("P204-parcial", "Sin clasificar")
            record("C1-AC-05", "Clasificación parcial visible en la sección separada Sin clasificar.")

            # Libera el cuadrante antes de mover la tarea parcial a él.
            complete("P204-Q1")
            assert request("/api/v1/tasks/" + first["id"])["status"] == "completed"
            classify("P204-parcial", "Importante", "Urgente")
            assert_section("P204-parcial", "Importante y urgente")
            create("P204-sin", "Descripción para recuperar")
            unclassified = task("P204-sin")
            assert unclassified["important"] is None and unclassified["urgent"] is None
            record("C1-AC-01", "Tareas con y sin descripción creadas, pendientes y recuperables.")

            request("/api/v1/appointments", {
                "title": "P204-CITA-NO-MOSTRAR", "localStart": "2027-04-15T10:00",
                "expectedTimeZone": "Europe/Madrid",
            }, "POST")
            browser.quit()
            browser = start_browser()
            assert_section("P204-sin", "Sin clasificar")
            assert_section("P204-parcial", "Importante y urgente")
            assert "Descripción para recuperar" in group("P204-sin").get_attribute("aria-label")
            assert request("/api/v1/tasks/" + first["id"])["status"] == "completed"
            assert not browser.find_elements(By.CSS_SELECTOR, '[aria-label*="P204-Q1"]')
            assert "P204-CITA-NO-MOSTRAR" not in html()
            record("C1-AC-07", "Cliente reabierto: descripción, clasificación, tarea sin clasificar y estado completado recuperados.")
            record("C2-AISLAMIENTO", "Cita creada por API no aparece en el cliente C1 reabierto.")

            complete("P204-sin")
            assert request("/api/v1/tasks/" + unclassified["id"])["status"] == "completed"
            record("C1-AC-06", "Tarea clasificada y tarea con ambos valores sin indicar completadas y conservadas por API.")
            for name in ("P204-parcial", "P204-Q2", "P204-Q3", "P204-Q4"):
                complete(name)
            assert request("/api/v1/tasks?status=pending") == []
            wait().until(lambda d: html().count("Sin tareas.") >= 5)
            record("C1-AC-04", "Cuatro cuadrantes, unicidad por sección, transición de parcial y estado vacío comprobados.")

            browser.quit()
            browser = start_browser(mobile=True)
            viewport = browser.execute_script("return [innerWidth, innerHeight, document.documentElement.scrollWidth]")
            assert viewport == [360, 800, 360], viewport
            mobile_snapshot("01-inicio")
            create("P204-movil")
            mobile_snapshot("02-tarea-pendiente")
            group("P204-movil").find_element(By.XPATH, './/*[@role="button" and text()="Clasificar"]').click()
            wait().until(lambda d: d.find_element(By.CSS_SELECTOR, '[role="alertdialog"]'))
            mobile_snapshot("03-dialogo")
            choose("Importancia", "Importante")
            choose("Urgencia", "Urgente")
            wait().until(lambda d: d.find_element(By.CSS_SELECTOR, '[role="alertdialog"]'))
            mobile_snapshot("04-dialogo-seleccionado")
            button("Guardar").click()
            wait().until(lambda d: not d.find_elements(By.CSS_SELECTOR, '[role="alertdialog"]'))
            assert_section("P204-movil", "Importante y urgente")
            mobile_snapshot("05-clasificada")
            complete("P204-movil")
            assert request("/api/v1/tasks?status=pending") == []
            wait().until(lambda d: html().count("Sin tareas.") >= 5)
            mobile_snapshot("06-completada")
            record("C1-AC-08", "En 360×800: registrar, consultar, clasificar y completar; documento sin desbordamiento horizontal.")
    except Exception as exc:
        results.append({"case": "execution", "result": "failed", "detail": repr(exc)})
        if browser:
            browser.save_screenshot(str(output / "error.png"))
        traceback.print_exc()
        raise
    finally:
        if browser:
            try:
                browser.quit()
            except Exception as exc:
                cleanup_errors.append(f"No se pudo cerrar el navegador: {exc!r}")
        for process in (api, web):
            if process and process.poll() is None:
                try:
                    process.terminate()
                    process.wait(timeout=10)
                except Exception as exc:
                    cleanup_errors.append(f"No se pudo detener el proceso {process.pid}: {exc!r}")
        api_log.close()
        web_log.close()
        if container_id:
            try:
                stopped = subprocess.run(
                    ["docker", "stop", container_id], check=False, capture_output=True, text=True, timeout=30,
                )
                if stopped.returncode:
                    cleanup_errors.append(f"No se pudo detener el contenedor {container_id}: {stopped.stderr.strip()}")
            except Exception as exc:
                cleanup_errors.append(f"No se pudo detener el contenedor {container_id}: {exc!r}")
        client_files = sorted((CLIENT / "lib").rglob("*.dart"))
        report = {
            "started_utc": started,
            "finished_utc": datetime.now(timezone.utc).isoformat(),
            "git_head": subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT, text=True).strip(),
            "client_sha256": {str(p.relative_to(CLIENT)): digest(p) for p in client_files},
            "api_source_sha256": {str(p.relative_to(BACKEND)): digest(p) for p in sorted((BACKEND / "app").rglob("*.py"))},
            "api_base": base, "web_url": web_url, "test_database": mongo_db,
            "results": results, "mobile_checks": mobile_checks, "cleanup_errors": cleanup_errors,
            "limits": [
                "Navegador web automatizado; no prueba Android ni evaluación de uso.",
                "La medición de anchura del documento no garantiza ausencia de todos los desbordamientos internos.",
                "El estado de trabajo puede contener cambios sin commit; las huellas identifican fuentes, no todo el entorno.",
            ],
        }
        (output / "resultados.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n")
        print(f"Evidencias: {output}", flush=True)
        if cleanup_errors and sys.exc_info()[0] is None:
            raise RuntimeError("; ".join(cleanup_errors))


if __name__ == "__main__":
    main()
