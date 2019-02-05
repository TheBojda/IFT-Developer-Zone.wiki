# Certificate Management

A Certificate is a document signed by an issuing authority certifying a facility on the IBM Food Trust&trade; network.  It may come bundled with additional documents such as Audit Reports, Non-Conformance Reports, and Audit Addendums.

This information is stored in a `Certification` object and linked to a `Facility` on the IBM Food Trust network.

## Getting Started
Expand the application menu and select "Certificates".

![](images/cert-mgmt/menu.png)

The Certificate Management module is displayed.

![](images/cert-mgmt/module_home.png)

## View Certificates by Facility
Click the "Facility" button to open the "Facility Finder".  

![](images/cert-mgmt/facility_finder.png)

Use the "Facility Finder" to search facilities by Name, Type, Location, and GLN.

### Search by Name
Select "Name", and specify the name of the Facility in the "Facility Name" field.

![](images/cert-mgmt/facility-by-name.png)

Click "Use this Facility" to open the "Certifications for this Facility" page.

![](images/cert-mgmt/certifications-by-faciity.png)

### Search by Type and Location
Select "Type and Location", and specify Type and Location fields.

![](images/cert-mgmt/type-and-location.png)

Click "Search" to display a list of Facilities matching the search criteria.

![](images/cert-mgmt/type-location-results.png)

You may also expand the dropdown to access Certificate details directly through the Facility Finder.

![](images/cert-mgmt/selected-view-details-dropdown.png)

Click a facility to open the "Certifications for this Facility" page.

![](images/cert-mgmt/certifications-by-faciity.png)


### Search by Global Location Number (GLN)
Select "GLN", and specify the GLN in the "Facility GLN" field.

![](images/cert-mgmt/search-by-gln.png)

Press "Lookup GLN" to search by the specified GLN.

![](images/cert-mgmt/search-by-gln-results.png)

Click "Use this Facility" to open the "Certifications by Facility" page.

![](images/cert-mgmt/certifications-by-faciity.png)

#### Quick Search
To quickly search by GLN, specify the GLN in the "Facility Finder GLN" form and press "Return".

![](images/cert-mgmt/gln-shortcut.png)

## View Certificate Details

Open the "Certifications by Facility" page for the Facility containing the target Certificate.

> See "Find Facility" for additional details.

![](images/cert-mgmt/certifications-by-faciity.png)

Click "View Details" to open the "Certificate Details" page.

![](images/cert-mgmt/certificate-details.png)


## Create a New Certificate
Locate the facility to be certified using the "Facility Finder".  Click the `+ Add Certificate` button to create a new Certificate.

![](images/cert-mgmt/add-new-certificate.png)

Use the "Add a New Certification" form to enter Certificate metadata and attachments.  Press "Save" to save your changes.

![](images/cert-mgmt/new-cert-form.png)

To include more than one attachment, save and edit the Certificate for each additional attachment.


## Edit an Existing Certificate
Navigate to the "Certificate Detail" page of the target Certificate, and click "Edit".

![](images/cert-mgmt/certificate-details-edit.png)

Use the "View / Update Certificate" form to update metadata and add additional attachments.  Press "Save" to save your changes.

![](images/cert-mgmt/view-update-certificate-form.png)

## View Certificate History
Navigate to the "Certificate Detail" page of the target Certificate, and click "History".

![](images/cert-mgmt/certificate-details-history.png)

The "Certificate History" page is displayed with the "Timestamp" and "Audited By" field for each revision.

![](images/cert-mgmt/certificate-history.png)

## View Expiring Certificates

From the "Certificate Home" page, click "Expiring Certificates".

![](images/cert-mgmt/expiring-certificates.png)

All expiring Certificates to which you are entitled are displayed in the "Expired Certificates" form.

![](images/cert-mgmt/list-expiring-certificates.png)

Click a Certificate for a summary and quick links to supporting documents and the "Detailed View".

![](images/cert-mgmt/expiring-drop-down.png)

## View Expired Certificates

From the "Certificate Home" page, click "Expired Certificates".

![](images/cert-mgmt/expired-certificates.png)

All expired Certificates to which you are entitled are displayed in the "Expired Certificates" form.

![](images/cert-mgmt/expired-certificates-list.png)

Click a Certificate for a summary and quick links to supporting documents and the "Detailed View".

![](images/cert-mgmt/expired-drop-down.png)

## View Certificate Attachments

Navigate to the "Certificate Detail" page of the target Certificate and click the expand icon on the target attachment.

![](images/cert-mgmt/target-attachment.png)

The attachment is displayed in a full browser view.

![](images/cert-mgmt/expanded-attachment.png)

## API Usage (Swagger)
The API is accessible via a "Swagger" web app:

```
IBM Food Trust Production Zone: https://food.ibm.com/ift/api/cert-mgmt/v2/swagger/
IBM Food Trust Integration Zone: https://sandbox.ibm.com/ift/api/cert-mgmt/v2/swagger/
```

While primarily self-documenting, authentication and embedded details are described below.

### Authentication (Google Chrome)

Open "Google Chrome" and log in to the UI in the desired IBM Food Trust zone.

![](images/cert-mgmt/login.png)

Open the "Chrome Developer Tools" and copy the value of the "id_token" key from "local storage".

![](images/cert-mgmt/local-storage.png)

Navigate to the Swagger web app in the same IBM Food Trust zone, and click "Authorize".  Paste the "id_token" in the "bearerAuth" field.  Click "Authorize" to close the modal.

![](images/cert-mgmt/swagger-login.png)

You are now permissioned to use the Swagger endpoints.


### Embed Additional Details
Embed additional details in a Certification by including the `customFieldList` key with an array of custom fields.  Each field will be rendered in the UI based on the field type.  

For example, to render a text box displaying a URL:

```json
"customFieldList": [
  {
    "label": "NA",
    "value": "http://example.url.com?id=36287",
    "type": "url"
  }
]

```

NOTE:  This feature is under development and is subject to change.  Only a single custom field is currently supported, it must of type `url`, and the label is not used.


