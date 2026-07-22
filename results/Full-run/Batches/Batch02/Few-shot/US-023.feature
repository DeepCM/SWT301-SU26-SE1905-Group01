Feature: Product Management

  Scenario: Admin adds a new product successfully
    Given the admin is logged in
    Given I am on the add product page
    When I fill in valid product details with ID "P20230423099999", name "New Product", type "gadget", info "Latest gadget", price 199.99, and quantity 100
    When the admin submits the product addition form
    Then the system should display the message "Product added successfully."
    Then the "product" with ID "P20230423099999" should exist

  Scenario: Admin tries to add a product with an existing product ID
    Given the admin is logged in
    Given I am on the add product page
    Given a "product" with ID "P20230423082243" exists
    When I fill in valid product details with ID "P20230423082243", name "Duplicate Product", type "gadget", info "Duplicate gadget", price 199.99, and quantity 100
    When the admin submits the product addition form
    Then the system should display the message "Error: Product ID already exists."
    Then the "product" with ID "P20230423082243" should exist

  Scenario: Admin submits the form with missing required fields
    Given the admin is logged in
    Given I am on the add product page
    When I fill in product details with ID "P20230423099998", name "", type "gadget", info "Missing name", price 199.99, and quantity 100
    When the admin submits the product addition form
    Then the system should display the message "Please fill in all required fields."
    Then the "product" with ID "P20230423099998" should not exist