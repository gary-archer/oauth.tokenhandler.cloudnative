#!/bin/bash

#################################################################
# Free resources once your are finished running the token handler
#################################################################

cd "$(dirname "${BASH_SOURCE[0]}")"

docker compose down
