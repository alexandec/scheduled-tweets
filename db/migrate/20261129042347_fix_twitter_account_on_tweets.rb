class FixTwitterAccountOnTweets < ActiveRecord::Migration[8.1]
  def change
    remove_foreign_key :tweets, column: :twitter_acount_id, to_table: :twitter_acounts
    rename_column :tweets, :twitter_acount_id, :twitter_account_id
    add_foreign_key :tweets, :twitter_accounts
  end
end
