# Thought Process
# The impacted database tables for this user story are:
# 1) Table: product
#    - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# 1) For adding a product:
#    - If (userType == null || !userType.equals("admin")): Redirect to login.jsp
#    - Else if (userName == null || password == null): Redirect to login.jsp
# 
# The scenarios derived from this analysis are:
# 1) Happy Path: Admin successfully adds a new product with valid details.
# 2) Negative Path: Admin attempts to add a product with an existing ID and sees an error message.
# 3) Boundary Case: Admin leaves required fields empty and sees an error message.

Feature: Product Management - Add New Products

  Background:
    Given the admin is logged in

  Scenario: Successfully add a new product
    When the admin creates a "product" with ID "P20230423099999"
    And the admin sets the "name" of "product" with ID "P20230423099999" to "New Product"
    And the admin sets the "type" of "product" with ID "P20230423099999" to "mobile"
    And the admin sets the "info" of "product" with ID "P20230423099999" to "This is a new product."
    And the admin sets the "price" of "product" with ID "P20230423099999" to 9999.99
    And the admin sets the "quantity" of "product" with ID "P20230423099999" to 100
    Then the "product" with ID "P20230423099999" should exist

  Scenario: Attempt to add a product with an existing ID
    Given a "product" with ID "P20230423082243" exists
    When the admin creates a "product" with ID "P20230423082243"
    Then the system should display the message "Product ID already taken."

  Scenario: Attempt to add a product with empty required fields
    When the admin creates a "product" with ID "P20230423099998"
    And the admin sets the "name" of "product" with ID "P20230423099998" to ""
    And the admin sets the "price" of "product" with ID "P20230423099998" to null
    Then the system should display the message "Required fields cannot be empty."