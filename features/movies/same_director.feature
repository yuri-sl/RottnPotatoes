Feature: Find movies with same director
  As a movie fan
  I want to find all movies by the same director
  So that I can watch more films I might enjoy

  Background:
    Given the following movies exist:
      | title             | rating | director          | release_date |
      | Inception         | PG-13  | Christopher Nolan | 2010-07-16   |
      | Interstellar      | PG-13  | Christopher Nolan | 2014-11-07   |
      | The Dark Knight   | PG-13  | Christopher Nolan | 2008-07-18   |
      | Jaws              | PG     | Steven Spielberg  | 1975-06-20   |
      | No Director Movie | G      |                   | 2000-01-01   |
    And I am on the index page

  Scenario: I can add director info to an existing movie
    When I click "No Director Movie"
    And I click "Editar"
    And I fill in "Diretor" with "Some Director"
    And I press "Salvar alterações"
    Then I should see "Some Director"

  Scenario: I can find movies with the same director
    When I click "Inception"
    And I click "Find Movies With Same Director"
    Then I should see "Interstellar"
    And I should see "The Dark Knight"
    And I should not see "Jaws"

  Scenario: Sad path - movie has no director info
    When I click "No Director Movie"
    And I click "Find Movies With Same Director"
    Then I should see "does not have director info"
