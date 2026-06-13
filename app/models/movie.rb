class Movie < ApplicationRecord
  def self.find_in_tmdb(query)
    []
  end

  def self.with_same_director(movie)
    return [] if movie.director.blank?
    where(director: movie.director).where.not(id: movie.id)
  end
end