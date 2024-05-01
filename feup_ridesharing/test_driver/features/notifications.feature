Feature: Receive a notification

  Scenario: Someone subscribes to my ride
    Given that I am logged in
    And I have created a ride
    When someone subscribes to my ride
    Then the I will be notified.

  Scenario: Someone unsubscribes to my ride
    Given that I have created a ride
    And at least one user has subscribed to my ride
    When a passenger cancels the subscription
    Then the I will be notified.
