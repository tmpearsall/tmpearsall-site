# Base class for tables that live in the shared osparna Postgres (config/database.yml, `shared`).
class SharedRecord < ApplicationRecord
  self.abstract_class = true
  connects_to database: { writing: :shared, reading: :shared }
end
