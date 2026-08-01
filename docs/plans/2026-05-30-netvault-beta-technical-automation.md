# NetVault Beta Técnica 0.2 Implementation Plan

> **For Hermes:** Use subagent-driven-development skill to implement this plan task-by-task.

**Goal:** Convertir NetVault en una beta sencilla para evaluación directa en red de cliente: conectar laptop, registrar credenciales autorizadas, ejecutar checks básicos, generar evidencia y reporte inicial.

**Architecture:** La beta 0.2 debe ser primero una herramienta de diagnóstico asistido, no todavía un SaaS completo. Debe correr localmente con Docker o entorno Python, tener un modo demo/lab reproducible y un flujo de evaluación manual-semi-automatizado. La versión 0.5 quedará como producto instalable/comunitario con SNMP/UniFi/topología/alertas.

**Tech Stack:** Python 3.11/3.13 actual, FastAPI, SQLite, React/Vite, Docker Compose, pytest, bash scripts, futuro Containerlab/GNS3/EVE-NG.

---

## Current Baseline — 2026-05-30

**Repositorio:** `C:\Users\nesal\Documents\001_Programas\netvault`

**Estado verificado:**
- `python -m compileall core scripts tests` pasa.
- `pytest tests/integration/test_health.py -q` pasa: 4 tests.
- `npm run build` en `frontend/` pasa.
- Se creó `scripts/beta_smoke_check.sh` para repetir esta validación.

**Cambios técnicos ya aplicados:**
- `core/api/app.py`: corregido bloque de shutdown duplicado/mal indentado.
- `tests/conftest.py`: removido fixture custom `event_loop` incompatible con pytest-asyncio actual.
- `scripts/beta_smoke_check.sh`: smoke check automatizado.

**Riesgos abiertos:**
- Suite completa `pytest tests/unit tests/integration -q` todavía falla por 401 Unauthorized en pruebas antiguas que no envían token. Esto no indica necesariamente que la app esté rota; indica que las pruebas deben actualizarse al modelo JWT/RBAC de v0.5.
- Se ejecutó `python -m pip install -r requirements.txt` sobre el Python global de Miniconda. Para robustez debemos crear un venv/conda env aislado y documentado.
- El repo tiene `.github/workflows/deploy.yml` modificado previamente.

---

## Definition of Done — Beta 0.2 Técnica

La beta 0.2 estará lista cuando puedas:

1. Encender NetVault en tu laptop con un comando documentado.
2. Entrar con usuario admin local.
3. Crear/registrar credenciales autorizadas del cliente.
4. Agregar al menos un dispositivo manualmente por IP/tipo.
5. Ejecutar checks básicos:
   - Ping/conectividad si aplica.
   - TCP ports básicos.
   - SSH check cuando el cliente dé credenciales.
   - SNMP básico cuando el cliente dé comunidad/usuario.
6. Ver resultados en dashboard.
7. Exportar o generar un reporte técnico inicial en Markdown/PDF.
8. Borrar credenciales/datos del cliente al terminar.
9. Ejecutar un smoke check reproducible antes/después de cada visita.

---

## Track A — Estabilización técnica inmediata

### Task A1: Crear entorno aislado

**Objective:** Evitar romper Miniconda global y asegurar setup repetible.

**Files:**
- Create: `docs/guides/local-dev-environment.md`
- Optional create: `environment.lock.yml` o actualizar `environment.yml`

**Commands:**
```bash
conda create -n netvault-beta python=3.11 -y
conda activate netvault-beta
python -m pip install -r requirements.txt
```

**Verification:**
```bash
python --version
python -c "from fastapi import FastAPI; print('fastapi ok')"
bash scripts/beta_smoke_check.sh
```

**Expected:** smoke check pasa.

---

### Task A2: Actualizar tests para JWT/RBAC

**Objective:** Resolver los 401 Unauthorized de pruebas antiguas.

**Files:**
- Modify: `tests/conftest.py`
- Modify: `tests/integration/test_api_devices.py`
- Modify: `tests/integration/test_api_credentials.py`
- Modify: `tests/integration/test_api_audit.py`

**Approach:**
- Crear fixture `auth_headers`.
- Crear usuario admin/editor en DB de test o sobreescribir dependencia de auth.
- Usar `headers=auth_headers` en requests protegidos.

**Verification:**
```bash
pytest tests/integration/test_api_devices.py -q
pytest tests/integration/test_api_credentials.py -q
pytest tests/integration/test_api_audit.py -q
pytest tests/unit tests/integration -q
```

**Expected:** suite unit+integration pasa o deja solo fallos no relacionados documentados.

---

### Task A3: Documentar smoke checks obligatorios

**Objective:** Que cada avance tenga verificación rápida.

**Files:**
- Modify: `README.md`
- Modify: `docs/guides/quickstart.md`
- Existing: `scripts/beta_smoke_check.sh`

**Commands:**
```bash
bash scripts/beta_smoke_check.sh
```

**Expected:** compile + health tests + frontend build pasan.

---

## Track B — Beta de evaluación directa en cliente

### Task B1: Definir flujo de visita técnica

**Objective:** Convertir NetVault en herramienta de campo, no solo app de laboratorio.

