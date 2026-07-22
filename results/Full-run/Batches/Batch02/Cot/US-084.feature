# Thought Process
# The impacted database tables for this user story are:
# 1) Table: product
#    - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# 1) For adding a product:
#    - Routes to: login.jsp if (userType == null || !userType.equals("admin"))
#    - Routes to: login.jsp if (userName == null || password == null)
# 
# The scenarios derived from this analysis are:
# 1) Happy Path: Admin with valid product details adds a product successfully.
# 2) Negative Path: Admin tries to add a product with an existing PID, resulting in an error message.
# 3) Boundary Case: Admin submits a product with negative pricing, resulting in an appropriate error message.

Feature: Product Management - Adding New Products

  Scenario: Admin adds a product successfully
    Given an admin is logged in
    And an admin with valid product details exists
    When the admin adds a product with ID "P20230423099999", name "New Product", type "gadget", info "A new gadget", price 100.00, and quantity 10
    Then the product with ID "P20230423099999" should exist
    And the admin should be redirected to the "adminViewProduct" page

  Scenario: Admin tries to add a product with an existing PID
    Given an admin is logged in
    And a product with ID "P20230423099999" exists
    When the admin adds a product with ID "P20230423099999", name "Duplicate Product", type "gadget", info "A duplicate gadget", price 100.00, and quantity 10
    Then the system should display the message "Error: Product ID already exists."

  Scenario: Admin submits a product with negative pricing
    Given an admin is logged in
    When the admin adds a product with ID "P20230423100000", name "Invalid Product", type "gadget", info "An invalid gadget", price -50.00, and quantity 10
    Then the system should display the message "Error: Price cannot be negative."