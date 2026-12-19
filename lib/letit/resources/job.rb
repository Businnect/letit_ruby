require "json"

module LetIt
  module Resources
    class Job
      def initialize(client)
        @client = client
      end

      def create_with_company(
        company_name:, company_description:, company_website:, job_title:, job_description:, job_how_to_apply:,
        job_pay_in_cryptocurrency: false, company_logo: nil, job_location: Schemas::JobLocation::REMOTE
      )
        fields = {
          "company_name" => company_name,
          "company_description" => company_description,
          "company_website" => company_website,
          "job_title" => job_title,
          "job_description" => job_description,
          "job_how_to_apply" => job_how_to_apply,
          "job_pay_in_cryptocurrency" => job_pay_in_cryptocurrency.to_s,
          "job_location" => job_location
        }

        files = {}
        files["company_logo"] = company_logo unless company_logo.nil?

        payload = @client.post_multipart("/api/v1/client/job", fields, files)
        data = JSON.parse(payload)
        Schemas::UserJobCreatedByUser.new(slug: data["slug"])
      end

      def delete(slug)
        body = { slug: slug }
        @client.delete_json("/api/v1/client/job", body)
        nil
      end
    end
  end
end
