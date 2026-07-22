# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Column: email
#      - Column: password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the registration process, the RegisterSrv.java servlet handles the registration logic.
#    - If the email is already registered, the user should be redirected back to the registration page with an error message.
#    - If the password format is invalid, the user should also be redirected back with a relevant error message.
#    - If the registration is successful, the user should be redirected to the login page with a success message.

Feature: User Registration

  Scenario: Successful registration
    Given I am on the registration page
    When I fill in valid details and submit the form
    Then I should see a success message
    And I should be redirected to the "login" page

  Scenario: Registration with an already registered email
    Given I am on the registration page
    When I fill in a registered email and submit
    Then I should see the message "Email already in use"
    And I should be redirected to the "register" page

  Scenario: Registration with empty required fields
    Given I am on the registration page
    When I submit the form with empty required fields
    Then I should see a message prompting me to fill in all fields
    And I should be redirected to the "register" page