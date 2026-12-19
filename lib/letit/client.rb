require "json"
require "net/http"
require "securerandom"
require "uri"

module LetIt
  class Client
    attr_reader :base_url, :api_key, :job, :micropost

    def initialize(base_url:, api_key:)
      @base_url = base_url.end_with?("/") ? base_url[0..-2] : base_url
      @api_key = api_key
      @job = Resources::Job.new(self)
      @micropost = Resources::Micropost.new(self)
    end

    def post_multipart(path, fields, files)
      boundary = "----letit-#{SecureRandom.hex(12)}"
      body = build_multipart_body(boundary, fields, files)

      send_request(
        method: :post,
        path: path,
        headers: {
          "Content-Type" => "multipart/form-data; boundary=#{boundary}"
        },
        body: body
      )
    end

    def delete_json(path, payload)
      send_request(
        method: :delete,
        path: path,
        headers: { "Content-Type" => "application/json" },
        body: JSON.generate(payload)
      )
    end

    def send_request(method:, path:, headers:, body: nil)
      uri = URI.parse("#{@base_url}#{path}")
      request_class = request_class_for(method)
      request = request_class.new(uri)

      request["USER-API-TOKEN"] = @api_key
      request["User-Agent"] = "LetIt-Ruby-SDK/1.0"
      headers.each { |key, value| request[key] = value }
      request.body = body unless body.nil?

      response = Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == "https") do |http|
        http.request(request)
      end

      if response.code.to_i >= 400
        message = "api error: status #{response.code}"
        begin
          payload = JSON.parse(response.body)
          message = "api error: #{payload["detail"]}" if payload["detail"]
        rescue JSON::ParserError
          # Keep fallback status message.
        end

        raise Error, message
      end

      response.body.to_s
    end

    private

    def build_multipart_body(boundary, fields, files)
      chunks = []

      fields.each do |name, value|
        chunks << "--#{boundary}\r\n"
        chunks << "Content-Disposition: form-data; name=\"#{name}\"\r\n\r\n"
        chunks << "#{value}\r\n"
      end

      files.each do |name, file|
        mime_type = file.mime_type || "application/octet-stream"
        chunks << "--#{boundary}\r\n"
        chunks << "Content-Disposition: form-data; name=\"#{name}\"; filename=\"#{file.filename}\"\r\n"
        chunks << "Content-Type: #{mime_type}\r\n\r\n"
        chunks << file.bytes
        chunks << "\r\n"
      end

      chunks << "--#{boundary}--\r\n"

      chunks.map(&:b).join
    end

    def request_class_for(method)
      case method
      when :post then Net::HTTP::Post
      when :delete then Net::HTTP::Delete
      else
        raise ArgumentError, "unsupported method: #{method}"
      end
    end
  end
end
