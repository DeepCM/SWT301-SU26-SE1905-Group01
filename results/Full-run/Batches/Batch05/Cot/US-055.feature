# Thought Process
# The impacted database tables from the schema are:
# 1) Table: usercart
#    - Columns: username, prodid, quantity
# 2) Table: product
#    - Columns: pid, pquantity
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# 1) For adding to cart (AddtoCart.java):
#    - Branch Condition: if (userName == null || password == null || usertype == null || !usertype.equalsIgnoreCase("customer"))
# 
# The scenarios derived from this analysis are:
# 1) Happy Path: 
#    - Given the customer is logged in
#    - Given the product with ID "P20230423082243" exists and has "pquantity" of 5
#    - When the customer adds 2 units of "P20230423082243" to their cart
#    - Then the customer’s cart should contain 2 units of "P20230423082243"
# 
# 2) Negative Path:
#    - Given the customer is logged in
#    - Given the product with ID "P20230423084144" exists and has "pquantity" of 0
#    - When the customer tries to add 1 unit of "P20230423084144" to their cart
#    - Then the system should display the message "Not enough stock"
# 
# 3) Boundary Case:
#    - Given the customer is logged in
#    - Given the product with ID "P20230423084144" exists and has "pquantity" of 1
#    - When the customer tries to add 2 units of "P20230423084144" to their cart
#    - Then the system should display the message "Stock limitation: only 1 unit available"

Feature: Cart Management

  Scenario: Add product to cart successfully
    Given the customer is logged in
    Given the product with ID "P20230423082243" exists and has "pquantity" of 5
    When the customer adds 2 units of "P20230423082243" to their cart
    Then the customer’s cart should contain 2 units of "P20230423082243"

  Scenario: Attempt to add product with insufficient stock
    Given the customer is logged in
    Given the product with ID "P20230423084144" exists and has "pquantity" of 0
    When the customer tries to add 1 unit of "P20230423084144" to their cart
    Then the system should display the message "Not enough stock"

  Scenario: Attempt to add more items than available
    Given the customer is logged in
    Given the product with ID "P20230423084144" exists and has "pquantity" of 1
    When the customer tries to add 2 units of "P20230423084144" to their cart
    Then the system should display the message "Stock limitation: only 1 unit available"