# Test Data

**IBM Food Trust&trade;** allows users to create and use test namespaces for IBM Food Trust data.  Using a test namespace delineates the uploaded data as test data, which can later be deleted by IBM Food Trust Support upon request.

## Namespace

Unlike the production namespace, when using a test namespace, IBM Food Trust does not push the data uploaded to the blockchain that backs IBM Food Trust.  Any data in a test namespace will appear and behave in the exact manner in the user experience. Thus, when using a test namespace, any possible user scenarios can be completely tested, and will generate the same results as if the test was done in the production namespace.

It should be noted that while the test namespace data is delineated from regular production data, the test namespace data is not isolated from regular production data.  This means that test namespace data can reference existing production master data or events, or vice versa. Thus, the end user must be particularly careful when using a mix of test namespaces and regular production data to ensure that the user is aware of the test data and test scenarios. 

## Production Data

When using a mix of production data and test namespaces, the user may want to consider using a naming convention for the test data that will delineate it from the production data. While IBM Food Trust is able to delineate the test namespace data from the production data, the namespace for a specific asset is not exposed via the user experience.  Thus, the end user would not have this information readily available unless they previously logged and tracked this themselves. This is why using a specific naming format for test data may prove useful, to ensure that the end user knows what is test data and what is production data.

To use a test namespace, the IFT-Test-Namespace header **must be** added to the REST request on any data uploaded to IBM Food Trust.  The IFT-Test-Namespace header value will be the name of the desired test namespace.  If the namespace does not already exist, IBM Food Trust will create the namespace.

## How it Works

* A test namespace can be used to delineate test data from production data.
* A test namespace does not isolate test data from production data.
* The IFT-Test-Namespace header is used to write data to a test namespace.
* Multiple test namespaces can be created.
* Test namespaces are not supported for Fresh Insights data.
* Test namespaces and test data can be deleted by the IBM Food Trust Support team upon request, through an <a href="https://www.ibm.com/mysupport/s/topic/0TO500000001y2FGAQ/food-trust?language=en_US&productId=01t50000004XBJaAAO" target="_blank">IBM Food Trust Support</a> ticket.
* **You must record** and save the names of all test namespaces used in order to reference them in a delete request.
* Test namespaces can be **defined ONLY through REST API calls**. Identifying test namespace data is not supported via UI data entries, spreadsheet uploads, or through the Product Scenarios builder.

## Related Topics:

- Support page: [How to upload IBM Food Trust XML with test data](http://www.ibm.com/support/docview.wss?uid=ibm10794887)
