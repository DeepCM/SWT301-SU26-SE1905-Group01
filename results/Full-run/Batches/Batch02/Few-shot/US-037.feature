Feature: Product Management

  Scenario: Admin adds a new product successfully
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423099999"
    And the admin sets the "pname" of "product" with ID "P20230423099999" to "New Product"
    And the admin sets the "ptype" of "product" with ID "P20230423099999" to "mobile"
    And the admin sets the "pinfo" of "product" with ID "P20230423099999" to "This is a new product."
    And the admin sets the "pprice" of "product" with ID "P20230423099999" to 100.00
    And the admin sets the "pquantity" of "product" with ID "P20230423099999" to 10
    Then the "product" with ID "P20230423099999" should exist
    Then the system should display the message "Product added successfully."

  Scenario: Admin tries to add a product with an existing ID
    Given the admin is logged in
    And a "product" with ID "P20230423082243" exists
    When the admin creates a "product" with ID "P20230423082243"
    Then the system should display the message "Error: Product ID already taken."

  Scenario: Admin leaves required fields empty
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423099998"
    And the admin sets the "pname" of "product" with ID "P20230423099998" to ""
    And the admin sets the "pprice" of "product" with ID "P20230423099998" to null
    Then the system should display the message "Error: Required fields cannot be empty."