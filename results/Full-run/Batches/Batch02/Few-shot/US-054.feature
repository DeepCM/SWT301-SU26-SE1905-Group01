Feature: Update Product Details

  Scenario: Successfully update product details
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "product" with ID "P20230423082243"
    Then the "product" with ID "P20230423082243" should exist
    Then the system should display the message "Product details updated successfully."

  Scenario: Attempt to update a non-existent product
    Given the admin is logged in
    Given a "product" with ID "P999999" does not exist
    When the admin updates the "product" with ID "P999999"
    Then the "product" with ID "P999999" should not exist
    Then the system should display the message "Product not found."

  Scenario: Attempt to update product with invalid price format
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "product" with ID "P20230423082243" to have a price of "invalid_price"
    Then the system should display the message "Invalid price format."