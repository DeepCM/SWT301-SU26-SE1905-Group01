Feature: Update stock levels for existing products

  Scenario: Happy path for updating stock levels
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "product" with ID "P20230423082243" to 500
    Then the "product" with ID "P20230423082243" should have "pquantity" of 500

  Scenario: Negative path for updating stock levels with invalid product ID
    Given the admin is logged in
    Given a "product" with ID "P999999" does not exist
    When the admin updates the "product" with ID "P999999" to 100
    Then the system should display the message "Product does not exist"

  Scenario: Boundary case for reducing stock below zero
    Given the admin is logged in
    Given a "product" with ID "P20230423084144" exists
    When the admin updates the "product" with ID "P20230423084144" to -1
    Then the system should display the message "Stock level cannot be negative"