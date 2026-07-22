# Thought Process
# The impacted database tables from the schema are:
# 1) Table: product
#    - Columns: pid, pname, pquantity
# 2) Table: usercart
#    - Columns: username, prodid, quantity
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# 1) Admin must be logged in to access the inventory management page.
# 2) If there are no products listed, the admin should see a message indicating that the inventory is empty.
# 3) If the admin tries to reduce stock below zero, an error message should be displayed.
# 
# The scenarios derived from this analysis are:
# 1) Happy Path: Admin views the inventory management page and sees product details.
# 2) Negative Path: Admin finds a product's stock underflowed and sees it highlighted for restocking.
# 3) Boundary Case: Admin attempts to reduce stock below available quantity and sees an error message.

Feature: Inventory Management

  Scenario: Admin views inventory levels
    Given the admin is logged in
    When the admin is on the inventory management page
    Then the admin should see details of each product's stock levels

  Scenario: Admin finds a product's stock underflowed
    Given the admin is logged in
    And the admin is on the inventory management page
    When the admin finds a product's stock underflowed
    Then the product should be highlighted for restocking

  Scenario: Admin attempts to reduce stock below available quantity
    Given the admin is logged in
    And the admin is on the inventory management page
    When the admin tries to reduce stock below what is available
    Then the system should display the message "Error: Cannot reduce stock below zero."