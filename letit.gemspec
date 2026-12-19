require_relative "lib/letit/version"

Gem::Specification.new do |spec|
  spec.name = "letit"
  spec.version = LetIt::VERSION
  spec.authors = ["Businnect"]
  spec.email = ["support@businnect.com"]

  spec.summary = "A professional Ruby client for the LetIt API"
  spec.description = "A professional Ruby client for the LetIt API, featuring high-performance support for Microposts and Job management."
  spec.homepage = "https://github.com/Businnect/letit_ruby"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0"

  spec.files = Dir["lib/**/*", "README.md", "LICENSE", "CHANGELOG.md"]
  spec.require_paths = ["lib"]

  spec.add_development_dependency "rspec", "~> 3.13"
end
