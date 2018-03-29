# IBM Food Trust&trade; Excel File Converter

**Contents:**
1. [Overview](#overview)
1. [Sample Files](#sample-files)
1. [Empty Template Files](#empty-template-files)
1. [Usage](#usage)
1. [Swagger API](#swagger-api)
1. [API Responses](#api-responses)
1. [Next Steps](#next-steps)

## Overview

IBM Food Trust (IFT) **Excel File Converter** converts Microsoft&reg; Excel files into JSON format for submission to [IFT XML Generator](tool-XML-Generator). Used together, the tools enable you to easily generate valid IFT messages from Excel files. Two endpoints are provided&mdash;one for generating single messages, and one for generating a logical sequence of supply chain messages (scenario).

To start, download a sample Excel spreadsheet (see below) and review the worksheets and the layout required by Excel File Converter. For either a single message or a scenario, your input file will contain two worksheets&mdash;one for locations and one for products. Together, these two worksheets consist of your **Master Data**, and provide a single source of attributes and values for easy reuse. The worksheets contain drop-down lists to easily select values that Excel File Converter requires. 

## Sample Files

* Single event samples:
    * [Products](files/excel_converter/samples/single_event/BobsFarmHouseSampleProducts.xlsx)
    * [Facilities](files/excel_converter/samples/single_event/BobsFarmHouseSampleFacilities.xlsx)
    * [Purchase Order](files/excel_converter/samples/single_event/BobsFarmHouseSamplePO.xlsx)
    * [Despatch Advice](files/excel_converter/samples/single_event/BobsFarmHouseSampleDA.xlsx)
    * [Receive Advice](files/excel_converter/samples/single_event/BobsFarmHouseSampleRA.xlsx)
    * [EPCIS Events](files/excel_converter/samples/single_event/BobsFarmHouseSampleEvents.xlsx)

* [Scenario event sample](files/excel_converter/samples/BobsFarmHouseSample.xlsx)

## Empty Template Files

To use the templates simply double-click to open the file and select `File -> Save As` and select `Excel Workbook (.xslx)` as the extension.

* Single event templates:
    * [Products](files/excel_converter/templates/single_event/IFT_Products_Template.xltx)
    * [Facilities](files/excel_converter/templates/single_event/IFT_Facilities_Template.xltx)
    * [Purchase Order](files/excel_converter/templates/single_event/IFT_PurchaseOrder_Template.xltx)
    * [Despatch Advice](files/excel_converter/templates/single_event/IFT_DespatchAdvice_Template.xltx)
    * [Receive Advice](files/excel_converter/templates/single_event/IFT_ReceiveAdvice_Template.xltx)
    * [EPCIS Events](files/excel_converter/templates/single_event/IFT_Events_Template.xltx)

* [Scenario event template](files/excel_converter/templates/IFT_Scenario_Template.xltx)

## Usage

Once you become comfortable with the input file format, you can either modify your downloaded sample (or create it programmatically) and submit it to Excel File Converter. If you have multiple single events to convert to JSON, simply enter the additional events on their corresponding worksheets and submit them to the tool:

For details on uploading data to IFT (integration environment), refer to [submitting a message to IFT](how-to-submit-message-to-IFT).

**Attention**: To comply with data privacy laws, **NO** data that personally identifies an individual can be submitted to IBM Food Trust.

**NOTE**: To submit JSON produced by Excel File Converter to XML Generator, you must set the strict mode header (X-Strict-Mode) to `false`, as described in the [XML Generator Usage](tool-XML-Generator#usage) documentation.

## Swagger API
The [Excel File Converter API](https://ift-converter-dev.mybluemix.net/swagger-ui.html#!/Convert/convertFileUsingPOST) is available on Swagger.

### Endpoint Prerequisite
To submit data to an [Excel File Converter](https://ift-converter-dev.mybluemix.net/swagger-ui.html#!/Convert/convertFileUsingPOST) endpoint, you must include the following Authorization Header:

| Header | Value |
| --- | --- |
| Authorization | Bearer &lt;token&gt; |

**Note**: If necessary, refer to the details on [obtaining a valid authentication token](how-to-get-auth-token).

## Single Event Endpoint

To convert one or more single messages to JSON, call the following endpoint:

| HTTP Method| Endpoint | Purpose |
| --- | --- | --- |
| POST | /fs/scenario/converter/v1/excelSingles | Accepts one or more Excel file representations of single events, and returns JSON for XML Generator|

## Scenario Endpoint

To convert a scenario (multiple logical messages) to JSON, call the following endpoint:

| HTTP Method | Endpoint | Purpose |
| --- | --- | --- |
| POST | /fs/scenario/converter/v1/excel | Accepts an Excel file representation of a scenario (multiple logical messages), and returns JSON for XML Generator |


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

For additional error messages, refer to [IFT Solution Errors](IFT-Solution-Errors).

***

## Next Steps

Once you have successfully converted your Excel data to JSON, you will submit the returned JSON files to [XML Generator](tool-XML-Generator) for conversion to XML.