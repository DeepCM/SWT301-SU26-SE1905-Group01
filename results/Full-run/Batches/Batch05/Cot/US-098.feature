# Thought Process
# The impacted database tables for this user story are:
# 1) usercart: columns affected are username, prodid, and quantity.
# 2) product: columns affected are pid and pquantity.
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# 1) In the UpdateToCart servlet, if (userName == null || password == null), the user is redirected to login.jsp.
# 2) The user can only update the quantity if they are logged in and the quantity is a valid number (not negative and not exceeding available stock).
# 
# The scenarios derived from this analysis are:
# 1) Happy Path: User successfully updates the quantity of products in their cart.
# 2) Negative Path: User attempts to update the quantity to a negative number and receives an error message.
# 3) Boundary Case: User sets the quantity to the maximum allowable limit of the product and the update is successful.

Feature: Update Cart Quantities
  As a registered user
  I want to update the quantities of products in my cart
  So that I can adjust my order as needed

  Background:
    Given the customer is logged in
    And the customer has 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their cart

  Scenario: User successfully updates the quantity of products in the cart
    When the customer updates the quantity of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their cart to 3
    Then the customer should be redirected to the "cartDetails" page
    And the customer's cart should contain 3 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"

  Scenario: User receives an error message when attempting to set a negative quantity
    When the customer updates the quantity of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their cart to -1
    Then the system should display the message "Quantity cannot be negative"

  Scenario: User sets the quantity to the maximum allowable limit of the product
    Given the "APPLE iPhone 13 Pro (Graphite, 512 GB)" has a stock quantity of 1000
    When the customer updates the quantity of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their cart to 1000
    Then the customer should be redirected to the "cartDetails" page
    And the customer's cart should contain 1000 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"