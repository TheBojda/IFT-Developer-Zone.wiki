#!/bin/bash
token=""
file=""
 
while getopts ":t:f:" opt; do
  case $opt in
    t)
      token=$OPTARG
      ;;
    f)
     file=$OPTARG
      ;;
  esac
done

curl -X POST --header 'Content-Type: application/xml' --header 'Accept: application/json' --header "Authorization: Bearer $token" -d @$file 'https://fs-connector.mybluemix.net/fs/connector/v1/assets'