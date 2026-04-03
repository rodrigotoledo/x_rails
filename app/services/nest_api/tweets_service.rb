module NestApi
  class TweetsService
    def initialize(token: nil, client: nil)
      @client = client || Client.new(token: token)
    end

    def latest
      @client.get("/tweets/latest")
    end

    def by_username(username)
      @client.get("/tweets/username/#{username}")
    end

    def create(content:)
      @client.post("/tweets", body: { content: content })
    end

    def comment(tweet_id:, content:)
      @client.post("/tweets/#{tweet_id}/comment", body: { content: content })
    end

    def like(tweet_id:)
      @client.post("/tweets/#{tweet_id}/like")
    end

    def dislike(tweet_id:)
      @client.post("/tweets/#{tweet_id}/dislike")
    end

    def retweet(tweet_id:)
      @client.post("/tweets/#{tweet_id}/retweet")
    end

    def unretweet(tweet_id:)
      @client.post("/tweets/#{tweet_id}/unretweet")
    end
  end
end
