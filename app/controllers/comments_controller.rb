class CommentsController < ApplicationController

  before_action :authenticate_user
  before_action :set_gossip_and_comment, only: [:edit, :update, :destroy]

  def create
    @gossip  = Gossip.find(params[:gossip_id])
    @comment = Comment.new(comment_params)
    @comment.gossip = @gossip
    @comment.user   = current_user

    if @comment.save
      flash[:success] = "Commentaire ajouté !"
    else
      flash[:danger] = "Impossible d'ajouter le commentaire."
    end

    redirect_to gossip_path(@gossip)
  end

  def edit
    unless @comment.user == current_user
      flash[:danger] = "Vous n'êtes pas autorisé à modifier ce commentaire."
      redirect_to gossip_path(@gossip)
    end
  end

  def update
    if @comment.update(comment_params)
      flash[:success] = "Commentaire modifié !"
      redirect_to gossip_path(@gossip)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @comment.destroy
    flash[:success] = "Commentaire supprimé !"
    redirect_to gossip_path(@gossip)
  end

  private

  def set_gossip_and_comment
    @gossip  = Gossip.find(params[:gossip_id])
    @comment = Comment.find(params[:id])
  end

  def comment_params
    params.require(:comment).permit(:content)
  end

end
