Feature: Shopping Cart

  Scenario: View shopping cart with items
    Given the customer is logged in
    Given the customer's "cart" contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer accesses the cart page
    Then the customer should be redirected to the "cartDetails.jsp" page
    Then the system should display the message "APPLE iPhone 13 Pro (Graphite, 512 GB)"

  Scenario: View empty shopping cart
    Given the customer is logged in
    Given the customer's "cart" is empty
    When the customer accesses the cart page
    Then the customer should be redirected to the "cartDetails.jsp" page
    Then the system should display the message "Your cart is empty."

  Scenario: Access cart while logged out
    Given the customer is not logged in
    When the customer accesses the cart page
    Then the customer should be redirected to the "login.jsp" page