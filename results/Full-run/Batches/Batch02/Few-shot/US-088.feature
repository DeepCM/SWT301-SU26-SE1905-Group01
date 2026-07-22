Feature: Product Management - Validate Product Details

  Scenario: Happy Path - Admin adds valid product details
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423082243"
    And the admin sets the "pname" of "product" with ID "P20230423082243" to "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    And the admin sets the "ptype" of "product" with ID "P20230423082243" to "mobile"
    And the admin sets the "pinfo" of "product" with ID "P20230423082243" to "iPhone 13. boasts an advanced dual-camera system that allows you to click mesmerising pictures with immaculate clarity."
    And the admin sets the "pprice" of "product" with ID "P20230423082243" to 125999.00
    And the admin sets the "pquantity" of "product" with ID "P20230423082243" to 1000
    Then the product with ID "P20230423082243" should exist

  Scenario: Negative Path - Admin leaves required fields blank
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423084144"
    And the admin sets the "pname" of "product" with ID "P20230423084144" to ""
    And the admin sets the "ptype" of "product" with ID "P20230423084144" to "mobile"
    And the admin sets the "pinfo" of "product" with ID "P20230423084144" to "With a mind-blowing 16.51 cm (6.5) FHD+ Ultra-wide display."
    And the admin sets the "pprice" of "product" with ID "P20230423084144" to 11999.00
    And the admin sets the "pquantity" of "product" with ID "P20230423084144" to 1
    Then the system should display the message "Product name is required."

  Scenario: Boundary Case - Admin enters invalid product price
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423084145"
    And the admin sets the "pname" of "product" with ID "P20230423084145" to "MOTOROLA G32 Mobile"
    And the admin sets the "ptype" of "product" with ID "P20230423084145" to "mobile"
    And the admin sets the "pinfo" of "product" with ID "P20230423084145" to "This phone makes it possible to multitask while being entertained."
    And the admin sets the "pprice" of "product" with ID "P20230423084145" to -11999.00
    And the admin sets the "pquantity" of "product" with ID "P20230423084145" to 1
    Then the system should display the message "Product price must be a positive value."