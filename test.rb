require_relative 'node.rb'
require_relative 'tree.rb'

tree = Tree.new(Array.new(15) {rand(1..100) })

# Confirm that the tree is balanced
puts tree.balanced?

# Print out all elements in level, pre, post, and in-order

# Insert some big numbers to unbalance the tree
tree.insert(120)
tree.insert(500)
tree.insert(800)

# Confitm that the tree is now unbalanced
puts tree.balanced?

# Balance the tree
tree.rebalance

# Confirm that the tree is balanced again
puts tree.balanced?

# Print out all elements in level, pre, post, and in-order
