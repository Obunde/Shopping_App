require_relative "item_manager"
require_relative "wallet"

class User
  include ItemManager

  attr_accessor :name
  attr_reader :wallet

  def initialize(name)
    @name = name
    @wallet = Wallet.new(self) # When a User instance, or a subclass of User, is created, it is given a Wallet whose owner is itself.
  end

end
