# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Column: email
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - If the user is logged in, they should remain active unless they log out or the session expires.
#    - If the session expires due to inactivity, the user should be redirected to the login page.
#    - If the user logs out manually, they should be redirected to the login page.

Feature: User Session Management

  Scenario: User session remains active during activity
    Given the customer is logged in
    When the customer performs actions on the site
    Then the customer should remain on the userHome page

  Scenario: User session expires due to inactivity
    Given the customer is logged in
    When the customer is inactive for a specified duration
    Then the customer should be redirected to the login page
    And the system should display the message "Session expired. Please log in again."

  Scenario: User logs out manually
    Given the customer is logged in
    When the customer logs out
    Then the customer should be redirected to the login page
    And the system should display the message "You have been logged out."