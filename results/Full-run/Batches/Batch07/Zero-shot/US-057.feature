Feature: Order History

  Scenario: View order history with previous orders
    Given the customer is logged in
    Given the customer has previous orders
    When the customer navigates to orderDetails.jsp
    Then the customer should be redirected to the "orderDetails.jsp" page
    Then the customer should see a list of my past orders.

  Scenario: View order history with no previous orders
    Given the customer is logged in
    Given the customer has no previous orders
    When the customer checks their order history
    Then the customer should be informed that they have not placed any orders.

  Scenario: Access order history during network disruption
    Given the customer is logged in
    Given there is a network disruption
    When the customer tries to access their order history
    Then the system should display the message "Unable to fetch data."