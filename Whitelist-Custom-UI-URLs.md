# Whitelist Custom UI URLs

Any custom UI that directly connects to IBM Food Trust APIs **AND** uses IBM Blockchain Solution Manager to authenticate users must whitelist any `'returnTo'` URL that is **NOT** food.ibm.com or sandbox.food.ibm.com. 

## Applicable Cases

A custom UI uses IBM Blockchain Solution Manager to authenticate users **ONLY** if it uses the path &lt;*IBM Food Trust base url*&gt;/onboarding/v1/logins?returnTo=&lt;*custom UI URL*&gt;. In this configuration, if the custom UI URL is not whitelisted, the authenticated token will not be delivered and authentication and redirection to the custom UI URL will fail.

## Impacted Environments 
Both the IBM Food Trust production (food.ibm.com) and sandbox (sandbox.food.ibm.com) environments are being restricted for improved security.

## Required Action

Open a support ticket at <a href="https://www.ibm.com/mysupport/s/topic/0TO500000001y2FGAQ/food-trust?language=en_US&productId=01t50000004XBJaAAO" target="_blank">IBM Food Trust Support</a> to have your applicable custom UI URLs added to the food.ibm.com and sandbox.food.ibm.com whitelists. 