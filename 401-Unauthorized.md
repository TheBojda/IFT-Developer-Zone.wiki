## Error Description
The Connector API rejects the XML submission and returns a 401 Unauthorized response.

## Instructions to fix

If using <a href="https://food.ibm.com/ift/api/connector/swagger-ui.html" target="_blank">swagger</a>, ensure that you are logged in by using the link at the top of the page (Authenticate here first).

If programmatically submitting the xml or using a 3rd party REST tool, ensure the request header Authorization is set with a value of `Bearer (<token>)` in the request. Click [here](chrome-get-token) for details on obtaining a Blockchain Solution Manager token. When obtaining a token, please ensure you are in the correct environment (integration or production). 

***
