Feature: Update Stock Levels for Existing Products

  Background:
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists

  Scenario: Successfully update stock levels
    When the admin sets the "stock quantity" of "product" with ID "P20230423082243" to 500
    Then the "product" with ID "P20230423082243" should have "stock quantity" of 500
    Then the admin should be redirected to the "adminStock" page
    Then the system should display the message "Stock updated successfully"

  Scenario: Attempt to update with an invalid product ID
    Given a "product" with ID "P999999999" does not exist
    When the admin sets the "stock quantity" of "product" with ID "P999999999" to 100
    Then the admin should be redirected to the "adminStock" page
    Then the system should display the message "Product does not exist"

  Scenario: Attempt to reduce stock below zero
    When the admin sets the "stock quantity" of "product" with ID "P20230423082243" to -10
    Then the admin should be redirected to the "adminStock" page
    Then the system should display the message "Stock level cannot be negative"