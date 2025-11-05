##### Entorno devops local (v1 sin k8s)

Servicios
| App                | Descripción                        | URL                             |
| ------------------ | ---------------------------------- | ------------------------------- |
| **Forgejo**        | Repositorios y CI/CD               | `http://forgejo.local:3000`     |
| **Runner**         | Ejecutor Forgejo Actions           | Interno                         |
| **PostgreSQL**     | DB de Forgejo                      | Interno                         |
| **Registry local** | Imágenes Docker (`localhost:5000`) | `http://registry.local:5000`    |
| **Dokploy**        | Gestión de despliegues (opcional)  | `http://dokploy.local:3001`     |
| **Grafana**        | Prometheus + Loki + Grafana        | `http://grafana.local:3002`     |
| **Prometheus**     | Prometheus                         | `http://prometheus.local:9091`  |
| **Demo app**       | Demo app                           | `http://demo.local:8083`        |


###### Agregar en /etc/hosts
```bash
127.0.0.1 forgejo.local
127.0.0.1 registry.local
127.0.0.1 dokploy.local
127.0.0.1 grafana.local
127.0.0.1 prometheus.local
127.0.0.1 demo.local
```

###### Levantarlo
```bash
docker compose up -d
```
