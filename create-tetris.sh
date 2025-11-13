#!/bin/bash

echo "Iniciamos una maquina de podman"
podman machine init
podman machine start

echo "Exportando la variable de entorno para usar podman con kind"
export KIND_EXPERIMENTAL_PROVIDER=podman

echo "Aplicando la config de kind para crear el cluster"
kind create cluster --config kind-config.yaml

echo "Instalando el ingress controller"
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.10.0/deploy/static/provider/kind/deploy.yaml

echo "Creando el namespace tetris-web"
kubectl create namespace tetris-web

echo "Aplicando los archivos de despliegue de tetris-web"
kubectl apply -f tetris.yaml
kubectl apply -f basic-auth-secret.yaml
kubectl apply -f ingress.yaml

echo "Creado completamente. Para acceder a la aplicación de tetris se hará desde la siguiente URL: http://localhost:8080"

