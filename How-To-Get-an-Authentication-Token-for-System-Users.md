# Authenticate System Users

Use the following procedures to register and authenticate **System Users** to make API calls to **IBM Food Trust&trade;**. This is a key step towards automating your data uploads to IBM Food Trust.

## System Users

A **System User** is a automated program, or an application, that sends or receives data by specifying a **Service ID/API Key** token combination. A System User can be a combination of multiple programs, or applications, in which case they share the same token. Registering multiple System Users with IBM Food Trust can be useful for managing distinct  workloads, such as processing certificates and sending messages, and to separate information types on your local system.

To configure a new System User, you must first create a new **Service ID/API Key** pair. You will then register the System User with IBM Food Trust by defining its Service ID and API key in the **Users** UI module. Once registered, the **System User** will generate an IBM Food Trust  **Service token**, in order to make authenticated API calls, using the following sequence:  

1. Specify the API key to request an IBM Cloud IAM token.
2. Exchange the IBM Cloud IAM token for an IBM Food Trust Service token, which contains the Service ID and password.
3. Specify the Service token in the Authorization header of API calls to IBM Food Trust.
4. Because Service tokens expire three hours after being issued, either renew the token before expiration or repeat this process to generate a new Service token.

**Attention: The specific process and detailed steps are described below.**

## Configure a System User

A one-time initial registration is required to allow a new **System User** to authenticate to IBM Food Trust. Only an **Account Administrator** for your **Organization** can register System Users. The Account Administrator must first create a unique Service ID and API key pair for each System User, as follows:

1. **Log in** to IBM Food Trust and select the <a href="/usageDashboard" target="_blank">**Users**</a> module.
1. Select **System IDs** and then click **Add System ID**:  
![System IDs](images/Systemid1.jpg)
1. Enter a **Name** for your new System ID, and then click the text link to **create a new Service ID on IBM Cloud**:  
![Add System ID](images/Systemid2.jpg)
1. Log in to IBM Cloud using your IBMid (email address registered with IBM):  
![Log in to IBM Cloud](images/Systemid3.jpg)
1. Select the **Service IDs** tab from the left menu:  
![IBM Cloud Service IDs](images/Systemid4.jpg)
1. Click the **Create +** button:  
![IBM Cloud Service IDs](images/Systemid5.jpg)
1. Enter a Name and Description for your Service ID:  
![Create Service ID](images/Systemid6.jpg)
1. Select the **API Keys** tab and click the **Create +** button:  
![Create API Key](images/Systemid7.jpg)
1. Enter a Name and Description for your API Key and click the **Create +** button:  
![Create API Key](images/Systemid8.jpg)
1. **ATTENTION!** Click the eye icon and **copy and save the API Key value to your local system!** This is your only opportunity to save and record the API Key value, which you will need later for automation:  
![Copy and Save API Key](images/Systemid10.jpg)
Your downloaded and saved API key (JSON) should look similar to the following example:  
  ```
  json
    {
        "name": "Solution API key",
        "description": "My Solution API key",
        "createdAt": "2018-05-03T16:00+0000",
        "apiKey": "wZvu952...gcci"
    }
  ```
1. Close the API Key window. From the subsequent **Manage Mysystem ID** window, copy the Service ID value **ServiceId-######**:  
![Copy and Save Service ID](images/Systemid12.jpg)
1. Return to the IBM Food Trust **Add System ID** dialog. Paste the Service ID value copied from the previous step into the Service ID field, and then click the **Add System ID** button:  
![Add System ID](images/Systemid13.jpg)
1. The new **System ID** will be displayed in your IBM Food Trust Users panel:  
![Add System ID](images/Systemid14.png)

## Obtain an IBM Cloud IAM token

After you have registered the new **Service ID**, the **System User** must generate an **IBM Cloud IAM token** using the following steps (an automated process):

