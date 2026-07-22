Feature: Update Product Information in Inventory

  Scenario: Happy Path - Admin updates product information successfully
    Given the admin is logged in
    And a "product" with ID "P20230423082243" exists
    When the admin updates the "product" with ID "P20230423082243"
    Then the "product" with ID "P20230423082243" should exist
    And the admin should be redirected to the "adminStock" page
    And the system should display the message "Product information updated successfully"

  Scenario: Negative Path - Admin attempts to update with an invalid product ID
    Given the admin is logged in
    And a "product" with ID "INVALID_ID" does not exist
    When the admin tries to update the "product" with ID "INVALID_ID"
    Then the system should display the message "Error: Product ID does not exist"
    And the admin should be redirected to the "adminStock" page

  Scenario: Boundary Case - Admin submits without changing any details
    Given the admin is logged in
    And a "product" with ID "P20230423082243" exists
    When the admin submits the update without changing any details for the "product" with ID "P20230423082243"
    Then the system should display the message "No changes made"
    And the admin should be redirected to the "adminStock" page