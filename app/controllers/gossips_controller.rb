class GossipsController < ApplicationController

  def index
    @gossips = Gossip.all
  end

  def show
    @gossip = Gossip.find(params[:id])
  end

  def new
    @gossip = Gossip.new
  end

  def create

    anonymous_user = User.find_by(first_name: "Mira")

    @gossip = Gossip.new(gossip_params)
    @gossip.user = anonymous_user

    if @gossip.save

      flash[:success] = "Le gossip a été créé avec succès !"

      redirect_to gossip_path(@gossip)

    else

      flash.now[:danger] = "Erreur lors de la création du gossip"

      render :new, status: :unprocessable_entity

    end

  end

  def edit
    @gossip = Gossip.find(params[:id])
  end

  def update

    @gossip = Gossip.find(params[:id])

    if @gossip.update(gossip_params)

      flash[:success] = "Le gossip a été modifié avec succès !"

      redirect_to gossip_path(@gossip)

    else

      flash.now[:danger] = "Erreur lors de la modification du gossip"

      render :edit, status: :unprocessable_entity

    end

  end

  def destroy

  @gossip = Gossip.find(params[:id])

  @gossip.destroy

  flash[:success] = "Le gossip a été supprimé avec succès !"

  redirect_to root_path

end

  private

  def gossip_params
    params.require(:gossip).permit(:title, :content)
  end

end