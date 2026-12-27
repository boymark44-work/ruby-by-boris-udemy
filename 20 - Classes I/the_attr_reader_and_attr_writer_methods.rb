#* The shorthand syntax for getter and setter methods.
#* The attr_reader and attr_writer

class Guitar
  attr_reader :type, :wood, :strings, :price
  attr_writer :price  

  def initialize
    @type = "Acoustic"
    @wood = "Alder"
    @strings = 6
    @price = 1500
  end

  def to_s
    "A #{@type} #{@wood} guitar with #{@strings} strings."
  end
end

guitar = Guitar.new
p guitar.to_s
p guitar.type
p guitar.wood
p "Default price = #{guitar.price}"
guitar.price = 5_000
p "Updated price = #{guitar.price}"