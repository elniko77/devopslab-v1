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


###### Configurar y registrar el runner local
```bash
mkdir -p data/.cache
chown -R 1001:1001 data
chmod 775 data/.cache
chmod g+s data/.cache


docker compose exec -it runner /bin/sh
forgejo-runner register
```

Take the service down again with docker-compose down and modify the command to:

```text
command: '/bin/sh -c "sleep 5; forgejo-runner daemon"'
```


##### Ejemplo para crear un repo
```bash
mkdir Prueba
cd Prueba
touch README.md
git init
git switch -c main
git add README.md
git commit -m "prueba"
git remote add origin http://192.168.2.88:3000/nss/Prueba.git
git push -u origin main
```



