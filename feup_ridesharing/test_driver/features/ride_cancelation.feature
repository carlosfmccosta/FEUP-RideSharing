Feature: Cancel ride offer

  Scenario: I cancel my ride offer
    Given that I am logged in
    And that I have an active ride offer
    And the current time is earlier than the start time
    And that I seleced my ride
    When I cancel that ride
    Then the ride will be removed from the ride list
    And the passengers will be notified.
