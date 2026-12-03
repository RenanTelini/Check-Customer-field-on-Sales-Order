# Check Customer Field on Sales Order

## Overview

This project demonstrates how to use **AL in Microsoft Dynamics 365 Business Central** to validate whether a customer is allowed to be used in Sales Orders.

A custom Boolean field, **"Use this customer?"**, is added to the Customer Card. If the field is disabled, the system prevents the customer from being selected on a Sales Order and also checks the condition before posting.

## Features

- Adds a custom Boolean field to the Customer table and displays it on the Customer Card.
- Validates the customer when a customer is selected on a Sales Order.
- Performs an additional validation before posting.

## Demonstration

### Customer Card

The **"Use this customer?"** field is left unchecked on the Customer Card.

<img src="Images/Customer - Card Extension - False value - Image .png" alt="Customer Card showing the 'Use this customer?' field unchecked">

### Creating a Sales Order

When the user tries to create a Sales Order for this customer, an error message is displayed.

<img src="Images/Error Message - Image.png" alt="Error message displayed when selecting the customer">

### Posting a Sales Order

The customer is also validated when the user attempts to post the sales order.

<img src="Images/Error Message when click to Post - Image.png" alt="Error message displayed when attempting to post the Sales Order">

## Technologies

- AL (Application Language)
- Microsoft Dynamics 365 Business Central
- Table Extensions, Page Extensions and Codeunits
- Event Subscribers