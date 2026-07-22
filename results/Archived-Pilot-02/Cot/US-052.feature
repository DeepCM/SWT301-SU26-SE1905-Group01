Feature: User Authentication

  Scenario: Happy Path - Log in with valid credentials
    Given the customer is logged in
    When the customer logs in with username "validUser" and password "validPassword"
    Then the customer should be redirected to the "profile" page

  Scenario: Negative Path - Log in with incorrect password
    Given the customer is not logged in
    When the customer logs in with username "validUser" and password "invalidPassword"
    Then the system should display the message "login error"

  Scenario: Boundary Case - Log in with empty login fields
    Given the customer is not logged in
    When the customer logs in with username "" and password ""
    Then the system should display the message "fill in required fields"