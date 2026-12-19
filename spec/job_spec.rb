require "spec_helper"

RSpec.describe LetIt::Resources::Job do
  it "sends the company, the job and the logo" do
    with_mock(201, %({"slug":"dev-acme"})) do |client, server|
      job = client.job.create_with_company(
        company_name: "Acme", company_description: "Tools", company_website: "https://acme.example",
        job_title: "Dev", job_description: "Code", job_how_to_apply: "By mail", company_logo: LOGO
      )
      expect(job.slug).to eq("dev-acme")
      expect(server.line).to eq("POST /api/v1/client/job HTTP/1.1")
      expect(server.body.b).to include(field("company_name", "Acme"), field("job_location", "REMOTE"), "name=\"company_logo\"; filename=\"a.png\"".b)
    end
  end

  it "names the job in the body on delete" do
    with_mock(204, "") do |client, server|
      client.job.delete("dev-acme")
      expect([server.line, server.body]).to eq(["DELETE /api/v1/client/job HTTP/1.1", %({"slug":"dev-acme"})])
    end
  end

  it "uses the values the server reads" do
    expect(LetIt::Schemas::JobType::FULL_TIME).to eq("FULLTIME")
    expect(LetIt::Schemas::JobType::PART_TIME).to eq("PARTTIME")
    expect(LetIt::Schemas::JobCategory::CUSTOMER_SUPPORT).to eq("CUSTOMERSUPPORT")
    expect(LetIt::Schemas::JobCategory::HUMAN_RESOURCE).to eq("HUMANRESOURCE")
    expect(LetIt::Schemas::JobExperienceLevel::NO_EXPERIENCE_REQUIRED).to eq("NOEXPERIENCEREQUIRED")
  end
end
