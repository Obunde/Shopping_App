require_relative "item_manager"
require_relative "ownable"

class Cart
  include ItemManager
  include Ownable

  def initialize(owner)
    self.owner = owner
    @items = []
  end

  def items
    # We override the ItemManager's items method because
    # for Cart, we want items to refer to its own @items.
    # When a Cart instance holds Item instances, we just store
    # them in @items (using Cart#add) without delegating ownership.
    @items
    
  end

  def add(item)
    @items << item
  end

  def total_amount
    @items.sum(&:price)
  end

  def check_out
    if owner.wallet.balance < total_amount
      puts "Insufficient balance in wallet."
      return
    end
    # ## Requirements
    #   - The purchase price of all items in the cart (Cart#items) should be transferred
    #     from the cart owner's wallet to the item owners' wallets.
    #   - The ownership of all items in the cart (Cart#items) should be transferred
    #     to the cart owner.
    #   - The contents of the cart (Cart#items) should become empty.

    # ## Hints
    #   - Cart owner's wallet ==> self.owner.wallet
    #   - Item owner's wallet ==> item.owner.wallet
    #   - Transferring money ==> withdraw from (?)'s wallet and deposit to (?)'s wallet
    #   - Transfer ownership of the item to the cart owner ==> change item.owner (item.owner = ?)
    @items.each do |item|
      item.owner.wallet.deposit(item.price)
      self.owner.wallet.withdraw(item.price)
      item.owner = self.owner
    end
    @items.clear  
  end

end
