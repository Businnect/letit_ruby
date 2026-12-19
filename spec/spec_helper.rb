require "socket"
require "letit"

# An HTTP server on a free port: records each request and answers with a fixed status and body.
class MockServer
  attr_reader :line, :headers, :body, :base_url

  def initialize(status, answer)
    @server = TCPServer.new("127.0.0.1", 0)
    @base_url = "http://127.0.0.1:#{@server.addr[1]}/"
    @thread = Thread.new do
      loop do
        sock = @server.accept
        line = sock.gets.strip
        headers = {}
        while (row = sock.gets) && row != "\r\n"
          key, value = row.split(": ", 2)
          headers[key.downcase] = value.strip
        end
        length = headers["content-length"].to_i
        @line = line
        @headers = headers
        @body = length.positive? ? sock.read(length) : ""
        size = status == 204 ? "" : "Content-Length: #{answer.bytesize}\r\n"
        sock.write "HTTP/1.1 #{status} X\r\n#{size}Connection: close\r\n\r\n#{answer}"
        sock.close
      end
    end
  end

  def close
    @thread.kill
    @server.close
  end
end

def with_mock(status, answer)
  server = MockServer.new(status, answer)
  yield LetIt::Client.new(base_url: server.base_url, api_key: "test-token"), server
ensure
  server&.close
end

def field(name, value)
  "name=\"#{name}\"\r\n\r\n#{value}\r\n".b
end

LOGO = LetIt::Schemas::FilePayload.new(filename: "a.png", bytes: "\xFFabc".b, mime_type: "image/png").freeze
