# IBM Food Trust&trade; Message Validator Tool

**Contents:**
1. [Overview](#overview)
1. [Usage](#usage)
1. [API Responses](#api-responses)

## Overview

The Message Validator API can be leveraged to ensure that an IFT Message does not contain any formatting errors prior to submitting it to the solution for ingestion. The best way to use the validator is via Postman, or via a CURL command. The API accepts multiple files and performs some lightweight logical validation across different message types.

**File Format Validation**

There Message Validator checks and ensures that URN's are the proper length, contain the proper digits, and checks for the correct check digit on the epc values.  For information on the correct format see [GS1 URN Format](doc-GS1)

## Usage

To submit JSON to the Message Validator (https://fs-validator-dev.mybluemix.net), the user  must be registered and authenticated to the IBM Food Trust solution. The user must also [obtain a valid IFT Authentication token](how-to-get-auth-token) prior to submitting JSON to the XML Generator API.

**Authorization Header**

The Authorization Header for any XML Generator API call must contain a valid **Bearer token**:

| Header | Value |
| --- | --- |
| Authorization | Bearer &lt;token&gt; |

| HTTP Verb | Endpoint | Purpose |
| --- | --- | --- |
| POST | /do/validator/v1/xmls | Send files for validation.  See below for body format.

### Example Postman POST Request Images
![Header](images/Validator_Postman_Header.png)
***
![Body](images/Validator_Postman_No_Prefix.png)

## API Responses
One of three responses is typically returned by calling an **Message Validator API** endpoint:

| Response | Meaning |
| --- | ---|
| 200 | Success|
| 400 | Errors found in File(s) |
| 401 | User Unauthorized |

### Error Messages
**401: User Unauthorized** - Indicates a problem with the caller's authorization token, such as a missing Authorization header, or an expired token (valid for three hours after assignment). This message can also result from specifying a token for the incorrect zone (integration or production).

**400: Bad Data** - Indicates a problem with the submitted data, with a detailed description.

***

If the files don't pass validation, then the user will receive a 400 repsonse, and in the body will be the three categories of potential errors

*  **Data Format:**
    
    What's wrong?
    * GLNs/GTINs have incorrect check digits
    * incorrect URN formats
    * various field level errors
    
    Remediation: correct the error listed in the file and resubmit.

* **Master Data Existence:**

    What's wrong?
    * The GTINs listed in the files submitted do not have a corresponding Master Data Item file.
    
    Remediation: Resubmit the file with a Master Data Item file that contains the corresponding GTIN information.

* **Transaction Existence:**

    What's wrong?
    * The transactions referenced in the supplied EPCIS files do not have a corresponding transaction file. (e.g. An aggregation event references a purchase order, but user forgot to uploaded the wrong purchase order.)
     
     Remediation: Upload a transaction file with the same id that is referenced in the EPCIS document.