Feature: See the start time of a ride

Scenario: Seeing the start time of a specific ride
    Given that I am logged in
    When I check a specific ride
    Then I can see the start time for that ride