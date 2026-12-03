class Product < ApplicationRecord
    has_many:cartprods,dependent: :restrict_with_error
    has_many :reviews, dependent: :destroy
    has_one_attached:image
    validates:name, presence:true
    validates:price, numericality:{ greater_than_or_equal_to: 0}
    validate:acceptable_image

    def average_rating                         
      reviews.average(:rating)&.round(1)
    end

    private

    def acceptable_image
        return unless image.attached?
      
        unless image.content_type.in?(%w[image/jpeg image/png image/gif image/webp])
          errors.add(:image, "must be a JPEG, PNG, GIF or WebP")
        end
      
        if image.byte_size > 5.megabytes
          errors.add(:image, "must be smaller than 5 MB")
        end
      end
    
end
