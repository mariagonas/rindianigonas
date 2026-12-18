# RBAC - Maria Rindiani Gonas Platform

**Nama:** Maria Rindiani Gonas
**Kelas:** A
**NIM:** 26110004
**Namespace:** rindianigonas

## Konsep
RBAC (Role-Based Access Control) membatasi siapa yang boleh apa di dalam cluster.

## Role yang Dibuat
File: `k8s/06-rbac-roles.yaml`

- **Role: `reader`**
    - Boleh: `get`, `list`, `watch`
    - Hanya untuk: `pods`, `services`
    - Di namespace: `rindianigonas`

- **RoleBinding: `reader-binding`**
    - User: `maria-rindiani-gonas`
    - Role: `reader`

## Cara Cek

```bash
kubectl get role -n rindianigonas
kubectl get rolebinding -n rindianigonas
kubectl describe role reader -n rindianigonas