# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Column: pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For updating product stock levels, the admin must be logged in and have the userType as "admin".
#    - If the admin tries to set stock levels below zero, a notification should be displayed.
#    - If the admin attempts to update stock for a non-existing product, a notification should also be displayed.

Feature: Update Product Stock Levels
  As an admin
  I want to update product stock levels
  So that I can reflect accurate availability in the shopping cart

  Background:
    Given the admin is logged in

  Scenario: Admin successfully updates the stock levels for a product
    Given a "product" with ID "P20230423082243" exists
    When the admin sets the "pquantity" of "product" with ID "P20230423082243" to 500
    Then the "product" with ID "P20230423082243" should have "pquantity" of 500
    Then the admin should be redirected to the "adminStock.jsp" page

  Scenario: Admin receives a notification when trying to set a negative stock amount
    Given a "product" with ID "P20230423082243" exists
    When the admin sets the "pquantity" of "product" with ID "P20230423082243" to -10
    Then the system should display the message "Stock level cannot be negative"
    Then the admin should be redirected to the "adminStock.jsp" page

  Scenario: Admin attempts to update stock for a non-existing product
    Given a "product" with ID "P999999999" does not exist
    When the admin sets the "pquantity" of "product" with ID "P999999999" to 100
    Then the system should display the message "Product does not exist"
    Then the admin should be redirected to the "adminStock.jsp" page