1. Copies the following cURL command:  
**North America:** bash curl -X POST --header "Content-Type: application/x-www-form-urlencoded" --data "grant_type=urn:ibm:params:oauth:grant-type:apikey" --data "apikey=<API_KEY>" `https://iam.ng.bluemix.net/oidc/token`  
**EU:** bash curl -X POST --header "Content-Type: application/x-www-form-urlencoded" --data "grant_type=urn:ibm:params:oauth:grant-type:apikey" --data "apikey=<API_KEY>" `https://iam.eu-gb.bluemix.net/oidc/token`
2. Replaces `<API_KEY>` with the **apiKey** value from the JSON key file, and runs the command.
3. Receives a response similar to the following example:
```json
{
  "access_token" : "eyJraWQiOiIyMDE3M...",
  "token_type"   : "Bearer",
  "expires_in"   : 3600,
  "expiration"   : 1523646898
}
```

## Exchange an IBM Cloud IAM token for a Service token

After obtaining an IBM Cloud IAM token, the System User must exchange it for an IBM Food Trust Service token:

**Windows users:** Use an application such as <a href="https://www.cygwin.com" target="_blank">Cygwin</a> to run the following curl commands.

1. The System User copies the following cURL command:  
North America: `bash curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/{ProductionOrganizationId}`  
EU: `bash curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://eu.food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/{ProductionOrganizationId}`
1. The System User replaces `IAM_RESP_BODY` with the IBM Cloud IAM JSON object ("access_token" value) returned from the previous [Obtain an IBM Cloud IAM token](#obtain-an-ibm-cloud-iam-token) step.
1. The System User replaces `{organizationId}` with the Organization ID and runs the command:  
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
**Attention:** The Organization ID is available from the **SYSTEM IDS** tab in the **Users Module**:
 ![Organization ID](images/Org-Id.png)
1. The System User receives a response similar to the following example:
` { "onboarding_token" : "eyJhbGciOiJSUzI1NiIsInR...", }`  
2. In the Authorization header of API calls, the System User specifies the **onboarding_token** key (in the JSON object returned by the command), as **Bearer &lt;token&gt;**. The token expires three hours after being issued:
```
Authorization: Bearer eyJhbGciOiJSUzI1NiIsInR...
```

## Token Expiration

Both the IBM Cloud IAM token and the IBM Food Trust Service token are encoded with an expiration time. During the token exchange, the expiration time is copied from the IBM Cloud IAM token and applied to the IBM Food Trust Service token, so they will both expire at the same time.

If an expired IBM Cloud IAM token is sent with an exchange token request, it will be rejected. If an expired IBM Food Trust Service token is submitted with an API call, it will be rejected.

## Code Samples

The following code samples create an IBM Cloud IAM token and exchange it for an IBM Food Trust Service token. You can use these examples to configure automation:  
- [Java](java-sample.md)  
- [IBM Integration Bus (IIB)](iib-sample.md)  
- [Typescript](typescript-sample.md)

## Troubleshooting

To resolve issues with System User configuration, use the following steps:

**Issue:** Receiving a 404 response when exchanging an IBM Cloud IAM token for an IBM Food Trust Service token:

Example Response:
```
{
  “ok”: false,
  “statusCode”: 404,
  “error”: “User Id: {SERVICE_ID} not found with solution Id: {SOLUTION_ID} and organization Id: {ORGANIZATION_ID}”
}
```

**Action:**

1. Verify that the Service ID is registered as a System User in the IBM Food Trust **Users** module.  
   ![Users Module](images/User_Management.png)
   If the System ID is not registered, follow the instructions to [Register a System User](#register-a-system-user).

2. Verify that the correct URL is being targeted in the CURL command:
    Command:

    North America:
    ```bash
    curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/{ProductionOrganizationId}
    ```

    EU:
    ```bash
    curl -X POST -H 'Content-Type: application/json' -d 'IAM_RESP_BODY' https://eu.food.ibm.com/ift/api/identity-proxy/exchange_token/v1/organization/{ProductionOrganizationId}
    ```

3. Verify that the correct Organization ID is being specified in the CURL command. There are separate Organization IDs for each corresponding zone. For example, if targeting the Integration zone, you must provide the Integration zone Organization Id. Again, if the Organization ID is unknown for the corresponding zone, it can be found in the `SYSTEM IDS` tab under the `User Management` section of the UI.
