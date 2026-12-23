#* Setter methods: 
# - A setter method writes/sets/updates the value of an instance variable.
# - This is the method that allows us to update the values of our instance variables.
# - A complement to getter (read).

class Guitar
  def initialize
    @type = "Acoustic"
    @wood = "Alder"
    @strings = 6
    @price = 1500 # => Since prize changes or updates all the time.
  end

  def to_s 
    "An #{@type} #{@wood} guitar with #{@strings} strings."
  end

  def type 
    @type
  end

  def wood 
    @wood
  end

  def strings
    @strings
  end

  def price 
    @price
  end

  # Community convention for naming setter methods: 
  def price=(new_price)
    @price = new_price
  end

  def type=(new_type)
    @type = new_type
  end

  def wood=(new_wood)
    @wood = new_wood
  end

  def strings=(new_strings)
    @strings = new_strings
  end
end

guitar = Guitar.new 
puts "Original Price = #{guitar.price}"

# Updating, changing, or manipulating the value of the instance variable @price using setter methods
guitar.price=(5000)
puts "Setter Method Price = #{guitar.price}"

# Achieving the same thing using ruby syntactic sugar.
# In order to use this, you must follow the syntax above for setter methods. 
# Otherwise we will get an error.
# Try to experiment with the type, wood, and number of strings.
guitar.price = 10000
puts "Using Syntactic Sugar = #{guitar.price}"

puts "\n"
puts "Original Type = #{guitar.type}"
guitar.type = "Electric"
puts "Setter Method = #{guitar.type}"

puts "\n"
puts "Original Wood = #{guitar.wood}"
guitar.wood = "Mahogany"
puts "Setter Method = #{guitar.wood}"

puts "\n"
puts "Original Number of Strings = #{guitar.strings}"
guitar.strings = 4
puts "Setter Method = #{guitar.strings}"