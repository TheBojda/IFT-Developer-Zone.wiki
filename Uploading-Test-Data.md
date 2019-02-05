# Uploading Test Data

**Contents:**
1. [Overview](#overview)
1. [Upload Test Data](#upload-test-data)
1. [Delete Test Data](#delete-test-data)
1. [Getting Support](#getting-support)

## Overview

Use the following method to upload **test data** to **IBM Food Trust**, which you can then delete from the network. Your test data is **not** written to the IBM Food Trust blockchain or object storage. Your test data is written to a temporary database, which provides a functional demonstration of IBM Food Trust capabilities.

**Prerequisite**: Uploading test data (an XML file upload) requires a registered system user ID and authentication token.

## Upload Test Data

To upload test data to your IBM Food Trust production environment, you will specify the **test namespace header** in each test data XML file:

- The test namespace is enabled with the header `IFT-Test-Namespace`. All XML types support the test namespace header. No modifications to the XML content are required.
- For example, you can submit test Commission and Aggregation events, including a header with the event XML files similar to: 'IFT-Test-Namespace: testPOC'    
- You can create multiple test namespaces by specifying a different string in the `IFT-Test-Namespace` header for each of the namespaces desired.
- XML data upload is the ONLY IBM Food Trust data upload method that supports test data. Do not attempt to upload test data by any other method, including UI Data Entry, Spreadsheet Upload, or Product Scenarios.
- Test namespace data is not segregated from any other IBM Food Trust production data; you can therefore view test data in Trace and Search results.
- **ATTENTION** **You must save the namespaces** that you use to upload test data; these values are required to subsequently delete your test data.

### Curl Test Data Upload Example

Prerequisite: [How To Get an Authentication Token for System Users](How-To-Get-an-Authentication-Token-for-System-Users).

The following example submits test data by Curl:

```
curl -s \ 
  -X POST \ 
   -- header 'Content-Type: application/xml' \ 
   -- header 'Accept: application/json' \ 
   -- header "Authorization: Bearer <Token>" \ 
   -- header 'IFT-Test-Namespace: testPOC' \ 
    -d file.xml \ 
```

### Postman Test Data Upload Example

Prerequisite: [How To Get an Authentication Token for System Users](How-To-Get-an-Authentication-Token-for-System-Users).

To submit test data using Postman:

Production Request URL: https://food.ibm.com/ift/api/connector/fs/connector/v1/assets

<!-- Sandbox Request URL: https://sandbox.food.ibm.com/ift/api/connector/fs/connector/v1/assets -->

#### Postman UI examples

The following figures show UI examples for the Postman upload method:

Figure 1. Postman namespace header 
![](images/namespace_header.png)

Figure 2. Postman authorization values
![](images/namespace_auth.png)

Figure 3. Postman XML body
![](images/namespace_body.png)

Figure 4. Postman success code
![](images/namespace_success.png)


## Delete Test Data  

Use the following procedure to delete your test data from the namespace:

1. Add or identify a technical support engineer in your IBM Food Trust organization profile.

2. Create a [support ticket](https://www.ibm.com/mysupport/s/topic/0TO500000001y2FGAQ/food-trust?language=en_US&productId=01t50000004XBJaAAO) with IBM Food Trust. 

3. In the support ticket, provide the namespace to be deleted, which is the value of the `IFT-Test
-Namespace` header in your XML file submission.

## Getting Support

Use the [IBM Food Trust support page](https://www.ibm.com/mysupport/s/topic/0TO500000001y2FGAQ/food-trust?language=en_US&productId=01t50000004XBJaAAO) to review user discussions, ask a question, or open a support ticket with IBM. 
