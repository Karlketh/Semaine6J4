class GossipsController < ApplicationController

  before_action :authenticate_user, only: [:new, :create, :edit, :update, :destroy]
  before_action :set_gossip,        only: [:show, :edit, :update, :destroy]
  before_action :authorize_owner,   only: [:edit, :update, :destroy]

  def index
    @gossips = Gossip.all
  end

  def show
  end

  def new
    @gossip = Gossip.new
  end

  def create
    @gossip = Gossip.new(gossip_params)
    @gossip.user = current_user

    if @gossip.save
      flash[:success] = "Le gossip a été créé avec succès !"
      redirect_to gossip_path(@gossip)
    else
      flash.now[:danger] = "Erreur lors de la création du gossip."
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @gossip.update(gossip_params)
      flash[:success] = "Le gossip a été modifié avec succès !"
      redirect_to gossip_path(@gossip)
    else
      flash.now[:danger] = "Erreur lors de la modification du gossip."
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @gossip.destroy
    flash[:success] = "Le gossip a été supprimé avec succès !"
    redirect_to root_path
  end

  private

  def set_gossip
    @gossip = Gossip.find(params[:id])
  end

  def gossip_params
    params.require(:gossip).permit(:title, :content)
  end

  def authorize_owner
    unless @gossip.user == current_user
      flash[:danger] = "Vous n'êtes pas autorisé à effectuer cette action."
      redirect_to root_path
    end
  end

end
