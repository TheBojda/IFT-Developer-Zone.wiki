# Upload Test Data

IBM Food Trust allows users to create and use test namespaces for IBM Food Trust Data.  Using a test namespace delineates the uploaded data as test data which can later be deleted by IBM Food Trust Support upon request.

## Namespace

Unlike the production namespace, when using a test namespace, IBM Food Trust does not push the data uploaded to the Block Chain which backs IBM Food Trust.  Any data in a test namespace will appear and behave in the exact manner in the user experience.   Thus, when using a test namespace any possible user scenarios can be completely tested, and will generate the same results as if the test was done in the production name space.

It should be noted that while the test namespace data is delineated from regular production data, the test namespace data is not isolated from regular production data.  This means that test namespace data can reference already existing production master data or events or vice versa.  Thus, the end user must be particularly careful when using a mix of test name spaces and regular production data to ensure that the user is aware of the test data and test scenarios. 

## Production Data

When using a mix of production data and test namespaces the user may want to consider using a naming convention for the test data that will delineate it from the production data.  While IBM Food Trust is able to delineate the test namespace data from the production data, the namespace for a specific asset is not exposed via the user experience.  Thus, the end user would not have this information readily available unless it was previously logged and tracked this themselves.  This is why using a specific naming format for test data may prove useful.  To ensure that the end user knows what is test data and what is production data.


To use a test namespace the IFT-Test-Namespace header **must be** added to the REST request on any data uploaded to IBM Food Trust.  The IFT-Test-Namespace header value will be the name of the test namespace that its desired to use.  If the name space does not already exist IBM Food Trust will create the namespace.

Fig 1. Example using a HTTP Client:

![How to test](images/test.jpg)

## How it Works

* A test namespace can be used to delineate test data from production data.
* A test namespace does not isolate data from other production data.
* The IFT-Test-Namespace header is used to put data into a test namespace.
* Multiple namespaces can be created if desired.
* Test namespaces and all of their data can be deleted by the IBM Food Trust Support team upon request in a IBM Support Ticket.
* Its important to save the names of the test namespaces used if its desired to delete them later. IBM Food Trust Support will require that information.
* Test namespaces cannot be set when ingesting data via methods other than REST calls such as UI entries, spread sheet data, or the IBM Food Trust Process Scenario Builder.
  

## Related Topics:

- Support page: How to upload IBM Food Trust XMLs with test data: http://www.ibm.com/support/docview.wss?uid=ibm10794887
