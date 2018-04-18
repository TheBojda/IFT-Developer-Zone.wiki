# How To Get an Authentication Token for System Users

**Attention: This IFT capability is targeted for availability on May 1, 2018.**

## Prerequisite
Only an Account Administrator can add system users to IBM Food Trust™ (IFT) for their member organization. (If necessary, a Solution Administrator for the organization can add Account Administrators.) 

To register system users, an Account Administrator must create a unique Service ID for each system user and application:

1. Log in to your [IBM Cloud Resource Dashboard](https://console.bluemix.net/dashboard/apps), and select your resource.
1. Click **Manage** in the top-right menu bar.
1. Select the **Security > Identity and Access** option.
1. The **Users** page for the account will load by default; click on the **Service IDs** tab in the left pane.
1. Click **Create +** to create a new Service ID. Enter a **Name** and a **Description**, and click **Create**. Record the name of the Service ID (e.g. ServiceId-3bf785-449c-422-afd9-12db3913b).
1. Click the Service ID; on the **Manage Service ID** page, click **API keys**.
1. Click **Create +** to create an API key (i.e. password) for the Service ID. Enter a **Name** and a **Description**, and click **Create**. Save the API key in a secure location.
1. Add this Service ID as a system user on the [IFT Manage Users](https://food-safety-bc-integration.mybluemix.net/manageUsers) page, using the System IDs tab.

## Obtain a Cloud IAM token
Obtain a Cloud IAM token for the Service ID, using cURL:
```bash
curl -X POST --header 'Content-Type: application/x-www-form-urlencoded' --data 'grant_type=urn:ibm:params:oauth:grant-type:apikey' --data 'apikey=<API_KEY>' https://iam.ng.bluemix.net/oidc/token
```

The response body will look like:
```json
{
  "access_token" : "eyJraWQiOiIyMDE3M...",
  "token_type"   : "Bearer",
  "expires_in"   : 3600,
  "expiration"   : 1523646898
}
```

> Note: You can use `apikey=@<API FILE>` to use a file containing your API key.

## Exchange the Cloud IAM token for a Service token
Exchange the Cloud IAM token for a Service token using cURL:
```bash
curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://<URL>/onboarding/v1/iam/exchange_token/solution/{solutionId}/organization/{organizationId}
```
The response body will look like:
```json
{
  "onboarding_token" : "eyJhbGciOiJSUzI1NiIsInR...",
}
```

The **onboarding_token** key, in the JSON object returned by the command, specifies the authentication token for the Service ID to use in the authorization header of API calls, as **Bearer &lt;token&gt;**.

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