class Order < ApplicationRecord
  belongs_to :user
  has_many :cartprods

  attr_accessor :card_name, :card_number, :card_expiry, :card_cvv

  validates :name, :email, :address, presence: true
  validate :check_card, on: :checkout

  def total
    cartprods.includes(:product).sum(&:subtotal)
  end

  private

  def check_card
    digits = card_number.to_s.gsub(/[\s-]/, "")

    errors.add(:card_name, "can't be blank") if card_name.blank?

    if !digits.match?(/\A\d{13,19}\z/)
      errors.add(:card_number, "must be 13 to 19 digits")
    elsif !luhn_valid?(digits)
      errors.add(:card_number, "is not a valid card number")
    end

    if (m = card_expiry.to_s.match(%r{\A(0[1-9]|1[0-2])\s*/\s*(\d{2})\z}))
      expires = Date.new(2000 + m[2].to_i, m[1].to_i, 1).end_of_month
      errors.add(:card_expiry, "has expired") if expires < Date.current
    else
      errors.add(:card_expiry, "must be in MM/YY format")
    end

    errors.add(:card_cvv, "must be 3 or 4 digits") unless card_cvv.to_s.match?(/\A\d{3,4}\z/)
  end

  # Luhn checksum: catches mistyped card numbers
  def luhn_valid?(digits)
    sum = digits.reverse.chars.each_with_index.sum do |ch, i|
      n = ch.to_i
      n *= 2 if i.odd?
      n -= 9 if n > 9
      n
    end
    (sum % 10).zero?
  end
end