# How To Register and Authenticate System Users

**Contents**:

  - [Overview](#overview)
  - [Register a System User](#register-a-system-user)
  - [Obtain an IBM Cloud IAM token](#obtain-an-ibm-cloud-iam-token)
  - [Exchange an IBM Cloud IAM token for a Service token](#exchange-an-ibm-cloud-iam-token-for-a-service-token)
  - [Token Expiration](#token-expiration)
  - [Code Samples](#code-samples)
  - [Troubleshooting](#troubleshooting)
  - [Next Steps](#next-steps)

## Overview

This document describes how to register and authenticate **System Users** to make API calls to the IBM Food Trust&trade; solution. 

**What is a System User?** - A **System User** in the IBM Food Trust solution is an automated program that sends or receives data by specifying a serviceId/Api Key token combination. A System User can be a combination of automated programs, in which case they share the same token. Registering multiple System Users can be useful for managing distinct solution workloads, such as processing certificates and sending messages (Purchase Orders, Aggregation events, etc.), and to separate information types (logging and metrics information, e.g.) on your local system.

**How do I configure a new System User?** - To configure a new System User for IBM Food Trust, you must first create a new **Service ID** and **API Key** pair. You will then register the System User with IBM Food Trust by defining its Service ID and API key in the User Management interface. Once registered, the System User will generate a **Service token** in order to make authenticated API calls to the solution, as follows: <br>
1) Specify the API key to request an IBM Cloud IAM token. <br>
2) Exchange the IBM Cloud IAM token for a Service token, which contains the Service ID and password.<br>
3) Specify the Service token in the Authorization header of API calls to upload or query data. 
4) Once the Service token expires (3 hours after being issued), repeat this process to generate a new Service token. 

> [**Check out a video of this process here!**](files/MMO_System_User_Token.mp4)

## Register a System User
A one-time initial registration is required to allow a new System User to authenticate to the IBM Food Trust solution. Only an Account Administrator for your Organization can register System Users with the solution. The Account Administrator must first create a unique Service ID and API key pair for each System User (and Application), as follows:

1. <em>**Log in**</em> to your [IBM Cloud Resource Dashboard](https://console.bluemix.net/dashboard/apps).
2. <em>**Navigate**</em> to **Manage** -> **Security > Identity and Access**

<div align='center'><img src="images/MMO-auth_1.png" width='50%' height='50%'></div>

3. <em>**Select Service IDs**</em> in the left pane:

 <div align='center'><img src="images/MMO-auth_2.png" width='25%' height='25%'></div>

4. <em>**Click Create +**</em> and enter a Service ID **Name** and a **Description**, and then click **Create**: <br><br>
<div align='center'><img src="images/MMO-auth_3.png" width='50%' height='50%'></div>

5. <em>**Copy and Save**</em> the Service ID (e.g. ServiceId-6a6bdf1f-5065-499f-b1e0-261007b9fcc2) to a text editor:<br>

 <div align='center'><img src="images/MMO-auth_3a.png" width='75%' height='75%'></div><br>

6. <em>**View**</em> the Service ID by clicking on the **Service IDs** menu option: 

<div align='center'><img src="images/MMO-auth_4.png" width='75%' height='50%'></div>

7. <em>**Select**</em> your Service ID and click **API keys**.

8. <em>**Create and Save**</em> an API key (password) for the Service ID by clicking **Create +**. Enter a **Name** (use a recognizable name to distinguish it from other keys) and a **Description**, and click **Create**. **Download and save the API key (required to create an IBM Cloud IAM token) in a secure location**: 
<div align='center'><img src="images/MMO-auth_5.png" width='50%' height='50%'></div>

<br>
The downloaded API key (JSON) will look similar to the following example:

  ```json
    {
        "name": "Solution API key",
        "description": "My Solution API key",
        "createdAt": "2018-05-03T16:00+0000",
        "apiKey": "wZvu952...gcci"
    }
  ```

9. <em>**Log in to IBM Food Trust**</em> as the **Account Administrator** 
[(Production Environment)](https://food.ibm.com/manageUsers)
[(Integration/Sandbox Environment)](https://sandbox.food.ibm.com/manageUsers). Navigate to **System IDs** and click **Add System ID**. Enter a unique name for the new System ID, and the Service ID string that you saved in step 5:
<div align='center'><img src="images/MMO-auth_6.png" width='75%' height='75%'></div>

## Obtain an IBM Cloud IAM token
After registration of the Service ID is successful, the System User will generate an IBM Cloud IAM token using the following steps (an automated process):

Obtain an IBM Cloud IAM token:

a. The System User copies the following cURL command:

North America:
```bash
curl -X POST --header "Content-Type: application/x-www-form-urlencoded" --data "grant_type=urn:ibm:params:oauth:grant-type:apikey" --data "apikey=<API_KEY>" https://iam.ng.bluemix.net/oidc/token
```
EU:
```bash
curl -X POST --header "Content-Type: application/x-www-form-urlencoded" --data "grant_type=urn:ibm:params:oauth:grant-type:apikey" --data "apikey=<API_KEY>" https://iam.eu-gb.bluemix.net/oidc/token
```

b. The System User replaces `<API_KEY>` with the **apiKey** value from the JSON key file, and runs the command.

c. The System User receives a response similar to the following example:
```json
{
  "access_token" : "eyJraWQiOiIyMDE3M...",
  "token_type"   : "Bearer",
  "expires_in"   : 3600,
  "expiration"   : 1523646898
}
```

## Exchange an IBM Cloud IAM token for a Service token

After obtaining an IBM Cloud IAM token, the System User must exchange it for a Service token (an automated process):

> **Windows users:** We recommend using an application such as [Cygwin](https://www.cygwin.com) to run the following curl commands. 

a. The System User copies the following cURL command:

**Production Environment**

North America:
```bash
curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/{ProductionOrganizationId}
```
EU: 
```bash
curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://eu.food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/{ProductionOrganizationId}
```

**Sandbox Environment**

North America:
```bash
curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://sandbox.food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/{IntegrationOrganizationId}
```
> There is no EU Sandbox environment at this time.

b. The System User replaces `IAM_RESP_BODY` with the IBM Cloud IAM JSON object ("access_token" value) returned from the previous [Obtain an IBM Cloud IAM token](#obtain-an-ibm-cloud-iam-token) step.

c. The System User replaces `{organizationId}` with the Organization ID and runs the command:

**Example:** (expanded JSON)

North America:
```bash
curl - X POST - H 'Content-Type: application/json' - d '
{
	"access_token": "eyJraWQ...",
	"refresh_token": "J1AV0...",
	"token_type": "Bearer",
	"expires_in": 3600,
	"expiration": 1525367304
}
' https://food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/38d1...
```
> If in EU, ensure that the URL starts with `https://eu.food.ibm.com/`

**NOTE:** If the Organization ID is unknown for the corresponding zone, it can be found in the `SYSTEM IDS` tab under the `User Management` section of the UI:

 <div align='center'><img src="images/Org-Id.png" width='75%' height='75%'></div><br>


d. The System User receives a response similar to the following example:
```json
{
  "onboarding_token" : "eyJhbGciOiJSUzI1NiIsInR...",
}
```

e. In the Authorization header of API calls, the System User specifies the **onboarding_token** key (in the JSON object returned by the command), as **Bearer &lt;token&gt;**. The token expires three hours after being issued: 

```
Authorization: Bearer eyJhbGciOiJSUzI1NiIsInR...
```

## Token Expiration

Both the Cloud IAM and the service tokens carry an expiration time inside their objects. When you request an exchange, the expiration time is copied from the IAM token and applied to the service token, so they will both expire at the same time.

- If an *expired* Cloud IAM token is sent with an exchange token request it will be rejected.

- If an *expired* service token is submitted to an API call, it will be rejected.

## Code Samples
The following code samples create an IBM Cloud IAM token and exchange it for an IBM Food Trust service token; you can leverage them to help you automate this task in your environment: 
* [Java](How-To-Get-an-Authentication-Token-for-System-Users-Java-Code-Sample)
* [IBM Integration Bus (IIB)](How-To-Get-an-Authentication-Token-for-System-Users-IIB-Sample)
* [Typescript code snippet](How-To-Get-an-Authentication-Token-for-System-Users-Typescript-Code-Sample)

## Troubleshooting
If any issues are encountered during the above process, please use the following steps to verify configuration and execution. 

**Issue:** Receiving 404 response when exchanging an IBM Cloud IAM token for a Service token

Example Response: 
```
{
  “ok”: false,
  “statusCode”: 404,
  “error”: “User Id: {SERVICE_ID} not found with solution Id: {SOLUTION_ID} and organization Id: {ORGANIZATION_ID}”
}
```

**Verification:** 

1) Verify that the Service ID is registered as a System User in the User Management section of the UI. The System ID must be registered separately in each corresponding zone, such as Production and Integration: 

    <div align='center'><img src="images/User_Management.png" width='85%' height='85%'></div><br>

    If the System ID is not registered successfully in the corresponding zone, please follow the instructions in the [Register a System User](#register-a-system-user) section.

2) Verify the correct zone is being targeted in the CURL command. There are separate endpoints for Integration and Production:

    **Production Environment**  
    Base URL: https://food.ibm.com

    Command: 
    
    North America: 
    ```bash
    curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/{ProductionOrganizationId}
    ```

    EU: 
    ```bash
    curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://eu.food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/{ProductionOrganizationId}
    ```

    **Integration Environment**   
    Base URL: https://sandbox.food.ibm.com/ift/api/identity-proxy/exchange_token/v1/

    Command:
    ```bash
    curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://sandbox.food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/{IntegrationOrganizationId}
    ```

3) Verify the correct Organization ID is being provided in the CURL command. There are separate Organization IDs for each corresponding zone. For example, if targeting the Integration zone, you must provide the Integration zone Organization Id. Again, if the Organization ID is unknown for the corresponding zone, it can be found in the `SYSTEM IDS` tab under the `User Management` section of the UI.


## Next Steps

Please visit [How To upload data](how-to-upload-data-to-IBMFoodTrust) for details on how to specify the Service token in API calls to IBM Food Trust.