**Files:**
- Create: `docs/field-assessment/workflow.md`
- Create: `docs/field-assessment/client-permission-checklist.md`

**Workflow mínimo:**
1. Confirmar autorización escrita/verbal.
2. Conectarse a red del cliente.
3. Registrar rango IP autorizado.
4. Registrar credenciales otorgadas.
5. Ejecutar escaneo/checks.
6. Validar hallazgos con el cliente.
7. Generar reporte.
8. Purgar datos sensibles al terminar.

---

### Task B2: Crear modo assessment local

**Objective:** Tener un modo claro para evaluaciones de cliente.

**Files:**
- Create: `config/assessment.example.yml`
- Create: `docs/guides/assessment-mode.md`
- Optional modify: `core/config.py`

**Requirements:**
- DB local por evaluación.
- Nombre de cliente/proyecto.
- Retención corta.
- Bandera `ASSESSMENT_MODE=true`.
- Advertencia visible: “solo escanear redes autorizadas”.

---

### Task B3: Agregar reporte técnico inicial Markdown

**Objective:** Generar valor entregable aunque el producto no esté completo.

**Files:**
- Create: `core/reports/assessment_report.py`
- Create: `templates/reports/assessment_es.md.j2`
- Create: `templates/reports/assessment_en.md.j2`
- Create: `tests/unit/test_assessment_report.py`

**Output mínimo:**
```markdown
# Diagnóstico básico de red

## Resumen ejecutivo
## Alcance autorizado
## Dispositivos revisados
## Hallazgos
## Riesgos
## Recomendaciones priorizadas
## Evidencia técnica
## Próximos pasos
```

**Verification:**
```bash
pytest tests/unit/test_assessment_report.py -q
```

---

### Task B4: Crear export CLI o endpoint de reporte

**Objective:** Poder generar reporte desde terminal o UI.

**Files:**
- Create: `scripts/generate_assessment_report.py`
- Optional modify: `core/api/routes/reports.py`

**Command:**
```bash
python scripts/generate_assessment_report.py --db data/netvault.db --locale es --out reports/demo-assessment.md
```

**Expected:** archivo Markdown generado.

---

## Track C — Laboratorio reproducible

### Task C1: Empezar con lab sin GNS3/EVE-NG

**Objective:** Tener demo controlada antes de simuladores complejos.

**Files:**
- Create: `labs/local-demo/README.md`
- Create: `labs/local-demo/docker-compose.yml`
- Create: `labs/local-demo/sample-devices.yml`

**Approach:**
- Dispositivos sintéticos.
- Servicios simples para checks HTTP/TCP.
- Futuro `snmpsim` para SNMP fake.

---

### Task C2: Evaluar Containerlab como lab automatizable

**Objective:** Probar si Containerlab sirve para demo técnica reproducible.

**Files:**
- Create: `labs/containerlab/README.md`
- Create: `labs/containerlab/topology.clab.yml`

**Decision gate:**
- Si Containerlab es demasiado pesado en Windows, usar GNS3 para visual y Docker local para demo.
- Si funciona bien, estandarizar labs técnicos en Containerlab.

---

### Task C3: Mantener GNS3/EVE-NG como fase 2

**Objective:** No bloquear beta por herramientas que aún no dominas.

**Rule:**
- GNS3/EVE-NG se usan después de tener beta local y demo reproducible.
- No son requisito para vender diagnóstico express.

---

## Track D — Gestión y comercial, sin presión inmediata

### Task D1: Crear tablero de avance técnico/comercial

**Objective:** Que no vuelva a quedar en ideas sueltas.

**Files:**
- Create: `Memory/beta_0.2_status.md`

**Columns:**
- Backlog.
- Doing.
- Blocked.
- Done.
- Comercial pendiente.

---

### Task D2: Preparar oferta, pero después de beta técnica mínima

**Objective:** Comercializar desde seguridad técnica, no desde presión.

**Files:**
- Create: `docs/commercial/diagnostico-express-red.md`
- Create: `docs/commercial/message-templates.md`
- Create: `docs/commercial/pricing.md`

**Rule:** No invertir más de 20% del tiempo en comercial hasta que el flujo técnico básico funcione.

---

## Two-day next sprint

### Día 1

1. Ejecutar `bash scripts/beta_smoke_check.sh`.
2. Crear entorno aislado `netvault-beta`.
3. Reparar fixtures JWT/RBAC hasta que tests de devices/credentials/audit pasen.
4. Commit técnico pequeño.

### Día 2

1. Crear `docs/field-assessment/workflow.md`.
2. Crear `docs/field-assessment/client-permission-checklist.md`.
3. Crear plantilla inicial de reporte Markdown.
4. Crear primer lab local demo simple.

---

## Commit plan

```bash
git add core/api/app.py tests/conftest.py scripts/beta_smoke_check.sh docs/plans/2026-05-30-netvault-beta-technical-automation.md
git commit -m "chore: establish beta technical smoke checks"
```

Luego:

```bash
git add tests/ docs/ Memory/
git commit -m "test: align integration tests with auth requirements"
```

---

## Product naming note

Usar internamente `NetVault` para repo/código actual. Si la marca final será `NetBout`, decidirlo antes de landing/publicación para evitar confusión pública.
