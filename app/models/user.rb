class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :recipes, dependent: :destroy  
  has_many :comments, dependent: :destroy 

  has_one_attached :profile_image
  
  validates :name, presence: true    
  
  has_many :active_relationships,
           class_name: "Relationship",
           foreign_key: :follower_id,
           dependent: :destroy

  has_many :followings,
           through: :active_relationships,
           source: :followed

  
  has_many :passive_relationships,
           class_name: "Relationship",
           foreign_key: :followed_id,
           dependent: :destroy

  has_many :followers,
           through: :passive_relationships,
           source: :follower

  
  def followings?(user)
    followings.include?(user)
  end  
end
