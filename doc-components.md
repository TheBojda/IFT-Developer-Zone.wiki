# Authentication

The IBM Food Trust&trade; authentication handles the issuance and maintenance of access tokens (aka authentication tokens or JSON Web Tokens (JWT)) for the IBM Food Trust solution. Each registered user (human, system or application) must obtain an access token in order to use IBM Food Trust. 

There are two types of users in the IBM Food Trust solution:
1. **Human Users** are authenticated via their IBM identity service (IBMid) username (email address) and password. Authenticated human users can interact directly with the IBM Food Trust network.
2. **System Users** (systems or applications) are authenticated via System ID, Client ID and secret (token). A system user ID must also be created for any application program that calls IBM Food Trust APIs.

Each user type is authenticated by a separate mechanism: 

    Figure 1. Human User Authentication Flow

![HumanUserAuthFlow.png](images/HumanUserAuthFlow.png) 

    Figure 2. System User Authentication Flow

![SOEUserAuthFlow.png](images/SOEUserAuthFlow.png) 

The granted access tokens expire after three hours, but can be renewed prior to expiration. See [How to obtain an authentication token](How-To-Get-an-Authentication-Token-for-System-Users) for more information on tokens.
