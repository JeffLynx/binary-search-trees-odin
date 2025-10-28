require_relative 'node.rb'
require_relative 'tree.rb'

tree = Tree.new(Array.new(15) {rand(1..100) })
tree.pretty_print

# Confirm that the tree is balanced
puts "Balanced? #{tree.balanced?}"
puts "Level order: #{tree.level_order.inspect}"
puts "Preorder: #{tree.preorder.inspect}"
puts "Postorder: #{tree.postorder.inspect}"
puts "Inorder: #{tree.inorder.inspect}"

# Insert some big numbers to unbalance the tree
tree.insert(120)
tree.insert(500)
tree.insert(800)

puts "\nAfter unbalancing:"
tree.pretty_print
puts "Balanced? #{tree.balanced?}"

# Rebalance the tree
tree.rebalance

puts "\nAfter rebalancing:"
tree.pretty_print
puts "Balanced? #{tree.balanced?}"

# Print out all elements in level, pre, post, and in-order
puts "Level order: #{tree.level_order.inspect}"
puts "Preorder: #{tree.preorder.inspect}"
puts "Postorder: #{tree.postorder.inspect}"
puts "Inorder: #{tree.inorder.inspect}"
