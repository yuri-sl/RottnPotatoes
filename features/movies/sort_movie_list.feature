Feature: Sort movie list
  As a movie fan
  I want to sort the movie list by title or release date
  So that I can find movies more easily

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

  Scenario: sort movies alphabetically
    When I click "Título"
    Then I should notice "2001 A Space Odyssey" before "Aladdin"
    And I should notice "Aladdin" before "Amelie"
    And I should notice "Amelie" before "Chicken Run"

  Scenario: sort movies in increasing order of release date
    When I click "Lançamento"
    Then I should notice "2001 A Space Odyssey" before "Raiders of the Lost Ark"
    And I should notice "Raiders of the Lost Ark" before "The Terminator"
    And I should notice "The Terminator" before "When Harry Met Sally"
