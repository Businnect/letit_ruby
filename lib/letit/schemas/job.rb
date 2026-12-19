module LetIt
  module Schemas
    module JobLocation
      REMOTE = "REMOTE".freeze
      ONSITE = "ONSITE".freeze
      HYBRID = "HYBRID".freeze
    end

    module JobType
      FULL_TIME = "FULLTIME".freeze
      PART_TIME = "PARTTIME".freeze
      CONTRACT = "CONTRACT".freeze
      FREELANCE = "FREELANCE".freeze
      INTERNSHIP = "INTERNSHIP".freeze
    end

    module JobCategory
      PROGRAMMING = "PROGRAMMING".freeze
      BLOCKCHAIN = "BLOCKCHAIN".freeze
      DESIGN = "DESIGN".freeze
      MARKETING = "MARKETING".freeze
      CUSTOMER_SUPPORT = "CUSTOMERSUPPORT".freeze
      WRITING = "WRITING".freeze
      PRODUCT = "PRODUCT".freeze
      SERVICE = "SERVICE".freeze
      HUMAN_RESOURCE = "HUMANRESOURCE".freeze
      OTHERS = "ELSE".freeze
    end

    module JobExperienceLevel
      ALL = "ALL".freeze
      JUNIOR = "JUNIOR".freeze
      MID = "MID".freeze
      SENIOR = "SENIOR".freeze
      NO_EXPERIENCE_REQUIRED = "NOEXPERIENCEREQUIRED".freeze
    end

    module JobStatus
      DRAFT = "DRAFT".freeze
      PAID = "PAID".freeze
      CONFIRMED = "CONFIRMED".freeze
      HOLD = "HOLD".freeze
      REVIEW = "REVIEW".freeze
      CLOSED = "CLOSED".freeze
      PENDING_REVIEW = "PENDING_REVIEW".freeze
      REJECTED = "REJECTED".freeze
    end

    UserJobCreatedByUser = Struct.new(:slug, keyword_init: true)
  end
end
