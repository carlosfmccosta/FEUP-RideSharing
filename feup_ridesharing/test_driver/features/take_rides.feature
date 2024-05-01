Feature: Take on a ride

  Scenario: Accepting a ride
    Given that I am logged in
    And I have not started any new ride as a driver
    And have not accepted any other ride
    When I accept one specific ride
    Then the driver will be notified, and the ride current occupation will be updated