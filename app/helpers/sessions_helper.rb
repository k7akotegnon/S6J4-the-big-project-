module SessionsHelper
  # Trouve l'utilisateur connecté via l'ID stocké dans la session
  def current_user
    User.find_by(id: session[:user_id])
  end

  # Connecte l'utilisateur en mettant son ID dans le navigateur
  def log_in(user)
    session[:user_id] = user.id
  end

  # Vérifie si quelqu'un est connecté (renvoie true ou false)
  def logged_in?
    !current_user.nil?
  end
end
