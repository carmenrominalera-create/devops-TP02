# TP02 — Gestión de usuarios y permisos en Linux

Configuración de un usuario Linux con permisos específicos para automatización de deploy.

## Usuario creado

Usuario: devops-deploy

Grupo: deploy-team

## Objetivo

El usuario puede:

- ejecutar scripts
- leer configuraciones
- escribir logs

Pero NO puede:

- modificar configuraciones
- usar sudo

## Estructura

/opt/deploy-app/
├── scripts/
├── logs/
└── config/

## Permisos

| Carpeta | Permisos |
|---|---|
| scripts | 750 |
| logs | 770 |
| config | 750 |

## Auditoría

Ejecutar:

bash scripts/verificar-permisos.sh

## Resultado esperado

[OK] Puede leer config  
[OK] NO puede modificar config  
[OK] Puede escribir logs  
[OK] Sin privilegios sudo

## Tecnologías utilizadas

- Linux
- Bash
- Git
- GitHub
