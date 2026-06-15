class CharactersController < ApplicationController
  before_action :set_anime

  def index
    @characters = @anime.characters
  end

  def show
    @character = @anime.characters.find(params[:id])
  end

  def new
    @character = @anime.characters.new
  end

  def create
    @character = @anime.characters.new(character_params)

    if @character.save
      redirect_to anime_character_path(@anime, @character)
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_anime
    @anime = Anime.find(params[:anime_id])
  end

  def character_params
    params.require(:character).permit(:name, :reason)
  end
end
