# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Column: pid (product ID)
#    - Table: user
#      - Column: email (to check if admin is logged in)
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the RemoveProductSrv.java servlet:
#      - Branch Condition: if (userType == null || !userType.equals("admin")) -> Routes to: login.jsp
#      - Branch Condition: else if (userName == null || password == null) -> Routes to: login.jsp
#      - Successful removal leads to a confirmation message and the product should no longer exist in the database.

Feature: Product Removal by Admin
  As an Admin
  I want to remove products from the inventory
  So that I can manage stock effectively

  Scenario: Successfully remove a valid product
    Given the admin is logged in
    And a "product" with ID "P20230423084143" exists
    When the admin removes the "product" with ID "P20230423084143"
    Then the "product" with ID "P20230423084143" should not exist

  Scenario: Attempt to remove a non-existent product
    Given the admin is logged in
    And a "product" with ID "P999999" does not exist
    When the admin tries to remove the "product" with ID "P999999"
    Then the system should display the message "Error: Product does not exist."

  Scenario: Attempt to remove a product without being logged in
    Given the admin is not logged in
    When the admin attempts to remove the "product" with ID "P20230423084143"
    Then the admin should be redirected to the "login.jsp" page