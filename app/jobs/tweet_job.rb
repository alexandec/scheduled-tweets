class TweetJob < ApplicationJob
  queue_as :default

  def perform(tweet)
    # Don't publish the tweet if it has already been published
    return if tweet.published?

    # Don't publish the tweet if its scheduled time is in the future
    return if tweet.publish_at > Time.current

    tweet.publish_to_twitter!
  end
end
