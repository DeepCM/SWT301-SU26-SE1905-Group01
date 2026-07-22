Feature: Update Personal Details

  Scenario: Happy Path
    Given the customer is logged in
    Given the customer is on their profile page
    When the customer edits their information and submits
    Then the system should display the message "Your updates have been successfully saved."
  
  Scenario: Negative Path
    Given the customer is logged in
    Given the customer is on their profile page
    When the customer submits with empty fields
    Then the system should display the message "Fields cannot be empty."
  
  Scenario: Boundary Case
    Given the customer is logged in
    Given the customer is on their profile page
    When the customer attempts to update to an already existing email
    Then the system should display the message "Email already in use."