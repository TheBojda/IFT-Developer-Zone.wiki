# Automate Data Upload

**IBM Food Trust&trade;** APIs are provided for your **Data Integration Experts** to automate data uploads for your Organization. IBM Food Trust APIs are simple REST APIs, so the automated process is similar to manually uploading data. To automate, a registered IBM Food Trust **System User** for your Organization will simply authenticate and upload conforming XML data.

## GDPR Notice

**Attention**: To comply with <a href="https://eugdpr.org/" target="_blank">EU General Data Protection Regulation (GDPR)</a> data privacy requirements, you must ensure that no personal data is uploaded to IBM Food Trust in any free-form text fields or in any comments.

## IDs and Tokens

IBM Food Trust runs on IBM Cloud, so the **Service ID** that you create for your **System User** must first be configured for both environments. First, the Service ID must authenticate to IBM Cloud using the API Key (password) and request a **Cloud IAM Token**. Using the Cloud IAM Token, the System User must then authenticate the Service ID to IBM Food Trust and request an **IBM Food Trust Service Token**. This service token is then used by the System User to authenticate API calls, until the token expires (after one hour).

## Preparing for Automation

Complete the following steps to prepare for automating your IBM Food Trust data uploads:

1. Obtain the **Product and Facility Identifiers** (GS1 or IBM Food Trust) that your **Supply Chain Experts** have mapped.
2. Verify that the Product and Facility Identifiers have been registered with IBM Food Trust.
3. Identify your critical supply chain events and translate them into their corresponding EPCIS events.
4. Prepare templates for the EPCIS events, in either XML or Spreadsheet format (Microsoft&reg; Excel&trade;). To facilitate automated workloads for a variety of environments, process flexibility is provided. For example, you could build templates for each EPCIS event for a product, for groups of similar products, or based on the event type. 
5. Determine which of the optional fields to use for EPCIS events, if any.
6. Decide how to capture the data for your EPCIS templates. Any data not available from your current environment will need to be generated. For example, EPCIS events require a Universally Unique Identifier (UUID), which in most cases requires new code.

## Automation Methodology

To automate your **EPCIS Event** uploads to IBM Food Trust, apply the following methodology. **Your automation code must**:

1. Generate or collect the required EPCIS Event data.
2. Create and complete the EPCIS Event XML file.
3. Upload the XML file using the Connector API.
4. Handle errors resulting from the REST API calls. 

To facilitate error handling, **your automation code should also**:

1. Error check the HTTP request and response. The HTTP request could fail if there are network connection issues between the HTTP client and IBM Food Trust. The HTTP response from IBM Food Trust could contain an error code if there are problems with the request, such as a 401 authorization error or a 400 invalid XML format error. Your automation code should include specific error handling, such as printing error messages to application logs and retrying the request.
2. Save a) the **assetIdUri** from the JSON returned by the Connector API POST request, b) the **UUID** of the event loaded, and c) **details of the event** for future reference or debugging.

## Event Data Rules

Apply the following rules when automating your **EPCIS Event** uploads to IBM Food Trust:

- Event IDs must be unique to be viewed in the IBM Food Trust UI, so **using UUIDs is highly recommended**.
- Any **duplicate Event IDs** are replaced in the UI by the most recent upload, but are not overwritten on blockchain.
- An erroneous event upload cannot be removed from blockchain, but it can be removed from the IBM Food Trust UI by uploading a new event with the **identical Event ID.**
- **Events cannot be combined into a single event**. For example, a commission event is required when a product instance is created, and an aggregation event is required when the product is packed and shipped.
- For any specific supply chain product scenario, the order in which the events are uploaded has no effect on the sequential ordering of the supply chain events. Only the event timestamps in the XML uploads determine the sequential ordering of supply chain events.

## Automation Overview

