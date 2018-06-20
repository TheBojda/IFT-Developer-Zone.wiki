# System User automation - creating and exchanging authentication tokens

The following code snippet, written in Java and leveraging the Spring framework, programmatically manages the System User authentication process of obtaining an IBM Cloud IAM token and exchanging it for a Service ID token. You can add this code to your scripts to help automate the integration of your systems with the IBM Food Trust solution. 

This code automates part of the complete process for [authenticating system users](How-To-Get-an-Authentication-Token-for-System-Users) for IBM Food Trust.

```java

    /**
     * -------------------------------------------------------------------------------------------
     * Call the Cloud IAM service to create a token provided a configured apikey from the
     * configuration.  
     *
     * @return The String value of the new token.
     * -------------------------------------------------------------------------------------------
     */
    public String loginIntoCloudIAM() throws AuthException {

        try {
            String url = config.getCloudIamUrl();
            String body = "grant_type=urn:ibm:params:oauth:grant-type:apikey&apikey=" + config.getSdsApiKey();

            HttpHeaders headers = new HttpHeaders();
            headers.add("Content-Type", "application/x-www-form-urlencoded");
            HttpEntity<String> requestEntity = new HttpEntity<>(body, headers);
            ResponseEntity<String> response = restTemplateCloudIam.exchange(url, HttpMethod.POST, requestEntity, String.class);

            // Verify the expected response.
            if (HttpStatus.SC_OK == response.getStatusCodeValue()) {
                // Good response.  Extract the token from the response body.
                return response.getBody();
            } else {
                throw new AuthException("Cloud IAM service failed to provide a token. "
                        + "Response Status: " + response.getStatusCodeValue()
                        + ", Message: " + AuthHealthStatusMessage);
            }
        } catch (RestClientException e) {
            throw new AuthException("Cloud IAM service failed to provide a token.", e);
        }
}    
    /**
     * -------------------------------------------------------------------------------------------
     * This method must create an Auth token, required in order to call other REST services.   
     *
     * @return Auth token created
     * @throws AuthException -------------------------------------------------------------------------------------------
     */
    public String loginIntoAuthService() throws AuthException {

        try {
            // Get the required Cloud IAM token first.
            String cloudIamToken = loginIntoCloudIAM();

            // There are two proxies that are available, one for each environment. Please ensure that the 
            // root URL matches the intended environment.
            // Integration: https://fs-identity-proxy-integration.mybluemix.net/exchange_token/v1/organization/{IntegrationOrganizationId}
            // Production: https://fs-identity-proxy.mybluemix.net/exchange_token/v1/organization/{ProductionOrganizationId}
            String url = config.getAuthRootUrl() + "/exchange_token/v1/organization/" + org_id;

            // Call Auth to get a token.
            HttpHeaders headers = new HttpHeaders();
            headers.add("Content-Type", "application/json");
            HttpEntity<String> requestEntity = new HttpEntity<>(cloudIamToken, headers);
            // import org.springframework.web.client.RestTemplate;
            ResponseEntity<String> response = restTemplate.exchange(url, HttpMethod.POST, requestEntity, String.class);

            // Handle the response.
            if (response.getStatusCodeValue() == HttpStatus.SC_OK) {
                JsonNode AuthTokenObj = mapper.readTree(response.getBody());
                this.serviceToken = AuthTokenObj.get("onboarding_token").asText();
                return this.serviceToken;
            } else {
                throw new AuthException("Auth failed to provide a service token. "
                        + "Response Status: " + response.getStatusCodeValue()
                        + ", Message: " + AuthHealthStatusMessage);
            }

        } catch (RestClientException | IOException e) {
            throw new AuthException("Auth service failed to provide a token.", e);
        }
}
```