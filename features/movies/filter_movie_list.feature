Feature: Filter movie list by rating
  As a movie fan
  I want to filter the movie list by rating
  So that I can see only the movies I'm interested in

  Background:
    Given the following movies exist:
      | title                   | rating | release_date |
      | Aladdin                 | G      | 1992-11-11   |
      | The Terminator          | R      | 1984-10-26   |
      | When Harry Met Sally    | R      | 1989-07-21   |
      | The Help                | PG-13  | 2011-08-10   |
      | Chocolat                | PG-13  | 2000-12-15   |
      | Amelie                  | R      | 2001-04-25   |
      | 2001 A Space Odyssey    | G      | 1968-04-02   |
      | The Incredibles         | PG     | 2004-11-05   |
      | Raiders of the Lost Ark | PG     | 1981-06-12   |
      | Chicken Run             | G      | 2000-06-30   |
    And I am on the index page

  Scenario: restrict to movies with 'PG' or 'R' ratings
    When I check the following ratings: PG, R
    And I uncheck the following ratings: G, PG-13
    And I press "Refresh"
    Then I should see "The Terminator"
    And I should see "Amelie"
    And I should see "The Incredibles"
    And I should not see "Aladdin"
    And I should not see "The Help"

  Scenario: all ratings selected
    When I check the following ratings: G, PG, PG-13, R
    And I press "Refresh"
    Then I should see all of the movies
