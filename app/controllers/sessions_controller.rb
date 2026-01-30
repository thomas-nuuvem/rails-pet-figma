class SessionsController < ApplicationController
  def new
    redirect_to root_path if current_user
  end

  def create
    user = User.create!(
      name: "Usuário Teste",
      email: "usuario+#{SecureRandom.hex(4)}@example.com",
      profile_image: "https://api.dicebear.com/7.x/avataaars/svg?seed=#{SecureRandom.hex(6)}"
    )

    session[:user_id] = user.id

    if user.state.blank? || user.municipality.blank? || user.contact_links.empty?
      redirect_to edit_profile_path
    else
      redirect_to root_path
    end
  end

  def destroy
    reset_session
    redirect_to root_path
  end
end
