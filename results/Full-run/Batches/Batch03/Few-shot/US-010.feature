Feature: Update Product Stock Levels

  Scenario: Happy Path - Update product stock successfully
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "stock quantity" of "product" with ID "P20230423082243" to 500
    Then the "product" with ID "P20230423082243" should have "stock quantity" of 500
    Then the admin should be redirected to the "adminStock" page
    Then the system should display the message "Product stock updated successfully"

  Scenario: Negative Path - Update product that doesn't exist
    Given the admin is logged in
    Given a "product" with ID "P999999999" does not exist
    When the admin updates the "stock quantity" of "product" with ID "P999999999" to 100
    Then the admin should be redirected to the "adminStock" page
    Then the system should display the message "Invalid product ID"

  Scenario: Boundary Case - Input negative stock level
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "stock quantity" of "product" with ID "P20230423082243" to -10
    Then the admin should be redirected to the "adminStock" page
    Then the system should display the message "Stock cannot be negative"