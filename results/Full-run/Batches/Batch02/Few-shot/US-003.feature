Feature: Product Management

  Scenario: Happy Path - Adding a new product
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423099999"
    Then the "product" with ID "P20230423099999" should exist

  Scenario: Negative Path - Adding a product with an existing product ID
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin creates a "product" with ID "P20230423082243"
    Then the "product" with ID "P20230423082243" should not exist
    Then the system should display the message "Product ID already exists"

  Scenario: Boundary Case - Adding a product with missing name
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423099998"
    Then the "product" with ID "P20230423099998" should not exist
    Then the system should display the message "Product name is required"