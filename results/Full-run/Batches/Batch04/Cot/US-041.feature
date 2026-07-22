# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - Accessing the inventory section requires the user to be logged in as an admin.
#    - If the user is not logged in as an admin, they should be redirected to the login page with an error message.
#    - If there are no products in the inventory, a message should indicate that the inventory is currently empty.

Feature: Admin Inventory Management
  As an admin
  I want to review inventory levels
  So that I can manage stock effectively

  Background:
    Given the admin is logged in

  Scenario: View inventory with products listed
    When the admin accesses the inventory section
    Then the admin should see a list of all products and their quantities

  Scenario: Access inventory without admin privileges
    Given the admin is not logged in
    When the admin accesses the inventory section
    Then the admin should be redirected to the "login" page
    And the system should display the message "Insufficient privileges"

  Scenario: View inventory when no products are listed
    Given a "product" with ID "P20230423082243" does not exist
    When the admin accesses the inventory section
    Then the system should display the message "The inventory is currently empty"