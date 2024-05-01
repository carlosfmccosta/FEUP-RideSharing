Feature: See user personal information

  Scenario: A user logs in and sees his own information.
    Given I am logged in
    When I select the user screen
    Then I can see my most recent detailed information