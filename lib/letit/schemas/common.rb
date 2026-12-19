module LetIt
  module Schemas
    FilePayload = Struct.new(:filename, :bytes, :mime_type, keyword_init: true)

    CreatedWithPublicIdAndLink = Struct.new(:public_id, :link, keyword_init: true)
  end
end
