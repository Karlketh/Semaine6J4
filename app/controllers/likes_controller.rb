class LikesController < ApplicationController

  before_action :authenticate_user

  def create
    @gossip = Gossip.find(params[:gossip_id])
    @gossip.likes.create(user: current_user) unless @gossip.liked_by?(current_user)
    redirect_back(fallback_location: root_path)
  end

  def destroy
    @gossip = Gossip.find(params[:gossip_id])
    like = @gossip.likes.find_by(user: current_user)
    like&.destroy
    redirect_back(fallback_location: root_path)
  end

end
