# Thought Process
# The impacted database tables for this user story are:
# 1) user (to check if the guest is logged in)
# 2) usercart (to check if the guest can add items to the cart)
# 
# The relevant columns in the user table are:
# - email
# 
# The relevant columns in the usercart table are:
# - username
# - prodid
# 
# The conditional business logic identified in the UI Architecture Map includes:
# - For adding to the cart, if (userName == null || password == null || usertype == null || !usertype.equalsIgnoreCase("customer")), the user is redirected to login.jsp.
# - For viewing user-specific features, the system should check if the user is logged in and redirect to login.jsp if not.
# 
# Based on this analysis, the following scenarios will be derived:
# 1) Happy Path: A guest user browses products and sees available items.
# 2) Negative Path: A guest user attempts to add an item to the cart and is prompted to log in.
# 3) Boundary Case: A guest user tries to access account-related features and receives a message indicating that login is required.

Feature: Guest User Browsing Products

  Scenario: Guest user browses products
    Given the guest is not logged in
    When the guest browses products
    Then the guest should see the available items without restriction

  Scenario: Guest user tries to add an item to the cart
    Given the guest is not logged in
    When the guest adds 1 unit of "APPLE iPhone 13 Pro (Graphite, 512 GB)" to their cart
    Then the guest should be redirected to the "login" page
    And the system should display the message "Please log in or register to add items to your cart."

  Scenario: Guest user tries to view account-related features
    Given the guest is not logged in
    When the guest navigates to the user profile page
    Then the guest should be redirected to the "login" page
    And the system should display the message "Login is required to access this feature."