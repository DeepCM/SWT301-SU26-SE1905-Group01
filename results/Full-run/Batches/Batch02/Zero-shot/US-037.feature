Feature: Product Management

  Scenario: Admin adds a new product successfully
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423084146"
    Then the "product" with ID "P20230423084146" should exist

  Scenario: Admin tries to add a product with an existing ID
    Given the admin is logged in
    Given a "product" with ID "P20230423084144" exists
    When the admin creates a "product" with ID "P20230423084144"
    Then the system should display the message "Duplicate product ID"

  Scenario: Admin tries to add a product with empty required fields
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423084147"
    Then the system should display the message "Required fields cannot be empty"