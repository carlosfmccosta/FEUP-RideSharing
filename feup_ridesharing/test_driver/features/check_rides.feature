Feature: Check all available rides

  Scenario: Seeing all rides available
    Given I am logged in
    When I open the rides page
    Then I am able to see all rides currently being offered
