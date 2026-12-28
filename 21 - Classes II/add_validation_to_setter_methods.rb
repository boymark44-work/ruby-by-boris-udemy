=begin

Description:
- Adding simple validation logic to our setter method.
- We also implement basic extraction of a logic into a method that we can invoke privately.

=end
require 'date'

class SmartPhone
  attr_reader :username, :production_number, :password

  def initialize(username, password)
    @username = username
    @password = password
    @production_number = generate_production_number
  end

  # Setter method for password manipulation.
  def password=(new_password)
    @password = new_password if valid_password?(new_password)
  end

  private

  def generate_production_number
    primary_random_number = rand(10_000..99_999)
    secondary_random_number = rand(10_000..99_999)
    "#{Date.today.year}-#{primary_random_number}-#{secondary_random_number}"
  end

  # We extract the condition logic into a method that we can invoke privately
  def valid_password?(new_password)
    new_password.length >= 6
  end
end

phone = SmartPhone.new("rubyfan123", "top-secret-007")
p phone.production_number
p phone.password

puts "\n"
phone.password = "programming"
p phone.password

puts "\n"
# Notice the password did not change because it did not satisfy the condition
phone.password = "ok"
p phone.password