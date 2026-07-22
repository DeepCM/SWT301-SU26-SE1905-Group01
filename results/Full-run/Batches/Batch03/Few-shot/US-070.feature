Feature: Add New Products to Inventory

  Scenario: Successfully adding a new product
    Given the admin is logged in
    Given a "product" with ID "P20230423099999" does not exist
    When the admin creates a "product" with ID "P20230423099999"
    Then the "product" with ID "P20230423099999" should exist
    Then the admin should be redirected to the "adminStock" page
    Then the system should display the message "Product added successfully."

  Scenario: Attempting to add a product with an existing ID
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin creates a "product" with ID "P20230423082243"
    Then the "product" with ID "P20230423082243" should exist
    Then the admin should be redirected to the "adminStock" page
    Then the system should display the message "Error: Product ID already exists."

  Scenario: Failing to fill required fields
    Given the admin is logged in
    Given a "product" with ID "P20230423099998" does not exist
    When the admin creates a "product" with ID "P20230423099998"
    Then the "product" with ID "P20230423099998" should not exist
    Then the admin should be redirected to the "adminStock" page
    Then the system should display the message "Error: Required fields must be filled."