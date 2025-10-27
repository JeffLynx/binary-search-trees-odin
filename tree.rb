class Tree
  def initialize(array)
    @root = ?
  end

  def build_tree(array)
    root
  end

  def insert(value)
  end

  def delete(value)
    # If the node has children:
    # If it does not have children:
  end

  def find(value)
    node_with_value
  end

  def level_order(block)
    # Traverse the tree in breadth-first level order and
    # yield each node to the provided block
  end

  def inorder(block)
    # traverse the tree in depth-first order and yield each
    # node to the provided block
  end

  def preorder(block)
    # traverse the tree in depth-first order and yield each
    # node to the provided block
  end

  def postorder(block)
    # traverse the tree in depth-first order and yield each
    # node to the provided block
  end

  def height(value)
    # Height is defined as the number of edges in the longest
    # path from that node to a leaf node.
    height_of_node_containing_value
    # Return nil if value not found in tree
  end

  def depth(value)
    # Depth is defined as the number of edges in the path from
    # that node to the tree's root node.
    depth_of_node_contaaining_value
    # Return nil if value not found in tree
  end

  def balanced?
    # True if, for every node in the tree, the height difference
    # between its left and tight subtrees is no more than 1,
    # and both the left and right subtrees are also balanced.
  end

  def rebalance

  end



end

def pretty_print(node = @root, prefix = '', is_left = true)
  pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", false) if node.right
  puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
  pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", true) if node.left
end

