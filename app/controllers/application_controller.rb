class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  include SessionsHelper

  private

  def authenticate_user
    unless logged_in?
      flash[:danger] = "Vous devez être connecté pour accéder à cette page."
      redirect_to new_session_path
    end
  end
end
