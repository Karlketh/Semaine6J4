class CommentsController < ApplicationController

  def create

    @gossip = Gossip.find(params[:gossip_id])

    anonymous_user = User.find_by(first_name: "Mira")

    @comment = Comment.new(comment_params)
    @comment.gossip = @gossip
    @comment.user = anonymous_user

    if @comment.save
      flash[:success] = "Commentaire ajouté !"
    else
      flash[:danger] = "Impossible d'ajouter le commentaire."
    end

    redirect_to gossip_path(@gossip)

  end

  def edit

    @gossip = Gossip.find(params[:gossip_id])

    @comment = Comment.find(params[:id])

  end

  def update

    @gossip = Gossip.find(params[:gossip_id])

    @comment = Comment.find(params[:id])

    if @comment.update(comment_params)

      flash[:success] = "Commentaire modifié !"

      redirect_to gossip_path(@gossip)

    else

      render :edit, status: :unprocessable_entity

    end

  end

  def destroy

    @gossip = Gossip.find(params[:gossip_id])

    @comment = Comment.find(params[:id])

    @comment.destroy

    flash[:success] = "Commentaire supprimé !"

    redirect_to gossip_path(@gossip)

  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end

end