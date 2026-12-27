=begin

Description:
- private methods are methods that are hidden from the main body of the class.
- the private keyword helps us to hide those methods so that we could somehow declutter the body of our main class.
- these hidden methods cannot be invoked outside of the class

=end


class SmartPhone
  attr_reader :username, :production_number
  attr_writer :password

  def initialize(username, password)
    @username = username
    @password = password
    @production_number = generate_production_number
  end

  private

  def generate_production_number
    start_digits = rand(10**5..10**6 - 1)
    end_digits = rand(10**5..10**6 - 1)
    alphabet = ("a".."z").to_a
    middle_digits = ""
    5.times { middle_digits += alphabet.sample }
    "2026-#{start_digits}-#{middle_digits}-#{end_digits}"
  end
end

phone = SmartPhone.new("rubyfan123", "topsecret")
p phone.username
p phone.production_number