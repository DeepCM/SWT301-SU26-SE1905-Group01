Feature: Update Product Details

  Scenario: Happy Path - Update product successfully
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "product" with ID "P20230423082243"
    Then the system should display the message "Product updated successfully."

  Scenario: Negative Path - Update non-existent product
    Given the admin is logged in
    Given a "product" with ID "P999999" does not exist
    When the admin updates the "product" with ID "P999999"
    Then the system should display the message "Product not found."

  Scenario: Boundary Case - Update with invalid price format
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "product" with ID "P20230423082243" to have a price of "invalid_price"
    Then the system should display the message "Invalid price format."