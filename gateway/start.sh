#!/bin/bash

#####################
# Run the API gateway
#####################

cd "$(dirname "${BASH_SOURCE[0]}")"

#
# Load environment variables
#
export SERVER_CERT="$(cat ../certs/authsamples-dev.ssl.crt)"
export SERVER_KEY="$(cat ../certs/authsamples-dev.ssl.key)"

#
# Run the deployment
#
docker compose down 2>/dev/null
docker compose up --force-recreate --detach
if [ $? -ne 0 ]; then
  echo 'Problem encountered running the Docker deployment'
  exit 1
fi
