# Connector API - Get Authentication Token

**IBM Food Trust&trade;** APIs are provided via Swagger. The following link to the Connector API points to the IBM Food Trust [**production** zone](https://food.ibm.com) - <a href="https://food.ibm.com/ift/api/connector/swagger-ui.html" target="_blank">Connector API</a> (upload data). (To use the **sandbox** zone, navigate using sandbox.ibm.com).

<!--
- <a href="https://food.ibm.com/ift/api/converter/swagger-ui.html" target="_blank">Converter API</a> (convert spreadsheets to upload data)
- <a href="https://food.ibm.com/ift/api/visibility/api-docs/" target="_blank">Insights API</a> (supply chain, cold chain and freshness data)
- <a href="https://food.ibm.com/ift/api/outbound/api-docs/" target="_blank">Trace API</a> (trace products)
- <a href="https://food.ibm.com/ift/api/documents/api-docs/" target="_blank">Documents API</a> (upload and share documents)

-->

<!--

**Attention:** To authenticate to the IBM Food Trust APIs as a human user, click the link at the top of the Swagger page. For the **Trace** API, follow the steps below to authenticate as a human user:

-->

## API authentication (Google Chrome)

Human users authenticate as follows:

1. Open Google Chrome and log in to the UI in the desired IBM Food Trust zone ([**production** zone](https://food.ibm.com)).

<!--
![login](images/cert-mgmt/login.png)
-->

2. Open Chrome Developer Tools and copy the value of the **id_token** key from **local storage**.

<!--
![Local storage](images/cert-mgmt/local-storage.png)
-->

3. Navigate to Swagger in the same IBM Food Trust zone, and click **Authorize**. Paste the **id_token** in the **bearerAuth** field and click **Authorize**.

<!-- 
![swagger](images/cert-mgmt/swagger-login.png)
-->

You are now authorized to call the endpoints.
