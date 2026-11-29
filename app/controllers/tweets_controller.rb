class TweetsController < ApplicationController
  before_action :require_user_logged_in
  before_action :set_tweet, only: [ :edit, :update, :destroy, :show ]

  def index
    @tweets = Current.user.tweets
  end

  def new
    @tweet = Tweet.new
  end

  def create
    @tweet = Current.user.tweets.new(tweet_params)
    if @tweet.save
      redirect_to tweets_path, notice: "Tweet scheduled successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @tweet.update(tweet_params)
      redirect_to tweets_path, notice: "Tweet updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @tweet.destroy
    redirect_to tweets_path, notice: "Tweet deleted successfully.", status: :see_other
  end

  def show
  end

  private

  def tweet_params
    params.require(:tweet).permit(:body, :publish_at, :twitter_account_id)
  end

  def set_tweet
    @tweet = Current.user.tweets.find(params[:id])
  end
end
