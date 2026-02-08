class User < ApplicationRecord
  has_secure_password

  validates :username, presence: true, uniqueness: true

  # NIST SP 800-63B password requirements
  validate :nist_password_requirements, if: :password_digest_changed?

  def authenticate_security_answer(answer)
    return false if security_answer_digest.blank?
    BCrypt::Password.new(security_answer_digest) == answer.strip.downcase
  end

  def security_answer=(answer)
    self.security_answer_digest = BCrypt::Password.create(answer.strip.downcase)
  end

  private

  def nist_password_requirements
    return if password.blank?

    if password.length < 12
      errors.add(:password, "must be at least 12 characters long (NIST requirement)")
    end

    if password.length > 128
      errors.add(:password, "must be no longer than 128 characters")
    end

    common_passwords = %w[password123456 123456789012 qwertyuiopas letmein123456 welcome12345 monkey1234567 dragon1234567 master1234567 abc123456789]
    if common_passwords.include?(password.downcase)
      errors.add(:password, "is too common and easily guessed")
    end

    if password.downcase == username&.downcase
      errors.add(:password, "cannot be the same as your username")
    end
  end
end
