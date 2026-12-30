#!/bin/bash

cd "$(dirname "${BASH_SOURCE[0]}")"

#
# Install dependencies
#
npm ci
if [ $? -ne 0 ]; then
  echo 'Problem encountered installing dependencies'
  exit 1
fi

#
# Create OpenSSL certificates for development if required
#
./certs/create.sh
if [ $? -ne 0 ]; then
  echo 'Problem encountered creating SSL certificates'
  exit 1
fi

#
# Generate a cookie encryption key for each deployment
#
export COOKIE_ENCRYPTION_KEY=$(openssl rand 32 | xxd -p -c 64)

#
# Check whether to run 
#
if [ "$DOCKERTOKENHANDLER" == 'true' ]; then

  #
  # Build OAuth agent JavaScript code to the dist folder
  #
  npm run build
  if [ $? -ne 0 ]; then
    echo 'Problem encountered building Node.js code'
    exit 1
  fi

  #
  # Build the docker image for the OAuth Agent
  #
  docker build -t oauthagent:1.0 .
  if [ $? -ne 0 ]; then
    echo 'Problem encountered building the OAuth Agent docker image'
    exit 1
  fi

  #
  # The API gateway routes to the OAuth agent using an internal Docker hostname
  #
  export OAUTH_AGENT_HOSTNAME='oauthagent'
  ./gateway/start.sh
  if [ $? -ne 0 ]; then
    exit 1
  fi

else 

  #
  # The API gateway routes to the OAuth agent using the host computer's hostname
  #
  export OAUTH_AGENT_HOSTNAME='host.docker.internal'
  ./gateway/start.sh
  if [ $? -ne 0 ]; then
    exit 1
  fi
  
  #
  # Load environment variables and run the OAuth agent for development
  #
  . ./oauthagent.env
  npx tsx src/server.ts
  if [ $? -ne 0 ]; then
    exit 1
  fi
fi
