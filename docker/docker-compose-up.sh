#!/bin/bash
curr_dir=$(dirname $(readlink -f "$0"))
project=local_web_dev_env
#　project=$(yq .name $curr_dir/docker-compose.yaml)

cd $curr_dir
docker compose -p $project up -d $1
