Feature: Update Product Quantity in Cart

  Scenario: Update quantity to a valid number
    Given the customer is logged in
    Given the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer updates the quantity of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their cart to 3
    Then the customer’s cart should contain 3 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    Then the system should display the message "Cart updated successfully."

  Scenario: Remove item from cart when quantity is set to zero
    Given the customer is logged in
    Given the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer updates the quantity of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their cart to 0
    Then the customer’s cart should be empty
    Then the system should display the message "Item removed from cart."

  Scenario: Display error message when quantity exceeds available stock
    Given the customer is logged in
    Given the customer's cart contains 1 unit of "MOTOROLA G32 Mobile"
    When the customer updates the quantity of "MOTOROLA G32 Mobile" in their cart to 2
    Then the system should display the message "Insufficient stock available."