# IBM Food Trust&trade; Spreadsheet Converter

**Contents:**
1. [Overview](#overview)
1. [Sample Files](#sample-files)
1. [Usage](#usage)
1. [Swagger API](#swagger)
1. [API Responses](#api-responses)
1. [Next Steps](#next-steps)

## Overview

> There are two APIs available for natively converting Microsoft Excel files for IBM Food Trust -- a "basic" and a "full" converter. The main differences between the two is that one only requires the bare minimum amount of fields to generate the data into JSON, while the other allows for *_every_* XML field to be defined and converts directly to XML.
> <br/><br/> *_Why are there two?_* <br/>The basic API was developed first as a tool to help users become familiar with the IFT Messages. Over time the need arose to provide a capability for users to submit all data fields via Excel spreadsheets.

> *This page is dedicated to the Spreadsheet Converter.* If you need to the basic converter, please see the [Basic Spreadsheet Converter API](tool-Basic-spreadsheet-Converter).

IBM Food Trust&trade; (IFT) **Spreadsheet Converter** converts Microsoft&reg; Excel&reg; files into XML format for submission to [IFT Connector](how-to-upload-data-to-IFT). This tool enables you to easily generate valid IFT messages from Excel files. 

To start, download a sample Excel spreadsheet (see below) and review the worksheets and the layout required by Excel File Converter. Your input file may contain multiple worksheets&mdash; including one for locations and one for products. Together, these two worksheets consist of your **Master Data**, and provide a single source of attributes and values for easy reuse. The worksheets contain drop-down lists to easily select values that Excel File Converter requires. 

## Sample Files

* Single event samples:
    * [Aggregation](files/excel_converter/samples/single_event/Aggregation.xlsx)
    * [Disaggregation](files/excel_converter/samples/single_event/Disaggregation.xlsx)
    * [Commission](files/excel_converter/samples/single_event/Commission.xlsx)
    * [Decommission](files/excel_converter/samples/single_event/Decommission.xlsx)
    * [Despatch Advice](files/excel_converter/samples/single_event/DespatchAdvice.xlsx)
    * [Master Item](files/excel_converter/samples/single_event/Item.xlsx)
    * [Master Facility](files/excel_converter/samples/single_event/Facility.xlsx)
    * [Observation](files/excel_converter/samples/single_event/Observation.xlsx)
    * [Purchase Order](files/excel_converter/samples/single_event/PurchaseOrder.xlsx)
    * [Transformation](files/excel_converter/samples/single_event/Transformation.xlsx)
    * [Receive Advice](files/excel_converter/samples/single_event/ReceiveAdvice.xlsx)



## Usage

> Please check out our How-To section for a walkthrough of [how to populate the Excel files](how-to-use-excel-templates) with data.

Once you become comfortable with the input file format, modify your downloaded sample (or create it programmatically) and submit it to Excel File Converter. If you have multiple single events to convert to XML, simply enter the additional events on their corresponding worksheets and submit them to the tool:

For details on uploading data to IFT (integration environment), refer to [submitting a message to IFT](how-to-upload-data-to-IFT).

**Attention**: To comply with data privacy laws, **NO** data that personally identifies an individual can be submitted to IBM Food Trust.


## Swagger
tk
The [Excel File Converter API](https://ift-converter.mybluemix.net/swagger-ui.html#!/Convert/convertFileUsingPOST) is available on Swagger.

### Endpoint Prerequisite
tk
To submit data to an [Excel File Converter](https://ift-converter.mybluemix.net/swagger-ui.html#!/Convert/convertFileUsingPOST) endpoint, you must include the following Authorization Header:

| Header | Value |
| --- | --- |
| Authorization | Bearer &lt;token&gt; |

**Note**: If necessary, refer to the details on [obtaining a valid authentication token](how-to-get-auth-token).

## Single Event Endpoint

To convert one or more single messages to XML, call the following endpoint:

| HTTP Method| Endpoint | Purpose |
| --- | --- | --- |
| POST | /fs/bulkupload/v1/upload | Accepts an Excel file representations of a single events, and returns XML|

## API Responses
One of three responses is typically returned by calling an **Excel File Converter API** endpoint:

| Response | Meaning |
| --- | ---|
| 200 | Success|
| 400 | Error in Excel File |
| 401 | User Unauthorized |

### Error Messages
**401: User Unauthorized** - Indicates a problem with the caller's authorization token, such as a missing Authorization Header, or an expired token (valid for three hours after assignment). This message can also result from specifying a token for the incorrect zone (integration or production).

**400: Bad Data** - Indicates a problem with the submitted data, with a detailed description.

Any warnings and/or errors are returned in the response body as an array of messages. Here is an example:
```
{
  "message": "Conversion Error: Violations to format found.",
  "errors": [
    "Sheet<Products> has invalid Company Prefix and GTIN pairs (Indicator.CompanyPrefix.ItemRef): [[ABC, product-123]]."
  ]
}
```

| Warnings (non-fatal) | Description | Message Format |
| --- | --- | --- |
| duplicate header | A worksheet contains multiple copies of header entries (columns) | `Sheet <sheet_name> contains duplicate header(s) <header_names>. Only the last field will be used.` |


| Errors (fatal) | Description | Message Format |
| --- | --- | --- |
| Excess Sheets | The workbook contains too many sheets | `Generation of type <message_type> only expects sheets <sheet_names>, but found excess sheets <sheet_names>.` |
| Missing Sheet | The workbook is missing a required worksheet | `Missing Sheet <sheet_name>` |
| Missing Header | A worksheet is missing a header entry (column) | `Sheet <sheet_name> missing header(s) <header_names>` |
| Duplicate Required Header | A worksheet contains multiple copies of required header entries (columns) | `Sheet <sheet_name> contains duplicate required header(s) <header_names>` |
| Invalid Company Prefix | Error with either the company prefix and/or the GTIN (see [IFT Solution Errors](api-IFT-Error-Messages) for formatting guidelines) | `Sheet<sheet_names> has invalid Company Prefix and GTIN pairs (Indicator.CompanyPrefix.ItemRef): [<company_prefix>,<GTIN>].` |
| Duplicate Event Ids | Duplicate event identifiers were found | `Sheet <sheet_name> contains duplicate event ids <id_list>` |
| Missing Field | The row specified is missing a value | `Sheet<sheet_name> row<row_name> missing values <values>` |

***

## Next Steps

Once you have successfully converted your Excel data to XML, you will submit the returned XML files to [IFT Connector](how-to-upload-data-to-IFT) for ingestion into the system.