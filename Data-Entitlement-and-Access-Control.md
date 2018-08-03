# Data Entitlement and Access Control

The IBM Food Trust™ solution provides access control capability for all XML documents (data) uploaded to the network by member organizations. This enables the data submitter to set the access control data entitlement mode for each XML document at the time of submission, as follows: 

**Open** <br>The data is shared with **all other** IBM Food Trust member organizations, **without restriction**. (e.g. location master data for publicly-known facilities, object master data for publicly available products (GTINs)). 

**Private** <br>The data is only visible to the submitting organization, unless it is shared via **explicit grants**. (e.g. event data pertaining to an organization’s internal processes, location master data for private locations or pieces of equipment.)

**Restricted** <br>The data is only shared with the member organizations that are **explicitly referenced** in the XML document. (e.g. transactions such as purchase orders, despatch advices or receiving advices that explicitly reference other parties to the transaction.)

**Linked** <br>The document is only shared with other parties **who are involved in a business transaction** for the referenced product LGTIN. (e.g. event data related to transactions between specific parties.)

## Assigning Entitlement Mode on Data Submission

Entitlement mode is specified with an **IFT-Entitlement-Mode** header in the data submission request. If the entitlement mode is not specified, a default entitlement mode is applied, based on the type of XML document:

    Table 1. Default Data Entitlement Modes by Document Type

| Default Entitlement Mode | Document Types |
| ---------------- | ------------- |
| Open         | None | 
| Restricted        | Order Transactions <br> DespatchAdvice Transactions <br> ReceiveAdvice Transactions      | 
| Linked    | EPCIS Events <br> Object Master Data <br> Location Master Data <br> Certificates  |
| Private  | Data Payload* |

\* Certificates submitted as Data Payloads are expected to have explicit overrides for non-private use

### Valid Entitlement Mode Headers on Data Submission
 - **Open:** `IFT-Entitlement-Mode: open`
 - **Restricted:** `IFT-Entitlement-Mode: restricted`
 - **Linked:** `IFT-Entitlement-Mode: linked`
 - **Private:** `IFT-Entitlement-Mode: private`

If no **IFT-Entitlement-Mode** header is provided on data submission, the default mode will be applied based on the XML document type, as described previously in Table 1.

Specifying an invalid entitlement value will return the following error message:

```javascript
{
  "message": "bad_entitlement_mode_value is not a valid IFT-Entitlement-Mode header value!"
}
```

## Entitlement and Access Control for Existing Data

Existing data in the IBM Food Trust solution will be migrated to the new access control scheme, using the default entitlement modes for each XML document type, as described previously in Table 1.
