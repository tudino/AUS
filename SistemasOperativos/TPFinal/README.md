# AUS - Sistemas Operativos 

Trabajo Practico Final - Contenedores


## DIAGRAMA

![Diagrama de contenedores](diagrama.jpg)

## INSTRUCCIONES


> **Al levantar los servicios, la aplicacion quedara disponible en http://localhost:8000/**


### Utilizando el comando `docker` y `docker-compose`


- Build + levantar los servicios en modo detached
```
docker compose up -d --build
```

- Build de la imagen del servidor http Apache
```
docker build . -f Dockerfile.apache -t biblioteca-apache:latest
```

- Build de la imagen del backend FastAPI
```
docker build . -f Dockerfile.api -t biblioteca-fastapi:latest
```

- Levantar los servicios en modo detached
```
docker compose up -d
```

- Frenar los servicios
```
docker compose down
```

- Frenar los servicios y borrar el volumen (se eliminan todos los datos)
```
docker compose down -v
```

- Reiniciar los servicios
```
docker compose restart
```


### Utilizando el comando `make`

- Build de todas las imagenes
```
make build
```

- Build del servidor http Apache que sirve el frontend. (El argumento de tag es opcional)
```
make build-apache TAG_APACHE=latest
```

- Build del API backend con FastAPI. (El argumento de tag es opcional)
```
make build-api TAG_API=lastest
```

- Build + levantar los servicios en modo detached
```
make up
```

- Frenar los servicios
```
make down
```

- Frenar los servicios y borrar el volumen (se eliminan todos los datos)
```
make downv
```

- Reiniciar los servicios
```
make restart
```
