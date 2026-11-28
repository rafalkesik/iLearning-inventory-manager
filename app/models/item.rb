class Item < ApplicationRecord
  belongs_to :inventory
  
  has_many :fields
  has_many :field_values, dependent: :destroy
end