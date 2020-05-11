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

RESPONSE=$(curl --silent --write-out "HTTPSTATUS:%{http_code}" -X POST --header 'Content-Type: application/xml' --header 'Accept: application/json' --header "Authorization: Bearer $token" -d @$file 'https://food.ibm.com/ift/api/connector/fs/connector/v1/assets')
BODY=$(echo $RESPONSE | sed -e 's/HTTPSTATUS\:.*//g')
STATUS=$(echo $RESPONSE | tr -d '\n' | sed -e 's/.*HTTPSTATUS://')

echo "Response body: $BODY"
echo "Response status: $STATUS"

if [ $STATUS -eq 201  ]; then
  echo "Asset Created"
  exit 0
fi

DETAILS_MESSAGE="Details for this error can be found here."

if [ $STATUS -eq 400  ]; then
  echo "Bad Request.  $DETAILS_MESSAGE https://github.com/IBM/IFT-Developer-Zone/wiki/400-Bad-Request"
elif [ $STATUS -eq 401 ]; then
  echo "Unauthorized.  $DETAILS_MESSAGE https://github.com/IBM/IFT-Developer-Zone/wiki/401-Unauthorized"
elif [ $STATUS -eq 403  ]; then
  echo "Forbidden.  $DETAILS_MESSAGE https://github.com/IBM/IFT-Developer-Zone/wiki/403-Forbidden"
elif [ $STATUS -eq 415  ]; then
  echo "Unsupported Media Type.  $DETAILS_MESSAGE https://github.com/IBM/IFT-Developer-Zone/wiki/415-Unsupported-Media-Type"
elif [ $STATUS -eq 500  ]; then
  echo "Internal Server Error.  $DETAILS_MESSAGE https://github.com/IBM/IFT-Developer-Zone/wiki/500-Internal-Server-Error"
elif [ $STATUS -eq 503  ]; then
  echo "Service Unavailable.  $DETAILS_MESSAGE https://github.com/IBM/IFT-Developer-Zone/wiki/503-Service-Unavailable"
fi
echo "Retry sending the xml once the error has been corrected"