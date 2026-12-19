require "json"

module LetIt
  module Resources
    class Micropost
      def initialize(client)
        @client = client
      end

      def create(body:, title: nil, post_type: Schemas::PostType::TEXT, allow_comments: true, is_draft: false, file: nil)
        fields = {
          "body" => body,
          "post_type" => post_type,
          "allow_comments" => allow_comments.to_s,
          "is_draft" => is_draft.to_s
        }
        fields["title"] = title unless title.nil?

        files = {}
        files["file"] = file unless file.nil?

        payload = @client.post_multipart("/api/v1/client/micropost", fields, files)
        data = JSON.parse(payload)
        Schemas::CreatedWithPublicIdAndLink.new(public_id: data["public_id"], link: data["link"])
      end

      def delete(public_id)
        body = { public_id: public_id }
        @client.delete_json("/api/v1/client/micropost", body)
        nil
      end
    end
  end
end
