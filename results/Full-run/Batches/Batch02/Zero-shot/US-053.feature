Feature: Product Management

  Scenario: Happy Path - Adding a product successfully
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423082243"
    Then the "product" with ID "P20230423082243" should exist

  Scenario: Negative Path - Adding a product with an existing ID
    Given a "product" with ID "P20230423082243" exists
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423082243"
    Then the system should display the message "Product ID already exists"

  Scenario: Boundary Case - Adding a product with missing name
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423084144"
    Then the system should display the message "Missing required product fields"