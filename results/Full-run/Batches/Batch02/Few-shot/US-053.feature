Feature: Product Management

  Scenario: Successfully adding a product
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423099999"
    Then the "product" with ID "P20230423099999" should exist

  Scenario: Attempting to add a product with an existing ID
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin creates a "product" with ID "P20230423082243"
    Then the system should display the message "Product ID already exists"

  Scenario: Attempting to add a product with missing required fields
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423099998"
    Then the system should display the message "Missing required product fields"