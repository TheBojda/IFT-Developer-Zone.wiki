# IBM Food Trust&trade; (IFT) Components

This document describes the IBM Food Trust (IFT) components:

1. [Authentication](#authentication)
2. [Connections](#connections)
3. [UI](#ui)

## Authentication

The IFT Authentication component handles the issuance and maintenance of access tokens (aka authentication tokens or JSON Web Tokens (JWT)) for the IFT solution. Each registered user (human, system or application) must obtain an access token in order to use IFT. 

There are two types of users in the IFT solution:
1. **Human Users** are authenticated via their IBM identity service (IBMid) username (email address) and password. Authenticated human users can interact directly with the IFT network.
2. **System Users** (systems or applications) are authenticated via System ID, Client ID and secret (token). A system user ID must also be created for any application program that calls IFT APIs.

Each user type is authenticated by a separate mechanism: 

    Figure 1. **Human User Authentication Flow**

![HumanUserAuthFlow.png](images/HumanUserAuthFlow.png) 

    Figure 2. **System User Authentication Flow**

![SOEUserAuthFlow.png](images/SOEUserAuthFlow.png) 

The granted access tokens expire after three hours, but can be renewed prior to expiration. See [How to obtain an authentication token](how-to-get-auth-token) for more information on tokens.

## Connections

The IFT Connections component provides API endpoints that accept incoming XML messages and converts them to IFT message format (JSON). These connection endpoints also perform some lightweight verification to ensure that certain message elements conform to standards for the solution, including checks on GTINs and GLNs for length and check digits.

## UI

The IFT UI component provides an easy method to track and trace food products along the supply chain, from farmer to retailer. Once data for a specific product has been uploaded by at least two supply chain participants, a trace of the product can be performed:

    Figure 3. IFT Trace and Recall screenshot  
    
![IFT-trace&recall-screenshot.png](images/IFT-trace&recall-screenshot.png) 