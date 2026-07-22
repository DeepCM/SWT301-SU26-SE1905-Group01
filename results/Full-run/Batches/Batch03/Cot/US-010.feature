# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Column: pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For updating product stock, the admin must be logged in (userType must be "admin").
#    - If the product ID does not exist, an error message should be displayed.
#    - If the stock quantity is negative, an error message should be displayed.

Feature: Update Product Stock Levels
  As an admin
  I want to update the stock levels of products
  So that customers can see accurate availability

  Background:
    Given the admin is logged in
    And a product with ID "P20230423082243" exists

  Scenario: Successfully updating product stock level
    When the admin updates the stock level of "P20230423082243" to 500
    Then the product with ID "P20230423082243" should have stock of 500
    And the system should display the message "Product stock updated successfully."

  Scenario: Attempting to update a non-existent product
    Given a product with ID "P999999" does not exist
    When the admin tries to update the stock level of "P999999" to 100
    Then the system should display the message "Invalid product ID."

  Scenario: Attempting to set a negative stock level
    When the admin updates the stock level of "P20230423082243" to -10
    Then the system should display the message "Stock cannot be negative."