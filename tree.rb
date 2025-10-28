require_relative 'node.rb'

# Given a sorted array arr[], convert it into a
# balanced binary search tree. Return the root node.

class Tree
  attr_accessor :root

  def initialize(array)
    sorted = array.uniq.sort
    @root = build_tree(sorted, 0, sorted.length - 1)
  end

  def build_tree(array, first, last)
    return nil if first > last

    mid = (first + last) / 2
    root = Node.new(array[mid])

    root.left = build_tree(array, first, mid - 1)
    root.right = build_tree(array, mid + 1, last)

    root
  end

  def insert(value, node = @root)
    return Node.new(value) if node.nil?

    if value < node.data
      node.left = insert(value, node.left)
    elsif value > node.data
      node.right = insert(value, node.right)
    end

    node
  end

  def delete(value, node = @root)
    return nil if node.nil?

    if value < node.data
      node.left = delete(value, node.left)
    elsif value > node.data
      node.right = delete(value, node.right)
    else
      # No children:
      return nil if node.left.nil? && node.right.nil?

      # One child:
      return node.right if node.left.nil?
      return node.left if node.right.nil?

      # Two children:
      successor = find_min(node.right)
      node.data = successor.data
      node.right = delete(successor.data, node.right)
    end

    node
  end

  def find_min(node)
    node = node.left until node.left.nil?
    node
  end

  def find(value, node = @root)
    return nil if node.nil?
    return node if node.data == value

    value < node.data ? find(value, node.left) : find(value, node.right)
  end

  def level_order(node = @root, &block)
    # Traverse the tree in breadth-first level order and
    # yield each node to the provided block
    # Start at root, then visit the next levels' left root,
    # then right. Zigzag like this all the way down.
    return [] if node.nil?

    queue = [node]
    result = []

    until queue.empty?
      current = queue.shift
      if block_given?
        block.call(current)
      else
        result << current.data
      end

      queue << current.left if current.left
      queue << current.right if current.right
    end

    result unless block_given?
  end

  def inorder(node = @root, result = [], &block)
    # traverse the tree in depth-first order and yield each
    # node to the provided block
    return if node.nil?

    inorder(node.left, result, &block)
    block_given? ? block.call(node) : result << node.data
    inorder(node.right, result, &block)

    result unless block_given?
  end

  def preorder(node = @root, result = [], &block)
    # traverse the tree in depth-first order and yield each
    # node to the provided block
    return if node.nil?

    block_given? ? block.call(node) : result << node.data
    preorder(node.left, result, &block)
    preorder(node.right, result, &block)

    result unless block_given?
  end

  def postorder(node = @root, result = [], &block)
    # traverse the tree in depth-first order and yield each
    # node to the provided block
    return if node.nil?

    postorder(node.left, result, &block)
    postorder(node.right, result, &block)
    block_given? ? block.call(node) : result << node.data

    result unless block_given?
  end

  def height(value)
    # Height is defined as the number of edges in the longest
    # path from that node to a leaf node.
    # Return nil if value not found in tree
    node = find(value)
    return nil if node.nil?

    height_of_node(node)
  end

  def height_of_node(node)
    return -1 if node.nil?

    left_height = height_of_node(node.left)
    right_height = height_of_node(node.right)
    [left_height, right_height].max + 1
  end

  def depth(value, node = @root, current_depth = 0)
    # Depth is defined as the number of edges in the path from
    # that node to the tree's root node.
    # Return nil if value not found in tree
    return nil if node.nil?
    return current_depth if node.data == value

    if value < node.data
      depth(value, node.left, current_depth + 1)
    else
      depth(value, node.right, current_depth + 1)
    end
  end

  def balanced?(node = @root)
    # True if, for every node in the tree, the height difference
    # between its left and tight subtrees is no more than 1,
    # and both the left and right subtrees are also balanced.
    return true if node.nil?

    left_height = height_of_node(node.left)
    right_height = height_of_node(node.right)

    height_diff = (left_height - right_height).abs <= 1
    subtrees_balanced = balanced?(node.left) && balanced?(node.right)

    height_diff && subtrees_balanced
  end

  def rebalance
    sorted_values = inorder
    @root = build_tree(sorted_values, 0, sorted_values.length - 1)
  end
  
  def pretty_print(node = @root, prefix = '', is_left = true)
    pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", false) if node.right
    puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
    pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", true) if node.left
  end

end
