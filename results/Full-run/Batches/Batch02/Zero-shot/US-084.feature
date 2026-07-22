Feature: Product Management

  Scenario: Successfully adding a new product to the inventory
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423099999"
    Then the "product" with ID "P20230423099999" should exist

  Scenario: Attempting to add a product with a duplicate PID
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin creates a "product" with ID "P20230423082243"
    Then the system should display the message "Product ID already exists"

  Scenario: Attempting to add a product with missing required fields
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423099998"
    Then the system should display the message "Required fields are missing"

  Scenario: Attempting to add a product with negative pricing
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423099997"
    Then the system should display the message "Price cannot be negative"