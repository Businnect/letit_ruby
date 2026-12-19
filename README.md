# LetIt Ruby SDK

A professional Ruby client for the LetIt API, featuring high-performance support for **Microposts** and **Job** management.

## API Documentation

For detailed information on the underlying REST API, endpoints, and authentication schemas, please visit the official documentation:

- **API Reference**: https://api.letit.com/docs/client/

## Features

- **Job Management**: Full support for creating job postings with company logos, descriptions, and metadata.
- **Micropost System**: Create text posts or file-based updates with attachment support.
- **HTTP Client Support**: Built on Ruby `Net::HTTP` with centralized authentication and API error handling.

## Installation

In your `Gemfile`:

```ruby
gem "letit", git: "https://github.com/Businnect/letit_ruby.git"
```

Then run `bundle install`.

## Quick Start

### Initialize the Client

The client can be initialized with an explicit API key and base URL.

```ruby
require "letit"

client = LetIt::Client.new(
  base_url: "https://api.letit.com",
  api_key: "your-api-token"
)
```

### Create a Job with a Company Logo

The SDK handles multipart form construction and file uploads automatically.

```ruby
require "letit"

client = LetIt::Client.new(base_url: "https://api.letit.com", api_key: "your-api-token")

logo = LetIt::Schemas::FilePayload.new(
  filename: "logo.png",
  bytes: File.binread("logo.png"),
  mime_type: "image/png"
)

response = client.job.create_with_company(
  company_name: "Acme Corp",
  company_description: "Building next-gen developer tools.",
  company_website: "https://acme.example",
  job_title: "Senior Ruby Developer",
  job_description: "Building production SDKs and integrations.",
  job_how_to_apply: "https://acme.example/careers",
  company_logo: logo,
  job_location: LetIt::Schemas::JobLocation::REMOTE
)

puts "Job created successfully: #{response.slug}"
```

### Create a Micropost

Create a post with a title and a body.

```ruby
require "letit"

client = LetIt::Client.new(base_url: "https://api.letit.com", api_key: "your-api-token")

response = client.micropost.create(
  body: "The Ruby SDK is now live!",
  title: "New Update",
  post_type: LetIt::Schemas::PostType::TEXT
)

puts "Post created with ID: #{response.public_id}"
```

## What the Server Needs

- A post needs a title.
- A job needs a company logo, sent as an image. Without one the server answers `Missing required field: company_logo`.
- Create an API token in [your developer settings](https://letit.com/settings/developer).

## Tests

```bash
bundle install
bundle exec rspec
```

The tests use a local mock and send nothing to LetIt.

## License

MIT
