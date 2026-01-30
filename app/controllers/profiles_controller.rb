class ProfilesController < ApplicationController
  before_action :require_login

  def edit
    @user = current_user
    if @user.contact_links.empty?
      @user.contact_links.build(platform: "whatsapp")
    end
  end

  def update
    @user = current_user

    if @user.update(user_params)
      redirect_to root_path, notice: "Perfil atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(
      :state,
      :municipality,
      contact_links_attributes: [ :id, :platform, :value, :_destroy ]
    )
  end
end
