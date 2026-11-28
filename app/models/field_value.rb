class FieldValue < ApplicationRecord
  belongs_to :field
  belongs_to :item
end