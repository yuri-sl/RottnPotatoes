require 'rails_helper'

RSpec.describe Movie, type: :model do
  describe '.with_same_director' do
    let!(:movie) { Movie.create!(title: 'The Shining', director: 'Stanley Kubrick', rating: 'R', release_date: '1980-05-23') }
    let!(:same_dir_movie) { Movie.create!(title: 'Full Metal Jacket', director: 'Stanley Kubrick', rating: 'R', release_date: '1987-06-26') }
    let!(:diff_dir_movie) { Movie.create!(title: 'Jaws', director: 'Steven Spielberg', rating: 'PG', release_date: '1975-06-20') }

    it 'should find movies by the same director' do
      expect(Movie.with_same_director(movie)).to include(same_dir_movie)
    end

    it 'should not find movies by different directors' do
      expect(Movie.with_same_director(movie)).not_to include(diff_dir_movie)
    end

    it 'should not include the movie itself' do
      expect(Movie.with_same_director(movie)).not_to include(movie)
    end

    it 'returns empty when director is blank' do
      no_dir = Movie.create!(title: 'Unknown', director: nil, rating: 'G', release_date: '2000-01-01')
      expect(Movie.with_same_director(no_dir)).to be_empty
    end
  end
end
