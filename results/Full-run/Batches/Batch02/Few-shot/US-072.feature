Feature: Product Management - Remove Products from Inventory

  Scenario: Successfully remove a product from inventory
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin removes the "product" with ID "P20230423082243"
    Then the "product" with ID "P20230423082243" should not exist
    Then the admin should be redirected to the "adminViewProduct" page
    Then the system should display the message "Product successfully removed."

  Scenario: Attempt to remove a non-existent product
    Given the admin is logged in
    Given a "product" with ID "P99999999999" does not exist
    When the admin tries to remove the "product" with ID "P99999999999"
    Then the system should display the message "Error: Product does not exist."

  Scenario: Attempt to remove a product while not logged in
    Given the admin is not logged in
    When the admin attempts to remove the "product" with ID "P20230423082243"
    Then the admin should be redirected to the "login" page