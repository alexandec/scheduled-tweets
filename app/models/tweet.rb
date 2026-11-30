class Tweet < ApplicationRecord
  belongs_to :user
  belongs_to :twitter_account

  validates :body, length: { minimum: 1, maximum: 280 }
  validates :publish_at, presence: true

  after_initialize do
    self.publish_at ||= 24.hours.from_now
  end

  after_save_commit do
    if publish_at_previously_changed?
      TweetJob.set(wait_until: publish_at).perform_later(self)
    end
  end

  def published?
    tweet_id?
  end

  def publish_to_twitter!
    # Twitter API access isn't free, so in development we fake the post.
    if Rails.env.development?
      Rails.logger.info "[FAKE TWEET] @#{twitter_account.username}: #{body}"
      update(tweet_id: SecureRandom.random_number(10**18).to_s)
    else
      tweet = twitter_account.client.update(body)
      update(tweet_id: tweet.id)
    end
  end
end
