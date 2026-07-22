Feature: Product Management

  Scenario: Adding a product with valid details
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423082243"
    Then the "product" with ID "P20230423082243" should exist

  Scenario: Adding a product with blank required fields
    Given the admin is logged in
    When the admin creates a "product" with ID ""
    Then the system should display the message "Required fields cannot be blank"

  Scenario: Adding a product with a price below zero
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423082243" and sets the "pprice" of "P20230423082243" to -1
    Then the system should display the message "Price must be a positive value"