# How To Get an Authentication Token for System Users

**Contents**:
1. [Overview](#overview)
1. [Prerequisite](#prerequisite)
1. [Obtain a Cloud IAM token](#obtain-a-cloud-iam-token)
1. [Exchange the Cloud IAM token for a Service token](#exchange-the-cloud-iam-token-for-a-service-token)


## Overview

This document describes the two-step process used by the IBM Food Trust&trade; solution to authenticate **System Users**. As a [prerequisite](#prerequisite), a unique **Service ID** must be registered with the solution for each system user. Then an authenticated **Organization Administrator** will: <br>
1) Retrieve a Cloud IAM token for the system user; and <br>
2) Exchange the Cloud IAM token for a Service token (JWT). <br>

The Service token contains the system user's Service ID and password, which are valid for three hours from issuance, and verified for each API call to ensure data privacy and confidentiality. 

> [Check out a video of this process here!](../files/MMO_System_User_Token.mp4)

## Prerequisite
>**Only an Account Administrator can add system users to IBM Food Trust (IFT) for their member organization.** (If necessary, a Solution Administrator for the organization can add Account Administrators.) 

To register system users, an Account Administrator must create a unique Service ID and API key pair for each system user and application:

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

8. <em>**Create and Save**</em> an API key (password) for the Service ID by clicking **Create +**. Enter a **Name** (use a recognizable name to distinguish it from other keys) and a **Description**, and click **Create**. **Download and save the API key (required to create an IAM token) in a secure location**: 
<div align='center'><img src="images/MMO-auth_5.png" width='50%' height='50%'></div>

<br>
The downloaded API key (JSON) will look similar to the following example:

    ```json
    {
        "name": "IFT API key",
        "description": "My IFT API key",
        "createdAt": "2018-05-03T16:00+0000",
        "apiKey": "wZvu952...gcci"
    }
    ```

9. <em>**Log in to IBM Food Trust**</em> as the **Account Administrator** to manage the user's 
[(Production Environment)](https://food-safety-bc.mybluemix.net/manageUsers)
[(Integration Environment)](https://food-safety-bc-integration.mybluemix.net/manageUsers). Navigate to **System IDs** and click **Add System ID**. Enter a unique name for the new System ID, and the Service ID string that you saved in step 5:
<div align='center'><img src="images/MMO-auth_6.png" width='75%' height='75%'></div>

## Obtain a Cloud IAM token

An Account Administrator must first obtain an IBM Cloud IAM token for the System User, as follows:

a. Copy the following cURL command into a text editor.

```bash
curl -X POST --header 'Content-Type: application/x-www-form-urlencoded' --data 'grant_type=urn:ibm:params:oauth:grant-type:apikey' --data 'apikey=<API_KEY>' https://iam.ng.bluemix.net/oidc/token
```

b. Replace `<API_KEY>` with the **apiKey** value from the JSON key file you downloaded earlier, and run the command.

The response body will look similar to the following example:
```json
{
  "access_token" : "eyJraWQiOiIyMDE3M...",
  "token_type"   : "Bearer",
  "expires_in"   : 3600,
  "expiration"   : 1523646898
}
```

## Exchange the Cloud IAM token for a Service token

An Account Administrator must exchange the System User's Cloud IAM token for a Service token, as follows:

a. Copy the following cURL command for your target environment into a text editor:

**Production Environment**
```bash
curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://fs-identity-proxy.mybluemix.net/exchange_token/v1/organization/{organizationId}
```

**Integration Environment (existing IFT members)**
```bash
curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://fs-identity-proxy-integration.mybluemix.net/exchange_token/v1/organization/{organizationId}
```

b. Replace `IAM_RESP_BODY` with the Cloud IAM JSON object ("access_token" value) returned from the previous [Obtain a Cloud IAM token](#obtain-a-cloud-iam-token) step.

c. Replace `{organizationId}` with your organization ID (provided during solution registration), and run the command:

**Example:** (expanded JSON)
```bash
curl - X POST - H 'Content-Type: application/json' - d '
{
	"access_token": "eyJraWQ...",
	"refresh_token": "J1AV0...",
	"token_type": "Bearer",
	"expires_in": 3600,
	"expiration": 1525367304
}
' https: //fs-identity-proxy.mybluemix.net//exchange_token/v1/organization/38d1...
```

The response body will look similar to the following example:
```json
{
  "onboarding_token" : "eyJhbGciOiJSUzI1NiIsInR...",
}
```

In the authorization header of API calls, the System User (Service ID) must specify the **onboarding_token** key (in the JSON object returned by the command), as **Bearer &lt;token&gt;**. The token expires three hours after being issued.

A [Typescript code snippet](How-To-Get-an-Authentication-Token-for-System-Users-Code-Sample) is provided.

## Next Steps

Please visit [How To upload data](how-to-upload-data-to-IFT) for details on how to supply the Service token with API calls to IBM Food Trust.

