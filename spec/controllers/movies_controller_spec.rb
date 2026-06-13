require 'rails_helper'

RSpec.describe MoviesController, type: :controller do
  describe 'GET #same_director' do
    let!(:movie) { Movie.create!(title: 'Inception', director: 'Christopher Nolan', rating: 'PG-13', release_date: '2010-07-16') }
    let!(:other) { Movie.create!(title: 'Interstellar', director: 'Christopher Nolan', rating: 'PG-13', release_date: '2014-11-07') }

    context 'when the specified movie has a director' do
      it 'renders the same_director template' do
        get :same_director, params: { id: movie.id }
        expect(response).to render_template(:same_director)
      end

      it 'assigns movies with the same director' do
        get :same_director, params: { id: movie.id }
        expect(assigns(:movies)).to include(other)
      end
    end

    context 'when the specified movie has no director' do
      let!(:no_dir_movie) { Movie.create!(title: 'Unknown Film', director: nil, rating: 'G', release_date: '2000-01-01') }

      it 'redirects to movies index' do
        get :same_director, params: { id: no_dir_movie.id }
        expect(response).to redirect_to(movies_path)
      end

      it 'sets a flash alert message' do
        get :same_director, params: { id: no_dir_movie.id }
        expect(flash[:alert]).to match(/does not have director info/)
      end
    end
  end
end
