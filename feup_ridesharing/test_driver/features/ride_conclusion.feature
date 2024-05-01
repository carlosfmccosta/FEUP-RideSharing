Feature: Conclude ride offer

  Scenario: Concluding a ride offer
    Given that I am logged in
    And that I have an active ride offer
    And the current time is later than the start time
    And that I selected my ride offer
    When I conclude that ride offer
    Then the ride will be removed from the ride list.