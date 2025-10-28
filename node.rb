class Node
  # Didn't end up using the Comparable module,
  # but will keep it around for future experiments.

  # include Comparable
  attr_accessor :data, :left, :right

  def initialize(data)
    @data = data
    @left = nil
    @right = nil
  end

  # def <=>(other)
  #  data <=> other.data
  # end
end
