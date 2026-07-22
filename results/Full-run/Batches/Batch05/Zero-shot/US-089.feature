Feature: Update product quantity in cart

  Scenario: Happy path for updating quantity
    Given a customer is logged in
    Given the customer's "cart" contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer updates the quantity of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their "cart" to 3
    Then the customer's "cart" should contain 3 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"

  Scenario: Negative path for setting quantity to zero
    Given a customer is logged in
    Given the customer's "cart" contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer updates the quantity of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their "cart" to 0
    Then the customer's "cart" should be empty

  Scenario: Boundary case for exceeding available stock
    Given a customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "MOTOROLA G32 Mobile"
    When the customer updates the quantity of "MOTOROLA G32 Mobile" in their "cart" to 2
    Then the system should display the message "Insufficient stock available"