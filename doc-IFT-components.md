# IBM Food Trust&trade; (IFT) System Components

## Authentication

The authentication component handles the issuance and maintenance of Access Tokens to the IFT solution. You will need to obtain a token before you can interact with the system to submit data.

There are two types of users in the IFT solution:
1. **Human Users**: Physical users that are authenticated via IBM Identity Service (BlueID) username/password. These human users will interact directly with the IFT System.
2. **System of Engagement (SOE) Users**: System users that are authenticated via System ID/Client ID/secret. A system user needs to be created for running an application program that uses IFT APIs.

Each user type is authenticated via separate mechanisms, but will generate a valid Access Token. 

**Human User Authentication Flow**

![HumanUserAuthFlow.png](images/HumanUserAuthFlow.png) 

**SOE User Authentication Flow**

![SOEUserAuthFlow.png](images/SOEUserAuthFlow.png) 

The token that is returned expires after three hours, but can be renewed prior to expiration. 

See the [How-To section](how-to-get-auth-token) for more information about working with authentication tokens.

## Connections

Connections to IFT accept incoming XML messages and convert them into the IFT message format. These connection endpoints also perform some lightweight verification to ensure that the certain message elements conform to standards for the solution. This includes checks on GTINs and GLNs for length and check digits.

## UI

One of the features of the IFT system is to provide an easy and quick way to track a shipment of food from the farmer to the retailer. Once data from at least two parties in your supply chain have uploaded information about a specific product, a trace can be performed:

    Figure 1. IFT Trace and Recall screenshot  
    
![IFT-trace&recall-screenshot.png](images/IFT-trace&recall-screenshot.png) 