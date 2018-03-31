# IBM Food Trust&trade; Message Validator

**Contents:**
1. [Overview](#overview)
1. [Usage](#usage)
1. [API Responses](#api-responses)

## Overview

IBM Food Trust (IFT) Message Validator ensures that XML messages submitted to IFT do not contain any formatting errors. The tool is implemented via [Postman](https://www.getpostman.com/) or CURL command. The Message Validator API accepts multiple files and performs some lightweight logical validation across different message types.

### File Format Validation
Message Validator ensures that URNs are the proper length and contain the proper digits, and checks for the correct check digit on the epc values. For format details, see [GS1 URNs](doc-GS1).

## Usage

To submit JSON to Message Validator (https://fs-validator-dev.mybluemix.net), the user must be registered and authenticated to the IBM Food Trust solution. The user must also [obtain a valid authentication token](how-to-get-auth-token) prior to submitting JSON to the XML Generator API.

**Authorization Header**

The Authorization Header for an XML Generator API call must contain a valid **Bearer** token:

| Header | Value |
| --- | --- |
| Authorization | Bearer &lt;token&gt; |

| HTTP Method | Endpoint | Purpose |
| --- | --- | --- |
| POST | /do/validator/v1/xmls | Send files for validation. See the Postman examples below for the body format.

### Example Postman POST Requests
The following examples show a Postman POST request header and body:  

    Figure 1. Example Postman header
![Header](images/Validator_Postman_Header.png)

    Figure 2. Example Postman body
![Body](images/Validator_Postman_No_Prefix.png)

## API Responses
One of three responses is typically returned by calling a **Message Validator API** endpoint:

| Response | Meaning |
| --- | ---|
| 200 | Success|
| 400 | Errors found in File(s) |
| 401 | User Unauthorized |

### Error Messages
**401: User Unauthorized** - Indicates a problem with the caller's authorization token, such as a missing Authorization header, or an expired token (valid for three hours after assignment). This message can also result from specifying a token for the incorrect zone (integration or production).

**400: Bad Data** - Indicates a problem with the submitted data, with a detailed description.

***

If the files do not pass validation, the user will receive a 400 response, with three categories of potential errors
in the message body:

1. **Data Format:**  
    Explanation: One or more of the following problems exist:
    * GLNs/GTINs have incorrect check digits
    * Incorrect URN formats
    * Various field level errors
    
    Action: Correct the error listed in the file and resubmit the request.

2. **Master Data Existence:**  
    Explanation: The GTINs listed in the submitted files do not have a corresponding Master Data Item file.
    
    Action: Resubmit the file with a Master Data Item file that contains the corresponding GTIN information.

3. **Transaction Existence:**  
    Explanation: The transactions referenced in the supplied EPCIS files do not have a corresponding transaction file. (e.g. An aggregation event references a purchase order, but the purchase order does not exist.)
     
    Action: Upload a transaction file with the same ID that is referenced in the EPCIS document.