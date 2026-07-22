# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - UpdateProductSrv.java
#      - Routes to: login.jsp
#        - Branch Condition: if (userType == null || !userType.equals("admin"))
#      - Routes to: login.jsp
#        - Branch Condition: if (userType == null || !userType.equals("admin"))

Feature: Product Management - Update Product

  Scenario: Admin updates existing product details successfully
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "product" with ID "P20230423082243" to have price of 130000.00
    Then the "product" with ID "P20230423082243" should have "pprice" of 130000.00

  Scenario: Admin attempts to update a non-existent product
    Given the admin is logged in
    Given a "product" with ID "P999999999" does not exist
    When the admin updates the "product" with ID "P999999999" to have price of 130000.00
    Then the system should display the message "Product cannot be found."

  Scenario: Admin attempts to update product price to a negative value
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "product" with ID "P20230423082243" to have price of -500.00
    Then the system should display the message "Prices must be non-negative."