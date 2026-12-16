# Laboratorio RHEL

Una PC virtual en el navegador para aprender administración de Linux al estilo Red Hat Enterprise Linux.

**Entra aquí:** https://ronalsintigo.github.io/RHEL/

## Qué incluye

- Una terminal que imita RHEL 9: sistema de archivos, usuarios, `sudo`, `dnf`, `rpm`, `systemctl`, `journalctl`, `firewall-cmd`, SELinux, LVM (`pvcreate`, `vgcreate`, `lvcreate`, `mkfs.xfs`, `mount`), `crontab`, Podman y más.
- 11 laboratorios guiados en español, basados en los temas del examen RHCSA (EX200): primeros pasos, archivos, usuarios y grupos, permisos, paquetes, servicios, firewall, SELinux, almacenamiento con LVM, tareas programadas con cron y contenedores con Podman.
- Los pasos se marcan solos al cumplirlos y el progreso se guarda en el navegador de cada persona.

No necesita instalación ni cuenta: es un solo archivo `index.html`.

## Registro de estudiantes

Al entrar, la página pide el nombre del estudiante y envía su avance a una tabla de Supabase (`lab_rhel_registro`). El SQL para crearla está en [`supabase/registro.sql`](supabase/registro.sql). La clave pública de la página solo puede guardar, no leer; el registro se consulta desde el panel de Supabase.

> Es un simulador educativo: imita el comportamiento de RHEL, no ejecuta un sistema real ni está afiliado a Red Hat.
