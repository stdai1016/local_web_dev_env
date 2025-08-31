#!/bin/bash

filename=$(basename $1)
filename="${filename%.*}"

openssl req \
  -config $1 \
  -new -x509 -sha256 \
  -newkey rsa:2048 \
  -nodes \
  -days 390 \
  -keyout "$filename.key" \
  -out "$filename".pem
