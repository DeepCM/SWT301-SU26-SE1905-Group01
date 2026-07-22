Feature: Update Product Information in Inventory

  Scenario: Happy Path
    Given the admin is logged in with an existing product ID
    And the admin enters valid updated details for a product
    When the admin submits the update
    Then the product information is updated in the database
    And the HTTP response code is 200

  Scenario: Negative Path
    Given the admin is logged in with a non-existing product ID
    When the admin tries to update the product information
    Then an error message is displayed
    And the HTTP response code is 404

  Scenario: Boundary Case
    Given the admin is logged in with an existing product ID
    And the admin submits the update without changing any details
    When processed
    Then the system prompts no changes made
    And the HTTP response code is 204