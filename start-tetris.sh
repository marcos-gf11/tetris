#!/bin/bash

echo "Arrancando la máquina de Podman"
podman machine start

# Esperar unos segundos
sleep 5

echo "Arrancando el contenedor de kind"
podman start kind-control-plane

echo "Configurando el entorno"
export KIND_EXPERIMENTAL_PROVIDER=podman

# Esperar a que se inicie el cluster
sleep 10

echo "Verificar los nodos"
kubectl get nodes

echo "Verificar los pods de tetris-web"
kubectl get pods -n tetris-web

echo "Verificar el ingress controller"
kubectl get pods -n ingress-nginx

echo "para acceder a la aplicación de tetris se hará desde la siguiente URL: http://localhost:8080"
