#!/bin/bash

echo "Parando el contenedor de kind"
podman stop kind-control-plane

echo "Parar la máquina de Podman"
podman machine stop