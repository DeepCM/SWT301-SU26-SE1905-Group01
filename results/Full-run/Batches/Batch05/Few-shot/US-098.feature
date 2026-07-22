Feature: Update Cart Quantities

  Scenario: User successfully updates the quantity of products in the cart
    Given the customer is logged in
    And the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer updates the quantity of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their cart to 3
    Then the customer’s cart should contain 3 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    And the system should display the message "Cart updated successfully."

  Scenario: User receives an error message when attempting to set a negative quantity
    Given the customer is logged in
    And the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer updates the quantity of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their cart to -1
    Then the customer’s cart should contain 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    And the system should display the message "Quantity cannot be negative."

  Scenario: User sets the quantity to the maximum allowable limit of the product
    Given the customer is logged in
    And the customer's cart contains 1 unit of "MOTOROLA G32 Mobile"
    And the "MOTOROLA G32 Mobile" has a stock quantity of 1
    When the customer updates the quantity of "MOTOROLA G32 Mobile" in their cart to 1
    Then the customer’s cart should contain 1 unit(s) of "MOTOROLA G32 Mobile"
    And the system should display the message "Cart updated successfully."