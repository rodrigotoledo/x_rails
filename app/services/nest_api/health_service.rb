module NestApi
  class HealthService
    def initialize(client: Client.new)
      @client = client
    end

    def status
      @client.get("/")
    end
  end
end
