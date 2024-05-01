Feature: Edit personal information

  Scenario: Editing my own personal information
      Given I am logged in
      And I seleced the user screen
      And I changed my current information
      When I click the save button
      Then my new information is avaliable for all the users that access my page
      And my old information is no longer avaliable.