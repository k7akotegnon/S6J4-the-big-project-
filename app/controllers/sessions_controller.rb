class SessionsController < ApplicationController
  def new
    # Affiche le formulaire de connexion
  end

  def create
    # On cherche l'utilisateur par son email
    user = User.find_by(email: params[:email])

    # On vérifie si l'utilisateur existe et si le mot de passe est correct
    if user && user.authenticate(params[:password])
      log_in(user) # Utilise la méthode du helper
      flash[:success] = "Connexion réussie !"
      redirect_to root_path
    else
      flash.now[:danger] = 'Email ou mot de passe invalide'
      render :new
    end
  end

  def destroy
    # Déconnexion : on supprime l'ID de la session
    session.delete(:user_id)
    flash[:info] = "Déconnexion réussie."
    redirect_to root_path
  end
end
