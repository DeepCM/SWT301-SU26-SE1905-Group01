Feature: Update Product Details

  Scenario: Admin updates product details successfully
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "product" with ID "P20230423082243"
    Then the "product" with ID "P20230423082243" should exist
    Then the admin should be redirected to the "adminViewProduct" page
    Then the system should display the message "Product details updated successfully"

  Scenario: Admin attempts to update a non-existing product
    Given the admin is logged in
    Given a "product" with ID "P999999999" does not exist
    When the admin updates the "product" with ID "P999999999"
    Then the "product" with ID "P999999999" should not exist
    Then the admin should be redirected to the "adminViewProduct" page
    Then the system should display the message "Product does not exist"

  Scenario: Admin tries to update product with empty fields
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "product" with ID "P20230423082243" with empty fields
    Then the "product" with ID "P20230423082243" should exist
    Then the admin should be redirected to the "adminViewProduct" page
    Then the system should display the message "Required fields cannot be empty"