class Link < ApplicationRecord
  belongs_to :user

  before_create :generate_short_url

  validates :original_url, presence: true

  private

  def generate_short_url
    begin
      self.short_url = SecureRandom.alphanumeric(8)
    end while Link.exists?(short_url: short_url)
  end
end
