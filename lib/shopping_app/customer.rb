require_relative "user"
require_relative "cart"

class Customer < User
  attr_reader :cart

  def initialize(name)
    super(name) # If you want to check the role of `super`, refer to the text at [https://diver.diveintocode.jp/curriculums/2360].
    @cart = Cart.new(self) # When a Customer instance is created, it is given a Cart whose owner is itself.
  end

end
