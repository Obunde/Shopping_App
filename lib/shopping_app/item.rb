require_relative "ownable"

class Item
  include Ownable
  attr_reader :number, :name, :price

  @@instances = []

  def initialize(number, name, price, owner=nil)
    @number = number
    @name = name
    @price = price
    self.owner = owner

    # When an Item instance is created, it is stored in the class variable @@instances.
    @@instances << self
  end

  def label
    { number: number, name: name, price: price }
  end

  def self.all
    # Returns @@instances ==> Item.all returns all Item instances that have been created so far.
    @@instances
  end

end
