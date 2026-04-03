module NestApi
  class AuthService
    def initialize(client: Client.new)
      @client = client
    end

    def login(username:, password:)
      @client.post("/auth/login", body: { username: username, password: password })
    end

    def register(name:, username:, email:, password:, password_confirmation:)
      @client.post(
        "/auth/register",
        body: {
          name: name,
          username: username,
          email: email,
          password: password,
          password_confirmation: password_confirmation
        }
      )
    end

    def profile(token:)
      Client.new(token: token).post("/auth/profile")
    end
  end
end
