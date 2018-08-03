# IBM Food Trust&trade; Components

This document describes the IBM Food Trust components:

1. [Authentication](#authentication)
2. [Connections](#connections)
3. [UI](#ui)

## Authentication

The IBM Food Trust Authentication component handles the issuance and maintenance of access tokens (aka authentication tokens or JSON Web Tokens (JWT)) for the IBM Food Trust solution. Each registered user (human, system or application) must obtain an access token in order to use IBM Food Trust. 

There are two types of users in the IBM Food Trust solution:
1. **Human Users** are authenticated via their IBM identity service (IBMid) username (email address) and password. Authenticated human users can interact directly with the IBM Food Trust network.
2. **System Users** (systems or applications) are authenticated via System ID, Client ID and secret (token). A system user ID must also be created for any application program that calls IBM Food Trust APIs.

Each user type is authenticated by a separate mechanism: 

    Figure 1. Human User Authentication Flow

![HumanUserAuthFlow.png](images/HumanUserAuthFlow.png) 

    Figure 2. System User Authentication Flow

![SOEUserAuthFlow.png](images/SOEUserAuthFlow.png) 

The granted access tokens expire after three hours, but can be renewed prior to expiration. See [How to obtain an authentication token](How-To-Get-an-Authentication-Token-for-System-Users) for more information on tokens.

## Connections

The IBM Food Trust Connections component provides API endpoints that accept incoming XML messages and converts them to IBM Food Trust message format (JSON). These connection endpoints also perform some lightweight verification to ensure that certain message elements conform to standards for the solution, including checks on GTINs and GLNs for length and check digits.

## UI

The IBM Food Trust UI component provides an easy method to track and trace food products along the supply chain, from farmer to retailer. Once data for a specific product has been uploaded by at least two supply chain participants, a trace of the product can be performed:

    Figure 3. IBM Food Trust Trace and Recall screenshot  
    
![IBMFoodTrust-trace&recall-screenshot.png](images/IBMFoodTrust-trace&recall-screenshot.png) 