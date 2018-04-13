# General Data Protection Regulation (GDPR) model

**Attention: This IFT capability is targeted for availability on May 1, 2018.**

The IBM Food Trust™ (IFT) solution complies with the EU GDPR requirements. In order to meet those requirements, Contact Information fields will be removed from the XML document formats accepted by IFT. This includes the following fields:

 | Document Type | Removed Fields |
| ---------------- | ------------- |
| Purchase Order         | StandardBusinessDocumentHeader.Sender.ContactInformation <br> StandardBusinessDocumentHeader.Receiver.ContactInformation | 
| Despatch Advice        | StandardBusinessDocumentHeader.Sender.ContactInformation <br> StandardBusinessDocumentHeader.Receiver.ContactInformation | 
| Receiving Advice | StandardBusinessDocumentHeader.Sender.ContactInformation <br> StandardBusinessDocumentHeader.Receiver.ContactInformation     |
| Master Data  | StandardBusinessDocumentHeader.Sender.ContactInformation <br> StandardBusinessDocumentHeader.Receiver.ContactInformation  |
| Master Data Facility | PartyContact |

A full list of the updated schemas will be available **May 1st, 2018**, at [Updated XML Schemas](https://fs-connector-integration.mybluemix.net/schemas/AllSchemas.zip).

To ensure that IBM Food Trust is not storing personal information on blockchain, the solution will remove any data included in these fields from submitted assets prior to storing them. Users will have the opportunity to transition to this updated data model, but must stop submitting these personal information fields by May 30, 2018. After this date, the IFT solution will return a validation error if the submitted XML document contains any of the removed fields. Users must also ensure that no personal information is contained in any additional free text fields in the submitted XML document, or in any comments, because IFT does not explicitly search for personal information.
