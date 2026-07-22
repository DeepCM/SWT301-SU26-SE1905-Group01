Feature: Product Management

  Scenario: Successfully remove a product from inventory
    Given the admin is logged in
    Given a "product" with ID "P20230423084144" exists
    When the admin removes the "product" with ID "P20230423084144"
    Then the "product" with ID "P20230423084144" should not exist
    Then the admin should be redirected to the "adminViewProduct" page
    Then the system should display the message "Product successfully removed."

  Scenario: Attempt to remove a non-existent product
    Given the admin is logged in
    Given a "product" with ID "P99999999999999" does not exist
    When the admin removes the "product" with ID "P99999999999999"
    Then the system should display the message "Error: Product does not exist."

  Scenario: Attempt to remove a product without being logged in
    Given the admin is not logged in
    When the admin tries to remove the "product" with ID "P20230423084144"
    Then the admin should be redirected to the "login" page