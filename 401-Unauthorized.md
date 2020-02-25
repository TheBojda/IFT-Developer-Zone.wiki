## Error Description
  Connector rejects the XML submission and returns a 401 Unauthorized response

## Instructions to fix

If using swagger, ensure that you are properly logged in by using the link at the top of the page (Authenticate here first).

If programmatically submitting the xml or using a 3rd party REST tool, ensure the request header Authorization is set with a value of `Bearer (token goes here)` in the request.  Here is the procedure to grab a Blockchain Solution Manager token.  Instructions found [here](https://github.ibm.com/FoodSafety/onboarding/wiki/How-to-Get-MMO-Token).
Note, when obtaining a token, please ensure you are in the correct environment (i.e. Integration, Production)

***
