Feature: Provide a ride

  Scenario: Publishing a ride
    Given I am logged in
    When I create a new ride
    Then the ride is visible for all the other users and can be accepted by other users