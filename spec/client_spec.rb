require "spec_helper"

RSpec.describe LetIt::Client do
  it "sends the token and raises the message of the API" do
    with_mock(401, %({"detail":"USER-API-TOKEN is not valid"})) do |client, server|
      expect { client.job.delete("x") }.to raise_error(LetIt::Error, "api error: USER-API-TOKEN is not valid")
      expect(server.headers["user-api-token"]).to eq("test-token")
    end
  end
end
