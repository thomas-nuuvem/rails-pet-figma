class AnimalsController < ApplicationController
  before_action :require_login, except: [ :index, :show ]
  before_action :ensure_profile_complete!, only: [ :new, :create ]
  before_action :set_animal, only: [ :show, :edit, :update, :destroy ]
  before_action :ensure_owner!, only: [ :edit, :update, :destroy ]

  def index
    @filters = {
      state: params[:state].to_s,
      municipality: params[:municipality].to_s,
      animal_type: params[:animal_type].to_s
    }

    @animals = Animal.available.includes(:animal_photos).order(created_at: :desc)
    @animals = @animals.where(state: @filters[:state]) if @filters[:state].present?
    @animals = @animals.where(municipality: @filters[:municipality]) if @filters[:municipality].present?
    @animals = @animals.where(animal_type: @filters[:animal_type]) if @filters[:animal_type].present?
  end

  def show
    @owner = @animal.user

    if @animal.archived?
      redirect_to root_path, alert: "Este anúncio foi removido."
      nil
    end
  end

  def new
    @animal = current_user.animals.build(state: current_user.state, municipality: current_user.municipality)
    @animal.animal_photos.build
  end

  def edit
    @animal.animal_photos.build if @animal.animal_photos.empty?
  end

  def create
    @animal = current_user.animals.build(animal_params)

    if @animal.save
      redirect_to my_animals_path, notice: "Animal cadastrado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @animal.update(animal_params)
      redirect_to my_animals_path, notice: "Animal atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @animal.update(archived: true)
    redirect_to my_animals_path, notice: "Anúncio removido."
  end

  def my
    @animals = current_user.animals.where(archived: false).includes(:animal_photos).order(created_at: :desc)
  end

  private

  def set_animal
    @animal = Animal.includes(:animal_photos, :user).find(params[:id])
  end

  def ensure_owner!
    return if @animal.user_id == current_user&.id

    redirect_to my_animals_path, alert: "Você não tem permissão para editar este animal."
  end

  def ensure_profile_complete!
    return if current_user.state.present? && current_user.municipality.present? && current_user.contact_links.any?

    redirect_to edit_profile_path, alert: "Complete seu perfil antes de cadastrar um animal."
  end

  def animal_params
    params.require(:animal).permit(
      :name,
      :animal_type,
      :age,
      :sex,
      :size,
      :description,
      :state,
      :municipality,
      animal_photos_attributes: [ :id, :url, :_destroy ]
    )
  end
end
