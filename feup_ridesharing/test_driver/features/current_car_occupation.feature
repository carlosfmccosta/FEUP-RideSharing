Feature: Check current occupation of the vehicle.

  Scenario: Checking the current occupation of a ride
    Given that I am logged in
    When I select a especific ride
    Then I see the amount of passengers already registered to that ride.