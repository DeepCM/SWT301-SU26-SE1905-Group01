# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: usercart
#      - Columns: username, prodid, quantity
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the cartDetails.jsp:
#      - If the user is not logged in (userName == null), redirect to login.jsp.
# 
# Derived scenarios:
# - Happy Path: User accesses the cart page and items are present in the usercart table.
# - Negative Path: User accesses the cart page and the usercart table is empty.
# - Boundary Case: User is logged out and attempts to access the cart page, which should redirect to login.jsp.

Feature: Shopping Cart Functionality

  Scenario: User views shopping cart with items
    Given the customer is logged in
    And the customer's "usercart" contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer accesses the cart page
    Then the customer should see the items displayed
    And the system should display the message "Your cart contains 2 items."

  Scenario: User views empty shopping cart
    Given the customer is logged in
    And the customer's "usercart" is empty
    When the customer accesses the cart page
    Then the customer should see a message indicating the cart is empty
    And the system should display the message "Your cart is empty."

  Scenario: User tries to access shopping cart while logged out
    Given the customer is not logged in
    When the customer accesses the cart page
    Then the customer should be redirected to the "login" page
    And the system should display the message "Please log in to view your cart."