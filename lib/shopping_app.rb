require_relative "shopping_app/seller"
require_relative "shopping_app/item"
require_relative "shopping_app/customer"

seller = Seller.new("DIC Store")
10.times{ Item.new(1, "CPU", 40830, seller) }
10.times{ Item.new(2, "Memory", 13880, seller) }
10.times{ Item.new(3, "Motherboard", 28980, seller) }
10.times{ Item.new(4, "Power Supply Unit", 8980, seller) }
10.times{ Item.new(5, "PC Case", 8727, seller) }
10.times{ Item.new(6, "3.5-inch HDD", 10980, seller) }
10.times{ Item.new(7, "2.5-inch SSD", 13370, seller) }
10.times{ Item.new(8, "M.2 SSD", 12980, seller) }
10.times{ Item.new(9, "CPU Cooler", 13400, seller) }
10.times{ Item.new(10, "Graphics Card", 23800, seller) }

puts "🤖 Please tell me your name"
customer = Customer.new(gets.chomp)

puts "🏧 Enter the amount you want to charge into your wallet"
customer.wallet.deposit(gets.chomp.to_i)

puts "🛍️ Starting shopping"
end_shopping = false
while !end_shopping do
  puts "📜 Product List"
  seller.items_list

  puts "⛏ Please enter the product number"
  number = gets.to_i

  puts "⛏ Please enter the quantity"
  quantity = gets.to_i

  items = seller.pick_items(number, quantity)

  items&.each{|item| customer.cart.add(item) }

  puts "🛒 Cart Contents"
  customer.cart.items_list
  puts "🤑 Total Amount: #{customer.cart.total_amount}"

  puts "😭 Do you want to end shopping? (yes/no)"
  end_shopping = gets.chomp == "yes"
end

puts "💸 Do you want to confirm the purchase? (yes/no)"
customer.cart.check_out if gets.chomp == "yes"

puts "୨୧┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈Results┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈୨୧"
puts "🛍️ Items owned by #{customer.name}"
customer.items_list
puts "😱👛 #{customer.name}'s wallet balance: #{customer.wallet.balance}"

puts "📦 #{seller.name}'s inventory status"
seller.items_list
puts "😻👛 #{seller.name}'s wallet balance: #{seller.wallet.balance}"

puts "🛒 Cart Contents"
customer.cart.items_list
puts "🌚 Total Amount: #{customer.cart.total_amount}"

puts "🎉 Finished"