As described in the [Automation Procedure](#automation-procedure) below (which includes direct links), you will complete the following steps to configure a System User for automated data uploads:

1. Configure an IBM Food Trust **System User**.
2. Create an IBM Cloud **Service ID** and API Key (password).
3. For the IBM Cloud Service ID, create a **System ID** in the IBM Food Trust UI.
4. Use the Service ID API Key to generate an IBM Cloud Identity and Access Management (Cloud IAM) **Service Token**.
5. Use the Cloud IAM token to generate an **IBM Food Trust Service Token**.
6. To authorize the client to send XML data to IBM Food Trust, specify the IBM Food Trust Service Token in the **Authorization Header** of each API call.
7. Regenerate IBM Food Trust **Service Tokens** as needed; they expire after one hour.

## Automation Procedure

Complete each step below to configure your **System Users** for automated data upload to IBM Food Trust:
 
### 1. Configure an IBM Food Trust System User

a. <a href="https://cloud.ibm.com/registration" target="_blank">Create an IBM Cloud account</a> if you do not already have one.

b. Sign in to <a href="https://cloud.ibm.com/login" target="_blank">IBM Cloud Service IDs</a> with your IBMid.

c. Click the **Create** button:  

Figure 1. Service IDs tab  
![Automation](images/automation/automatedtokengeneration7b.png)

Enter a **Name** and a **Description**, and click the **Create** button.  

Figure 2. Create Service ID  
![Automation](images/automation/automatedtokengenerationa7b.png)

d. **Copy and Save the "ServiceId" value** at the top of the screen (for example, **ServiceId-4807b3fb-11d9-4304-b3da-8205a77d6f8a**). This value is required to register the Service ID with IBM Food Trust.

Figure 3. API keys tab  
![Automation](images/automation/automatedtokengeneration8b.png)

e. Click the **API keys** tab and then click the **Create** button.

f. Enter a name and description and click the **Create** button.

g. Click the **Download** button and **save the value of the API key to a secure location**. The API key is the password for the Service ID. If the API Key is lost it cannot be regenerated, which would require creating a new Service ID. 

Figure 4. Copy and Save or Download the API Key  
![Automation](images/automation/automatedtokengeneration11b.png)

Once the API Key is securely saved and readable, close the window.

### 2. Define the Service ID as an IBM Food Trust System ID

The next step is to define the IBM Cloud Service ID as an IBM Food Trust System ID:

a. From the IBM Food Trust UI menu, select the **Users** module.

b. Select the **SYSTEM IDS** tab and click the **Create** button.

c. Record your **Organization ID**, which is required for future token generation steps.

Figure 5  System ID Tab  
![Automation](images/automation/automatedboximage2.png)

d. Enter the IBM Cloud **Service ID** as the **IBM Food Trust System ID** and click the **Add System ID** button.

Figure 6. IBM Cloud Service ID entered as IBM Food Trust System ID  
![Automation](images/automation/automatedboximage3.jfif)

e. Press the **Close** button. The System ID will be created.

**Attention**: The examples below use an HTTP client for illustration purposes. For automation, simply integrate these HTTP requests into your user application code.

### 3. Generate an IBM Cloud IAM Service Token

Use the System ID API Key from the previous step to generate an IBM Cloud Identity and Access Management (Cloud IAM) Token:

Use the following HTTP request for the IBM Cloud IAM Service Token format:

```
POST https://iam.cloud.ibm.com/identity/token
Header: Content-Type: application/x-www-form-urlencoded
Body: grant_type=urn:ibm:params:oauth:grant-type:apikey&apikey=YOUR_API_KEY
```

Figure 7. Specify the System ID API Key  
![Automation](images/automation/automatedboximage4.jfif)

A successful response is an HTTP 200 message that includes the IBM Cloud IAM Service Token. You
will send this token to IBM Food Trust in exchange for an IBM Food Trust Service Token.

Figure 8. Response with IBM Cloud IAM service token  
![Automation](images/automation/automatedtokengeneration13b.png)

### 4. Generate an IBM Food Trust Service Token

Use the Cloud IAM Token to generate an IBM Food Trust Service Token. To request
an IBM Food Trust Service Token, use the following HTTP format:

```
POST 
https://food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/{Org_Id}
Header: Content-Type: application/json
Body: The entire JSON response from the Cloud IAM token in step 2
```

Figure 9. IBM Cloud IAM token generation (a)  
![Automation](images/automation/automatedboximage5.jfif)

Figure 10. IBM Cloud IAM token generation (b)  
![Automation](images/automation/automatedboximage6.png)

A successful response is an HTTP 200 message that includes the IBM Food Trust service token. **Attention**: Only the **onboarding_token** value is used in subsequent requests, not the entire  returned JSON string.

Figure 11. Response with onboarding token  
![Automation](images/automation/automatedtokengeneration15b.png)

### 5. Specify IBM Food Trust Service Token

To authorize the client to upload XML data to IBM Food Trust, specify the **IBM Food Trust service token** in the **Authorization Header** of each API call.

From the generated IBM Food Trust service token, specify only the **onboarding_token** value (no double quotes) in the **Authorization Header**. This **Bearer Token** authorization requires the Authorization Header format of 'Bearer onboarding_token_value'.

The following example API call demonstrates the required **Authorization Header** format:

```
POST https://food.ibm.com/ift/api/connector/fs/connector/v1/assets
Header: Content-Type: application/xml
Header: Authorization: Bearer ONBOARDING_TOKEN_VALUE
Body: IBM Food Trust conforming XML
```

Figure 12. Specify Service Token in Authorization Header (a)
![Automation](images/automation/automatedboximage6.jfif)

A successful response is an HTTP 201 message that includes the asset ID.

Figure 13. Specify service token in Authorization Header (b)

![Automation](images/automation/automatedboximage7.png)

### 6. Generate New IBM Food Trust Service Tokens

Generate new **IBM Food Trust Service Tokens** as needed; they expire after 3 hours. If an expired service token is specified with an API call, an HTTP 401 (Unauthorized) message is returned. New tokens can be generated at any time; the System User does not have to wait until the current token has expired. To maximize the active duration, the current token can be cached and reused.

The following simple approaches can be used to generate a new Service Token to replace an expired or expiring token:

- Request a new a token after getting a 401 for the current token. The application must also retry the failed request(s).
- To avoid authorization failures, set a timer for fewer than 3 hours when generating a Service Token. When the timer elapses,  the application can generate a new Service Token.

## Related Topics

- <a href="https://www.ibm.com/account/us-en/signup/register.html" target="_blank">Get IBMid</a>
- [Configure Applications](configure-applications.md)
- [Authenticate System Users](authenticate-system-users.md)
