#!/bin/bash

KEY="dev-key.pem"
HOST="127.0.0.1"
PORT="2200"
USER="root"

ssh -i "$KEY" -p "$PORT" "$USER@$HOST" "$@"