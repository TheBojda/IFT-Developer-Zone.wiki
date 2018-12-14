# Human user authentication via Swagger

**IBM Food Trust APIs** are accessible to human users via **Swagger** web apps. The following links to the APIs point to the IBM Food Trust **Production Zone** (food.ibm.com). To use the **Integration Zone**, navigate using sandbox.ibm.com:

**IBM Food Trust APIs:**  

1. [Connector API](https://food.ibm.com/ift/api/connector/swagger-ui.html)
2. [Certificate API](https://food.ibm.com/ift/api/cert-mgmt/v2/swagger/)
3. [Converter API](https://food.ibm.com/ift/api/converter/swagger-ui.html)
4. [XML Generator API](https://food.ibm.com/ift/api/xml-generator/swagger-ui.html)
5. [Trace API](https://github.ibm.com/FoodSafety/developer-zone/wiki/Trace-API)

**Attention:** To authenticate to the **Connector, Converter, and XML Generator APIs** as a human user, simply click the **Authenticate here first** link at the top of the Swagger page. 

For the **Certificate** and **Trace** APIs, follow the steps below to authenticate as a human user:

## Certificate and Trace API Authentication (Google Chrome)

For the **Certificate** API and the **Trace API**, human users authenticate as follows:

Open "Google Chrome" and log in to the UI in the desired IBM Food Trust zone.

![](images/cert-mgmt/login.png)

Open the "Chrome Developer Tools" and copy the value of the "id_token" key from "local storage".

![](images/cert-mgmt/local-storage.png)

Navigate to the Swagger web app in the same IBM Food Trust zone, and click "Authorize".  Paste the "id_token" in the "bearerAuth" field.  Click "Authorize" to close the modal.

![](images/cert-mgmt/swagger-login.png)

You are now permissioned to call the Swagger endpoints.

