Feature: Email Notifications for Order Status Updates

  Scenario: User receives email update on order status change
    Given the customer is logged in
    And the customer is opted-in to receive emails
    And the customer's email address is valid
    When the order status changes
    Then the customer should receive an email update

  Scenario: User does not receive email after unsubscribing
    Given the customer is logged in
    And the customer has unsubscribed from email notifications
    When the order status changes
    Then no email is sent

  Scenario: Email service is down during order status update
    Given the customer is logged in
    And the customer is opted-in to receive emails
    And the customer's email address is valid
    When the email service is down
    And the order status changes
    Then the customer should not receive the notification
    And an error should be logged