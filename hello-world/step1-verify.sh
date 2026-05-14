#!/bin/bash

# Valida que a imagem hello-world existe localmente
if ! docker image inspect hello-world &>/dev/null; then
  echo "A imagem hello-world ainda não foi baixada. Execute: docker run hello-world"
  exit 1
fi

# Valida que pelo menos um container foi criado a partir da imagem
CONTAINER_COUNT=$(docker ps -a --filter "ancestor=hello-world" --format '{{.ID}}' | wc -l)

if [ "$CONTAINER_COUNT" -lt 1 ]; then
  echo "Nenhum container hello-world foi executado ainda."
  exit 1
fi

exit 0
