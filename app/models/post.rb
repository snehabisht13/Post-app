class Post < ApplicationRecord
    has_one_attached :image
    belongs_to :user

    validate :image_is_jpg

    private
    def image_is_jpg
        if image.attached? && !image.content_type.in?(%w(image/jpeg image/jpg))
            return false
        end
        true
    end

end
