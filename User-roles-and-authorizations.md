# User roles and authorizations
The IBM Food Trust solution assigns predefined **Roles** that grant human users **Authorization** to execute specific network tasks on behalf of their **Organization**. Assigning roles enables **Account Administrators** to easily control the level of access provided to each individual user in their Organization.

When **Onboarding** new human users to the IBM Food Trust solution, an Account Administrator for your Organization must assign one or more Roles to each user. Before assigning roles, the following prerequisites must be met: 

* Your Organization and your Account Administrator must be onboarded to IBM Food Trust.
* Each user being onboarded must have a registered IBMid: https://w3id.sso.ibm.com.

**Note**: System users are not assigned Roles in IBM Food Trust.

## Roles

The IBM Food Trust solution provides the following predefined user roles:

**Account Owner** - Specific human user who can: Manage Organization account settings and subscriptions (Membership). 

**Account Administrator** - Specific human user who can: a) Add, Delete, and Modify users; b) Modify Organization settings.

**Certifications Manager** - Specific human user who can: Add, Delete, and Modify Certifications (Certificates and related documents). 

**Food Safety Team Member** - General human user who can: a) View data (with Organization-level authorization); b) Trace products; c) View certifications.

**Onboarding Team Member** - Specific human user who can: a) Create product scenarios; b) Upload data.

**Note**: Only the Organization that owns (uploads) data can grant access to the data to another Organization.

## Procedure - Add or Modify Roles 

An Account Administrator for your Organization can Add or Modify Roles:

1. Log in to the IBM Food Trust UI, as Account Administrator.
1. Select the User Management component.
1. Select the HUMAN USERS tab.
1. To Add Roles for a new human user, select the new user icon. Add the User and select the Roles to assign.
1. To Modify Roles assigned to a human user, select a user a click the edit icon. Select the Roles to assign.