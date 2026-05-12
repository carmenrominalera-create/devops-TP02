#!/bin/bash

set -euo pipefail

USUARIO="devops-deploy"
GRUPO="deploy-team"
APP_DIR="/opt/deploy-app"
REPORTE="$HOME/devops-TP02/reporte-permisos.txt"

log() { echo "$1" | tee -a "$REPORTE"; }
ok()  { echo "[OK]  $1" | tee -a "$REPORTE"; }
fail(){ echo "[FAIL] $1" | tee -a "$REPORTE"; }

> "$REPORTE"

log "============================================"
log " AUDITORIA DE PERMISOS "
log "============================================"

log ""
log "--- Usuario y grupo ---"

if id "$USUARIO" &>/dev/null; then
    ok "Usuario existe"
else
    fail "Usuario no encontrado"
fi

if getent group "$GRUPO" &>/dev/null; then
    ok "Grupo existe"
else
    fail "Grupo no encontrado"
fi

log ""
log "--- Permisos ---"

check_perm() {

    local ruta="$1"
    local esperado="$2"

    actual=$(stat -c "%a" "$ruta")

    if [ "$actual" = "$esperado" ]; then
        ok "$ruta -> $actual"
    else
        fail "$ruta -> $actual"
    fi
}

check_perm "$APP_DIR/scripts" "750"
check_perm "$APP_DIR/logs" "770"
check_perm "$APP_DIR/config" "750"

log ""
log "--- Pruebas funcionales ---"

if sudo -u "$USUARIO" cat "$APP_DIR/config/app.conf" &>/dev/null; then
    ok "Puede leer config"
else
    fail "No puede leer config"
fi

if sudo -u "$USUARIO" bash -c "echo test >> $APP_DIR/config/app.conf" 2>/dev/null; then
    fail "Puede modificar config"
else
    ok "NO puede modificar config"
fi

if sudo -u "$USUARIO" bash -c "echo auditoria >> $APP_DIR/logs/audit.log" 2>/dev/null; then
    ok "Puede escribir logs"
else
    fail "No puede escribir logs"
fi

log ""
log "--- sudo ---"

if groups "$USUARIO" | grep -q sudo; then
    fail "Tiene sudo"
else
    ok "Sin privilegios sudo"
fi

log ""
log "============================================"
log "Auditoria finalizada"
log "============================================"
