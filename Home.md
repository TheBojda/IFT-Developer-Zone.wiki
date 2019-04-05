# Welcome to the **IBM Food Trust**&trade; wiki!

This wiki contains prerequisites and instructions for your **Organization** to onboard and get started using IBM Food Trust. If at any time you need more help, just click the [Get Support](https://www.ibm.com/mysupport/s/topic/0TO500000001y2FGAQ/food-trust?language=en_US&productId=01t50000004XBJaAAO) link.

(**Usage Tip** - Right-click on remote links to open a new tab or window.)

## Prerequisites

To start onboarding your organization to IBM Food Trust, you must meet the following prerequisites:

1. You have an <a href='#' onclick="window.open('https://www.ibm.com/us-en/marketplace/food-trust/purchase', '_blank', 'toolbar=0,location=0,menubar=0,width=1000,height=600,top=100,left=800,cellpadding=2');" target="IBM Cloud">IBM Marketplace</a>
1. You have an [IBMid](https://www.ibm.com/account/us-en/signup/register.html).
2. Your **Organization** has joined [IBM Food Trust](https://www.ibm.com/us-en/marketplace/food-trust/purchase).
3. You are a registered user assigned to the IBM Food Trust [Account Administrator](https://food.ibm.com/manageUsers?=) role for your organization.

## Onboarding

Depending on your role as [Business User](#Business-User), [Supply Chain Expert](#Supply-Chain-Expert), or [Data Integration Expert](#Data-Integration-Expert), you will complete the following tasks to onboard your Organization to IBM Food Trust. 

**Prerequisite**: All IBM Food Trust users must have a registered [IBM ID](https://w3id.sso.ibm.com).

### Business User

As a **Business User**, you will complete the following onboarding tasks for your Organization ([Account Owner](https://food.ibm.com/manageUsers?=) role required):

1. [Register your Organization](https://www.ibm.com/us-en/marketplace/food-trust/purchase) with IBM Food Trust.
2. Subscribe to additional [IBM Food Trust Modules](https://food.ibm.com/account-summary) on [IBM Marketplace](https://www.ibm.com/us-en/marketplace/food-trust/purchase).
3. [Register your users](https://food.ibm.com/manageUsers), including assigning them to their required [roles](User-roles-and-authorizations).

### Supply Chain Expert

As a **Supply Chain Expert**, you will complete the following onboarding tasks for your Organization ([Onboarding Team Member](https://food.ibm.com/manageUsers?=) role required):

1. Model your supply chain processes using your preferred method, such as the [Product Scenarios Builder](https://food.ibm.com/self-guided-onboarding/process-maps/maps).
2. Save the results of your modeling in XML format&mdash;the Product Scenarios Builder does this for you. [Sample XML Document Models](Message-Types) are also provided.
3. Pass your XML Document Models to your Organization's Data Integration Experts. 

### Data Integration Expert

As a **Data Integration Expert**, you will complete the following onboarding tasks for your Organization ([Onboarding Team Member](https://food.ibm.com/manageUsers?=)) role required.

1. Collect the XML Document Models created by your Supply Chain Experts.
2. Collect the [GS-1](doc-GS1) Identifiers for the Headquarters (Prefixes), Products (GTINs and URNs), and Facilities (GLNs) identified in your XML Document Models. (If necessary, you can request [IBM Food Trust Identifiers](doc-IBMFoodTrust-ID-(identifiers)) in the [Onboarding Module](https://food.ibm.com/self-guided-onboarding)).
3. Register your [Prefixes and Headquarters](https://food.ibm.com/self-guided-onboarding/manage-data/headquarters), [Products](https://food.ibm.com/self-guided-onboarding/manage-data/products), and [Facilities](https://food.ibm.com/self-guided-onboarding/manage-data/facilities) with IBM Food Trust.
4. Map your supply chain data to your XML document models. 
5. Upload your XML data using the [IBM Food Trust Connector API](https://food.ibm.com/ift/api/connector/swagger-ui.html).

### Related Information 

- End-to-End Organization [Onboarding Steps](doc-Onboarding-Checklist)
