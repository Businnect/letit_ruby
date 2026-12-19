require "spec_helper"

RSpec.describe LetIt::Resources::Micropost do
  let(:created) { %({"public_id":"p1","link":"/post/p1"}) }

  it "sends a form" do
    with_mock(201, created) do |client, server|
      post = client.micropost.create(title: "Hello", body: "First post")
      expect([post.public_id, post.link]).to eq(["p1", "/post/p1"])
      expect(server.line).to eq("POST /api/v1/client/micropost HTTP/1.1")
      expect(server.body.b).to include(field("title", "Hello"), field("post_type", "TEXT"), field("allow_comments", "true"), field("is_draft", "false"))
    end
  end

  it "sends text in any language together with a file" do
    with_mock(201, created) do |client, server|
      client.micropost.create(title: "\u4F60\u597D", body: "Nice", post_type: LetIt::Schemas::PostType::MEDIA, file: LOGO)
      expect(server.body.b).to include(field("title", "\u4F60\u597D"), "name=\"file\"; filename=\"a.png\"\r\nContent-Type: image/png\r\n\r\n\xFFabc\r\n".b)
    end
  end

  it "names the post in the body on delete" do
    with_mock(204, "") do |client, server|
      expect(client.micropost.delete("p1")).to be_nil
      expect([server.line, server.body]).to eq(["DELETE /api/v1/client/micropost HTTP/1.1", %({"public_id":"p1"})])
    end
  end
end
