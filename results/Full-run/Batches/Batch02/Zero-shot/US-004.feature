Feature: Product Management

  Scenario: Happy Path - Update existing product details
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "product" with ID "P20230423082243"
    Then the "product" with ID "P20230423082243" should exist

  Scenario: Negative Path - Update non-existent product
    Given the admin is logged in
    Given a "product" with ID "non_existent_id" does not exist
    When the admin updates the "product" with ID "non_existent_id"
    Then the system should display the message "Product cannot be found"

  Scenario: Boundary Case - Update product price to negative value
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "product" with ID "P20230423082243" to have a price of -1
    Then the system should display the message "Prices must be non-negative"