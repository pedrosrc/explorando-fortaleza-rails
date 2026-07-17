class ApplicationController < ActionController::Base
  helper_method :current_user, :authenticated?

  allow_browser versions: :modern

  before_action :require_authentication

  private

    def current_user
      @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
    end

    def authenticated?
      current_user.present?
    end

    def require_authentication
      unless authenticated?
        redirect_to new_session_path, alert: "Você precisa fazer login para acessar esta página."
      end
    end

    def start_new_session_for(user)
      session[:user_id] = user.id
    end

    def terminate_session
      session.delete(:user_id)
      @current_user = nil
    end
end
