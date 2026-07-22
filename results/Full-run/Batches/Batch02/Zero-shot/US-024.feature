Feature: Update Product Details

  Scenario: Happy Path
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    Given I am on the update product page
    When the admin updates the "product" with ID "P20230423082243" to have "pprice" of 130000.00
    Then the "product" with ID "P20230423082243" should have "pprice" of 130000.00
    Then the system should display the message "Update was successful."

  Scenario: Negative Path
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" does not exist
    Given I am on the update product page
    When the admin tries to update the "product" with ID "P20230423082243"
    Then the system should display the message "Product not found."

  Scenario: Boundary Case
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    Given I am on the update product page
    When the admin updates the "product" with ID "P20230423082243" to have "pprice" of 0.00
    Then the system should display the message "Price must be greater than zero."