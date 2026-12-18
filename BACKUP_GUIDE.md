# BACKUP GUIDE - Maria Rindiani Gonas Platform

**Nama:** Maria Rindiani Gonas
**Kelas:** A
**NIM:** 26110004

## Cara Kerja Backup
- Script: `scripts/backup.sh`
- Jadwal otomatis: Setiap jam 02:00 pagi via CronJob `k8s/05-backup-cronjob.yaml`
- Hasil backup disimpan di: `backup/` dan `/archive` (di dalam container)
- Format file: `backup_YYYYMMDD_HHMMSS.sql.gz`

## Cara Backup Manual

```bash
docker compose exec db pg_dump -U app_user app_db > backup/backup_manual.sql