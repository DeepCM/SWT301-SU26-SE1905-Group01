Feature: Product Management - Deleting Products from Inventory

  Scenario: Admin deletes an available product
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin removes the "product" with ID "P20230423082243"
    Then the "product" with ID "P20230423082243" should not exist

  Scenario: Admin tries to delete a product that is part of an open order
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    Given the "order" with ID "TR10001" has "product" with ID "P20230423082243"
    When the admin removes the "product" with ID "P20230423082243"
    Then the system should display the message "Cannot delete product as it is part of an open order."

  Scenario: Admin attempts to delete a product which does not exist
    Given the admin is logged in
    Given a "product" with ID "P99999999999999" does not exist
    When the admin removes the "product" with ID "P99999999999999"
    Then the system should display the message "Product cannot be found."