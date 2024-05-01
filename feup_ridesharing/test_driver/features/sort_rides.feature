Feature: Sorting offered rides

  Acceptance tests:

  Background:
    Given that there are rides being offered

  Scenario: Sorting by 'going to Feup'
    When he clicks to sort by ‘going to FEUP’
    Then only the rides that are going to FEUP show up on the screen.

  Scenario: Sorting by 'coming from Feup'
    When he clicks to sort by ‘coming from FEUP’
    Then only the rides that start in FEUP show up on the screen.