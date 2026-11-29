class Inventory < ApplicationRecord
  belongs_to :category, optional: true
  belongs_to :author, class_name: 'User'
  has_many :inventory_tags, dependent: :destroy
  has_many :tags, through: :inventory_tags
  has_many :items, dependent: :destroy
  has_many :fields, -> { order(:position) }, dependent: :destroy

  enum :visibility, { public: 'public', private: 'private' }, prefix: true, validate: true

  validates :title, presence: true, length: { maximum: TITLE_MAX_LENGTH }
  validates :description, length: { maximum: DESCRIPTION_MAX_LENGTH }

  self.per_page = 5

  def tag_names=(inputs)
    unique_inputs = inputs.uniq(&:downcase).reject(&:blank?)

    tags_to_be_assigned = unique_inputs.map do |input|
      Tag.find_or_create_by!(title: input)
    end

    self.tags = tags_to_be_assigned
  end
end
