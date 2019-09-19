# Java Sample

The [Java Sample](files/as-is-code-samples/IBMFoodTrust-java-springboot-sample.tgz) (tar file) leverages the <a href="https://spring.io/projects/spring-boot" target="_blank">Spring Boot</a> framework to programmatically manage the System User authentication process of obtaining an IBM Cloud IAM token and exchanging it for a Service ID token. You can use this code to start automating your data uploads to **IBM Food Trust&trade;**.

With a nominal configuration change, the code (web service) can be deployed and run in your environment. When the service starts, the API key stored in the configuration file is read and the token exchange is executed. When the API is called, the expiration time on the token is checked and automatically renewed if it is expired. The inbound payload is then transmitted to IBM Food Trust and the result is returned.

The service utilizes Spring Boot and <a href="https://gradle.org" target="_blank">Gradle</a> and was built for the following versions:  

- Java 8
- Gradle 4.2.1
- Spring Boot 1.5.13.&lt;release&gt;

## Disclaimer

This code is provided to help you get up and running quickly with authentication and data submission to IBM Food Trust. This code will be maintained for any future authentication changes, but it is **not recommended that this code be used "as-is"**. In an enterprise environment, additional requirements may be dictated by your organization, such as logging, unit tests, health endpoints, statistics and endpoints.

## Configuration

You must configure the service prior to running it, using a **config.properties** file similar to the sample shown below. The service analyzes the value of the **iftEnvironment** variable; if the value is **SANDBOX**, the sandbox environment properties are used. In all other cases, the **PRODUCTION** environment is assumed.

Specifically, you must configure the following variables:  

- The API key and organization ID that were used in the [initial token setup steps](authenticate-system-users.md).
- The IBM Food Trust environment ("SANDBOX" or "PRODUCTION")

Sample **config.properties** file:

```
   iftApiKey=8r...sv
   iftEnvironment=SANDBOX
   iftCloudIAMURL=https://iam.ng.bluemix.net/oidc/token
   iftIntegrationOrgId=9dd5c...a1
   iftIntegrationAuthURL=https://sandbox.food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/
   iftProductionOrgId=2af3b...d3
   iftProductionAuthURL=https://food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/
   iftIntegrationURL=https://sandbox.food.ibm.com/ift/api/connector/v1/assets
   iftProductionURL=https://food.ibm.com/ift/api/connector/v1/assets

```

## Usage

Complete the following steps to configure your system users to automatically obtain and renew authentication tokens:

  1. [Download the tar file](files/as-is-code-samples/IBMFoodTrust-java-springboot-sample.tgz) and extract the contents to a working directory.
  2. cd into the directory
  3. Modify `src/main/resource/config.properties` (per the instructions above)
  3. Execute `gradle wrapper` to build the project
  4. Run the jar: `java -jar build/libs/IFT_authentication_sample-*.jar`
  5. Post an XML payload to `localhost:8080` e.g.:
     ```bash  
     curl -X POST \  
     http://localhost:8080 \  
     -H 'Accept: application/json' \  
     -H 'Content-Type: application/xml' \  
     -d '<insert XML text here>'  
     ```

## Related Topics

- [TypeScript sample](typescript-sample.md)
- [IIB sample](iib-sample.md)
