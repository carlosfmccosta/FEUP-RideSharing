Feature: Check users student information

  Background:
    Given that I am logged in

  Scenario: A passenger checks driver information
    Given that I registered as a passenger of a ride
    When I open the profile of the driver
    Then I can see all his public student information

  Scenario: A driver sees his passengers information
    Given that I have offered a ride
    And another user registered as a passenger of my ride
    When I open the profile of that user
    Then I can see all his public student information

  Scenario: A student checks the information of any othe user of the app
    When I open the profile of any user
    Then I can see all his public student infromation

  Scenario: A passenger checks the other passengers' information
    Given that I registered as a passenger of a ride
    And other users have done the same
    When I open the profiles of the other passengers
    Then I can see all their public student information