Feature: Update Product Stock Levels

  Scenario: Admin successfully updates the stock levels for a product
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin sets the "stock quantity" of "product" with ID "P20230423082243" to 500
    Then the "product" with ID "P20230423082243" should have "stock quantity" of 500
    Then the admin should be redirected to the "adminStock" page
    Then the system should display the message "Stock updated successfully"

  Scenario: Admin receives a notification when trying to set a negative stock amount
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin sets the "stock quantity" of "product" with ID "P20230423082243" to -10
    Then the "product" with ID "P20230423082243" should have "stock quantity" of 1000
    Then the admin should be redirected to the "adminStock" page
    Then the system should display the message "Stock level cannot be negative"

  Scenario: Admin attempts to update stock for a non-existing product
    Given the admin is logged in
    Given a "product" with ID "P999999999" does not exist
    When the admin sets the "stock quantity" of "product" with ID "P999999999" to 100
    Then the "product" with ID "P999999999" should not exist
    Then the admin should be redirected to the "adminStock" page
    Then the system should display the message "Product not found"