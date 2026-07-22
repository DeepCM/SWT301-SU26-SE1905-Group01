# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Columns: email, name
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the userProfile.jsp:
#      - The user must be logged in to access this page.
#      - If the user submits an empty name or email, an error message should be displayed.
#      - If the user tries to update with an already registered email, an error message should be displayed.
# 
# Derived scenarios:
# - Happy Path: User successfully updates their profile information.
# - Negative Path: User submits with empty fields and receives an error message.
# - Boundary Case: User attempts to update to an already existing email and receives an error message.

Feature: User Profile Update

  Scenario: Successful profile update
    Given the customer is logged in
    And I am on my profile page
    When the customer edits their information with name "John Doe" and email "john.doe@example.com" and submits
    Then I should see a success message confirming my updates

  Scenario: Attempt to submit with empty fields
    Given the customer is logged in
    And I am on my profile page
    When the customer edits their information with name "" and email "" and submits
    Then I should see an error message indicating that 'Fields cannot be empty.'

  Scenario: Attempt to update with an already registered email
    Given the customer is logged in
    And I am on my profile page
    When the customer edits their information with name "Jane Doe" and email "admin@gmail.com" and submits
    Then I should see an error message stating 'Email already in use.'