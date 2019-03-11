# User roles
IBM Food Trust provides static **Roles** that grant human users authorization to execute network tasks on behalf of their **Organization**. Assigning roles enables **Account Administrators** to easily control the level of access provided to each individual user in their Organization.

When **Onboarding** new human users to the IBM Food Trust solution, an Account Administrator for your Organization must assign one or more Roles to each user. Before assigning roles, the following prerequisites must be met: 

* Your Organization and your Account Administrator **must be onboarded** to IBM Food Trust.
* Each user being onboarded **must have a registered IBMid**: https://w3id.sso.ibm.com.

**Note**: System users are not assigned roles in IBM Food Trust.

## Roles and authorizations

IBM Food Trust **Roles** and **Authorizations** are detailed below (Table 1). Each IBM Food Trust human user can be assigned to multiple roles; system users are not assigned to roles. Note that ONLY the Account Administrator role inherits authorizations granted by other roles, as described in the table. 

Table 1. IBM Food Trust Roles and Authorizations

| User Role | Authorizations | Module* |
| --------- | ------------- | ------ |
| **(All registered users)**  | View Organization's IBM Food Trust home page           | Home |
|                             | Read and Download all data uploaded by user's Organization | Data |
|                             | Read all data shared with user's Organization          | Trace |  
|                             | Read Certificates owned by user's Organization         | Certificates |
|                             | Read Certificates shared with user's Organization      | Certificates |
|                             |                                                        |              |
| **Onboarding Team Member**  | Upload data for user's Organization                    | Data         |
|                             | Create Products and Facilities                         | Onboarding   |             
|                             | Create Product Scenarios                               | Onboarding   |
|                             | Bulk Upload Product Scenario data                      | Onboarding   |
|                             |                                                        |              |
|  **Certificate Manager**    | Create and Modify certificates for user's Organization | Certificates |
|                             |                                                        |              |
|  **Account Administrator**  | Create and Modify human users and system users         | Users        |
|                             | Assign and Modify user roles                           | Users        |
|                             | View Organization's IBM Food Trust usage               | Activity     |  
|                             | Select or Change Organization's Data Access Control Policy       | Onboarding   |
|                             |                                                        |              |
|  **Account Owner**          | Purchase and Renew subscriptions to IBM Food Trust Modules | Membership   |   
|                             |                                                        |              |

**&#42; Subscriptions required for optional modules**

## Procedure - Add or Modify Role assignments

An **Account Administrator** for your Organization can Add or Modify User Role assignments:

1. Log in to the IBM Food Trust UI, as Account Administrator.
1. Select the User Management component.
1. Select the HUMAN USERS tab.
1. To Add Roles for a new human user, select the new user icon. Add the User and select the Roles to assign.
1. To Modify Roles assigned to a human user, select a user a click the edit icon. Select the Roles to assign.