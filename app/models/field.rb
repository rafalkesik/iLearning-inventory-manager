class Field < ApplicationRecord
  belongs_to :inventory
  acts_as_list scope: :inventory, sequential_updates: true
  
  has_many :field_values, dependent: :destroy

  enum :field_type, { singleline_text: 0, multiline_text: 1, number: 2, attachment_link: 3, checkbox: 4 }, validates: true

  validates :title, presence: true, length: { maximum: TITLE_MAX_LENGTH },
                    uniqueness: { case_sensitive: false }
  validates :description, length: { maximum: DESCRIPTION_MAX_LENGTH }
  validates :is_displayed, presence: true
  validates :field_type, presence: true
end