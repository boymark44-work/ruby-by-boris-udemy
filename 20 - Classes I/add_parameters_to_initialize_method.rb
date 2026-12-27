=begin

Description:
- Adding parameters to our initialize method allows us to customize our values
in order for us to eliminate the need to hardcode instance variables.
- Basically we are introducing here the standard method in instantiating a class.

=end

class Guitar 
  attr_reader :type, :wood, :strings
  attr_accessor :price

  # The initialize method is run by ruby secretly.
  # It has its own purpose.
  def initialize(type, wood, strings, price)
    @type = type
    @wood = wood
    @strings = strings
    @price = price
  end

  def to_s
    "An #{@type} #{@wood} guitar with #{@strings} strings that is worth #{@price} dollars."
  end
end

# This is the same when we try to write to a DB in some of the projects.
sound_viking_200 = Guitar.new("Acoustic", "Alder", 6, 1000)
thunderstorm = Guitar.new("Electric", "Alder", 7, 2000)

p sound_viking_200.type
p sound_viking_200.wood
p sound_viking_200.strings
p sound_viking_200.price
puts "\n"

p thunderstorm.type
p thunderstorm.wood
p thunderstorm.strings
p thunderstorm.price