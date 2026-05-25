# Part 2b — marcar múltiplos checkboxes de uma vez
When /^I check the following ratings: (.+)$/ do |ratings_str|
  ratings_str.split(', ').each do |rating|
    check rating
  end
end

When /^I uncheck the following ratings: (.+)$/ do |ratings_str|
  ratings_str.split(', ').each do |rating|
    uncheck rating
  end
end

# Part 2c — todos os filmes do banco aparecem na página
Then /^I should see all of the movies$/ do
  rows = page.all('table tbody tr').count
  expect(rows).to eq(Movie.count)
end

# Part 2a — filme NÃO aparece na página
Then /^I should not see "([^"]*)"$/ do |text|
  expect(page).not_to have_content(text)
end
