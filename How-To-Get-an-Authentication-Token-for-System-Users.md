# How To Get an Authentication Token for System Users

**Attention: This IFT capability is targeted for availability on May 1, 2018.**

## Overview

This document describes the two-step process used by the IBM Food Trust&trade; solution to authenticate **system users**. As a [prerequisite](#prerequisite), a unique **Service ID** must be registered with the solution for each system user. Then an authenticated Organization Administrator will: 1) Retrieve a Cloud IAM `access token` for the system user; and 2) Exchange the Cloud IAM `access token` for a JWT `service token`. The JWT `service token` contains the system user's Service ID and password, which are valid for three hours from issuance, and verified for each API call to ensure data privacy and confidentiality. 

1. [Prerequisite](#prerequisite)
1. [Obtaining a Cloud IAM token](#obtain-a-cloud-iam-token)
1. [Exchange the Cloud IAM token for a Service token](#exchange-the-cloud-iam-token-for-a-service-token)
1. [Command line example](#command-line-example)

## Prerequisite
Only an Account Administrator can add system users to IBM Food Trust™ (IFT) for their member organization. (If necessary, a Solution Administrator for the organization can add Account Administrators.) 

To register system users, an Account Administrator must create a unique Service ID for each system user and application:

1. Log in to your [IBM Cloud Resource Dashboard](https://console.bluemix.net/dashboard/apps).
2. Click **Manage** in the top-right menu bar.
3. Select the **Security > Identity and Access** option:

<div align='center'><img src="images/MMO-auth_1.png" width='50%' height='50%'></div>

4. The **Users** page for the account will load by default; click on the **Service IDs** tab in the left pane:

 <div align='center'><img src="images/MMO-auth_2.png" width='25%' height='25%'></div>

5. Click **Create +** to create a new Service ID. Enter a **Name** (e.g. "My Service ID") and a **Description** (e.g. "Service ID for the IBM Food Trust Solution"), and click **Create**. <br><br>
<div align='center'><img src="images/MMO-auth_3.png" width='50%' height='50%'></div>

6.  Once the Service ID is created you will be presented with a view that contains the full Service ID (e.g. ServiceId-6a6bdf1f-5065-499f-b1e0-261007b9fcc2).  Record the full Service ID to be used in step 11.<br>

 <div align='center'><img src="images/created_service_id_view.png" width='75%' height='75%'></div><br>

7. Click on the "Service IDs" menu option again to view your newly created Service ID: 

<div align='center'><img src="images/MMO-auth_4.png" width='75%' height='50%'></div>

8. Click on the name of your newly created Service ID.

9. Click **API keys**.

10. (Organization administrator) Click **Create +** to create an API key (i.e. password) for the Service ID -- this will be used to create the IAM token. (**Note:** The name you provide will be listed with the other users' keys for your organization, so use a string that you will recognize.) Enter a **Name** and a **Description**, and click **Create**. **Download and save the API key in a secure location**: 

<div align='center'><img src="images/MMO-auth_5.png" width='50%' height='50%'></div>

11. Log in to the IFT Solution to manage the users 
[(Production Env)](https://food-safety-bc.mybluemix.net/manageUsers)
[(Integration Env)](https://food-safety-bc-integration.mybluemix.net/manageUsers), and navigate to the **System IDs** tab. Click "Add System ID", and supply a unique name for the new System ID.  You must have Account Admin access to perform this step : 

<div align='center'><img src="images/MMO-auth_6.png" width='75%' height='75%'></div>

## Obtain a Cloud IAM token

To supply the API Key to the service you must paste the key from the file downloaded in step 9 and paste it into the curl command shown below.

Obtain a Cloud IAM token for the Service ID, using cURL:
```bash
curl -X POST --header 'Content-Type: application/x-www-form-urlencoded' --data 'grant_type=urn:ibm:params:oauth:grant-type:apikey' --data 'apikey=<API_KEY>' https://iam.ng.bluemix.net/oidc/token
```

The response body will look similar to:
```json
{
  "access_token" : "eyJraWQiOiIyMDE3M...",
  "token_type"   : "Bearer",
  "expires_in"   : 3600,
  "expiration"   : 1523646898
}
```

## Exchange the Cloud IAM token for a Service token
Exchange the Cloud IAM token for a Service token by replacing IAM_RESP_BODY in the cURL command below with the entire json response body from above:

**Note**: You will need to supply the OrganizationId value (to the end of the URL string) that you received from the Network Administrator during registration to the IFT Solution.

**Production Environment**
```bash
curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://pbsa-prod.us-south.containers.mybluemix.net/fdc2adc6-ff43-435f-a380-ff7106c4e8e8/onboarding/v1/iam/exchange_token/solution/51882f96-4168-4660-af83-759a528966a1/organization/{organizationId}
```

**Integration Environment (existing customers)**
```bash
curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://pbsa-prod.us-south.containers.mybluemix.net/c59ef8dc-ddfa-4772-a662-d52d0cabf3a8/onboarding/v1/iam/exchange_token/solution/51882f96-4168-4660-af83-759a528966a1/organization/{organizationId}
```

The response body will look similar to:
```json
{
  "onboarding_token" : "eyJhbGciOiJSUzI1NiIsInR...",
}
```

The **onboarding_token** key, in the JSON object returned by the command, specifies the authentication token for the Service ID to use in the authorization header of API calls, as **Bearer &lt;token&gt;**. The token expires three hours after being issued.

A [Typescript code snippet](How-To-Get-an-Authentication-Token-for-System-Users-Code-Sample) is provided.

## Command line example

The following command line example POST request uses the cURL command to send the XML message file **EPCIS_Observation.xml** to the IFT service (URL). The user's Bearer (onboarding) token is specified:

```powershell
$ curl -X POST --header 'Content-Type: application/xml' --header 'Accept: application/json' --header 'Authorization: Bearer <ONBOARDING_TOKEN>' -d @EPCIS_Observation.xml 'https://fs-connector.mybluemix.net/fs/connector/v1/assets'
```

A successful cURL command returns the following message:

```json
[
  {"ids":
      ["urn:ibm:provenance:asset:event:observation:9dd5cfaf-802b-4c70-8ae3-0770232f61a1:default:default:e2952199846fee144b34f06ea5485d2afbb04edc7297c03bf19c03ab8b3060e6"]
  }
]
```