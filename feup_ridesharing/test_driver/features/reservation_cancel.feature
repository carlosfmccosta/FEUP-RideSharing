Feature: Cancel ride reservation

  Scenario: Canceling a reservation in a ride
    Given that I am logged in
    And I have registered in a ride
    And I select that ride
    When I cancel my place in the ride
    Then I disapear from the passengers list
    And the driver is notified