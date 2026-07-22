# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
#    - Table: transactions
#      - Columns: transid, username, time, amount
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - User must be logged in to access order history (if user is not logged in, redirect to login.jsp).
#    - If the user has no previous orders, display a message indicating no orders are available.

Feature: Order History

  Scenario: View order history as a logged-in user
    Given the user is logged in
    When they access order history
    Then past orders are displayed

  Scenario: View order history with no previous orders
    Given the user is logged in
    And the user has no orders
    When they access order history
    Then the system shows a no orders message

  Scenario: Attempt to access order history while logged out
    Given the user is not logged in
    When they request order history
    Then they are prompted to log in