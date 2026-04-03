module NestApi
  class Error < StandardError; end

  class Client
    DEFAULT_TIMEOUT = 5

    def initialize(base_url: ENV.fetch("NEST_API_URL", "http://localhost:3001"), token: nil)
      @token = token
      @connection = Faraday.new(url: base_url) do |faraday|
        faraday.request :json
        faraday.response :json, content_type: /\bjson$/
        faraday.adapter Faraday.default_adapter
      end
    end

    def get(path, params: {})
      request(:get, path, params: params)
    end

    def post(path, body: {})
      request(:post, path, body: body)
    end

    private

    def request(method, path, params: nil, body: nil)
      response = @connection.public_send(method, path) do |request|
        request.options.timeout = ENV.fetch("NEST_API_TIMEOUT", DEFAULT_TIMEOUT).to_i
        request.options.open_timeout = ENV.fetch("NEST_API_TIMEOUT", DEFAULT_TIMEOUT).to_i
        request.headers["Content-Type"] = "application/json"
        request.headers["Authorization"] = "Bearer #{@token}" if @token.present?
        request.params.update(params) if params.present?
        request.body = body if body.present?
      end

      return response.body if response.success?

      message = response.body.is_a?(Hash) ? response.body["message"] || response.body["error"] : response.body
      raise Error, message.presence || "Nest API request failed with status #{response.status}"
    rescue Faraday::Error => e
      raise Error, e.message
    end
  end
end
