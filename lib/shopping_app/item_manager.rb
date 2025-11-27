# If you want to check the role of modules, refer to the text at [https://diver.diveintocode.jp/curriculums/2360]
require "kosi"
require_relative "item"

# Including this module allows you to manage the Item instances you own.
module ItemManager
  def items 
    # Returns all Item instances that you own (where you are the owner).
    Item.all.select { |item| item.owner == self }
  end

  def pick_items(number, quantity) 
    # Returns the specified quantity of your Item instances corresponding to the given number.
    items = stock.find { |stock| stock[:label][:number] == number }&.dig(:items)
    return if items.nil? || items.size < quantity
    items.slice(0, quantity)
  end

  def items_list 
    # Outputs the stock status of your Item instances in a table format with 
    # columns ["Number", "Item Name", "Price", "Quantity"].
    kosi = Kosi::Table.new({ header: %w{Product-Number Product-Name Price Quantity} }) # The Gem "kosi" URL should be referenced
    print kosi.render(
      stock.map do |stock|
        [
          stock[:label][:number],
          stock[:label][:name],
          stock[:label][:price],
          stock[:items].size
        ]
      end
    )
  end

  private

  def stock 
    # Returns the stock status of your Item instances.
    items
      .group_by { |item| item.label } # Group Item instances with the same Item#label
      .map do |label_and_items|
        {
          label: {
            number: label_and_items[0][:number],
            name: label_and_items[0][:name],
            price: label_and_items[0][:price],
          },
          items: label_and_items[1], # Stores the grouped Item instances in this items array
        }
      end
  end

end
