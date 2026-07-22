Feature: Update Product Information in Inventory

  Scenario: Happy Path
    Given the admin is logged in
    And the admin enters valid updated details for product ID "12345"
    When the admin submits the update
    Then the product information is updated in the database
    And the HTTP response code is 200

  Scenario: Negative Path
    Given the admin is logged in
    And the product ID "99999" does not exist
    When the admin tries to update the product
    Then an error message is displayed
    And the HTTP response code is 404

  Scenario: Boundary Case
    Given the admin is logged in
    And the admin submits the update without changing any details for product ID "12345"
    When processed
    Then the system prompts "No changes made"
    And the HTTP response code is 204