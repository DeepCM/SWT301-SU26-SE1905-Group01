Feature: Product Management

  Scenario: Admin adds a new product successfully
    Given the admin is logged in
    Given I am on the add product page
    When the admin creates a "product" with ID "P20230423082243"
    Then the "product" with ID "P20230423082243" should exist
    Then the system should display the message "Product added successfully."

  Scenario: Admin tries to add a product with an existing product ID
    Given the admin is logged in
    Given I am on the add product page
    Given a "product" with ID "P20230423082243" exists
    When the admin creates a "product" with ID "P20230423082243"
    Then the system should display the message "Error: Duplicate product ID."

  Scenario: Admin submits a form with missing required fields
    Given the admin is logged in
    Given I am on the add product page
    When the admin submits the form with missing required fields
    Then the system should display the message "Please fill in all required fields."