require_relative "user"

class Seller < User
  def initialize(name)
    super(name) # If you want to check the role of `super`, refer to the text at [https://diver.diveintocode.jp/curriculums/2360].
  end

end
