module TreesAndRecursion
  # Helper TreeNode class to allow methods to work
  class TreeNode
    attr_accessor :val, :left, :right

    def initialize(val)
      @val = val
      @left = nil
      @right = nil
    end
  end

  # Optional: Helper to build a tree from array input (for testing)
  def self.build_tree_from_array(values)
    return nil if values.empty?

    nodes = values.map { |v| v.nil? ? nil : TreeNode.new(v) }
    parent_index = 0
    child_index = 1

    while child_index < nodes.length
      parent = nodes[parent_index]

      if parent
        parent.left = nodes[child_index] if child_index < nodes.length
        parent.right = nodes[child_index + 1] if child_index + 1 < nodes.length
      end

      parent_index += 1
      child_index += 2
    end

    nodes.first
  end

  # --- Tree Visualization Helper ---
  # Prints a visual tree structure to the console
  def self.print_tree(root, prefix = "", is_left = true)
    return if root.nil?

    puts "#{prefix}#{is_left ? '├── ' : '└── '}#{root.val}"

    if root.left || root.right
      if root.left
        print_tree(root.left, prefix + (is_left ? "│   " : "    "), true)
      end
      if root.right
        print_tree(root.right, prefix + (is_left ? "│   " : "    "), false)
      end
    end
  end

  # --- 1. Binary Tree Inorder Traversal ---
  # Problem: Return the inorder traversal of a binary tree's nodes' values (Left -> Root -> Right).
  # Input: [1, null, 2, 3]
  # Output: [1,3,2]
  # Time Complexity: O(n)
  def self.inorder_traversal(root)
    result = []

    dfs = ->(node) do
      return if node.nil?
      dfs.call(node.left)
      result << node.val
      dfs.call(node.right)
    end

    dfs.call(root)
    result
  end


  # --- 2. Maximum Depth of Binary Tree ---
  # Problem: Return the maximum depth of the binary tree.
  # Input: [3,9,20,null,null,15,7]
  # Output: 3
  # Time Complexity: O(n)
  def self.max_depth(root)
    return 0 if root.nil?
    left = max_depth(root.left)
    right = max_depth(root.right)
    [ left, right ].max + 1
  end

  # --- 3. Same Tree ---
  # Problem: Check if two binary trees are the same.
  # Input: p = [1,2,3], q = [1,2,3]
  # Output: true
  # Time Complexity: O(n)
  def self.is_same_tree(p, q)
    return true if p.nil? && q.nil?
    return false if p.nil? || q.nil?
    return false unless p.val == q.val
    is_same_tree(p.left, q.left) && is_same_tree(p.right, q.right)
  end

  # --- 4. Subtree of Another Tree ---
  # Problem: Check if t is a subtree of s.
  # Input: s = [3,4,5,1,2], t = [4,1,2]
  # Output: true
  # Time Complexity: O(m * n)
  def self.is_subtree(s, t)
    return false if s.nil?

    is_same = ->(a, b) do
      return true if a.nil? && b.nil?
      return false if a.nil? || b.nil?
      a.val == b.val && is_same.call(a.left, b.left) && is_same.call(a.right, b.right)
    end

    return true if is_same.call(s, t)
    is_subtree(s.left, t) || is_subtree(s.right, t)
  end


  # --- 5. Lowest Common Ancestor of BST ---
  # Problem: Find the lowest common ancestor of two nodes in a Binary Search Tree.
  # Input: root = [6,2,8,0,4,7,9], p = 2, q = 8
  # Output: 6
  # Time Complexity: O(log n) for balanced BST, O(n) worst case
  def self.lowest_common_ancestor(root, p, q)
    return root if root.nil?

    if p.val < root.val && q.val < root.val
      lowest_common_ancestor(root.left, p, q)
    elsif p.val > root.val && q.val > root.val
      lowest_common_ancestor(root.right, p, q)
    else
      root
    end
  end

  # --- 6. Binary Tree Level Order Traversal ---
  # Problem: Return the level order traversal of a binary tree.
  # Input: [3,9,20,null,null,15,7]
  # Output: [[3],[9,20],[15,7]]
  # Time Complexity: O(n)
  def self.level_order(root)
    return [] if root.nil?
    queue = [ root ]
    result = []

    until queue.empty?
      level = []
      size = queue.size

      size.times do
        node = queue.shift
        level << node.val
        queue << node.left if node.left
        queue << node.right if node.right
      end

      result << level
    end

    result
  end

  # --- 7. Validate Binary Search Tree ---
  # Problem: Determine if a tree is a valid Binary Search Tree (BST).
  # Input: [2,1,3]
  # Output: true
  # Time Complexity: O(n)
  def self.is_valid_bst(root, lower = -Float::INFINITY, upper = Float::INFINITY)
    return true if root.nil?

    return false if root.val <= lower || root.val >= upper

    is_valid_bst(root.left, lower, root.val) && is_valid_bst(root.right, root.val, upper)
  end

  # --- Pretty ASCII Tree Visualization Helper ---
  # Draws a real ASCII tree with branches (for nicer presentations)
  def self.pretty_print(root)
    return puts "(empty tree)" if root.nil?

    height = max_depth(root)
    width = (2 ** height) * 2

    queue = [ [ root, width / 2 ] ]
    levels = []

    while queue.any?
      level_size = queue.size
      level = []

      level_size.times do
        node, pos = queue.shift
        level << [ node, pos ]

        if node
          queue << [ node.left, pos - (2 ** (height - 2)) ] if height > 1
          queue << [ node.right, pos + (2 ** (height - 2)) ] if height > 1
        end
      end

      levels << level
      height -= 1
    end

    levels.each do |level|
      line = ""
      prev_pos = 0

      level.each do |node, pos|
        spaces = (pos - prev_pos).to_i
        line += " " * spaces
        line += node ? node.val.to_s : " "
        prev_pos = pos + 1
      end

      puts line.rstrip

      # Draw branches
      branch_line = ""
      prev_pos = 0
      level.each do |node, pos|
        next unless node
        spaces = (pos - prev_pos).to_i
        branch_line += " " * spaces
        branch_line += "/" if node.left
        branch_line += "\\" if node.right
        prev_pos = pos + 1
      end
      puts branch_line.rstrip unless branch_line.strip.empty?
    end
  end

    # --- Test Runner for Quick Experiments ---

    def self.run_tests
      puts "Running Day5 Trees & Recursion Quick Tests:\n"

      tree_root = build_tree_from_array([ 3, 9, 20, nil, nil, 15, 7 ])

      puts "Max Depth:"
      puts max_depth(tree_root)

      puts "\nInorder Traversal:"
      puts inorder_traversal(tree_root).inspect

      puts "\nLevel Order Traversal:"
      puts level_order(tree_root).inspect

      puts "\nVisual Tree Structure (Simple):"
      print_tree(tree_root)

      puts "\nPretty ASCII Tree Structure (Fancy):"
      pretty_print(tree_root)

      puts "\nTesting is_same_tree and is_subtree:"
      tree1 = build_tree_from_array([ 3, 9, 20, nil, nil, 15, 7 ])
      tree2 = build_tree_from_array([ 20, 15, 7 ])

      puts "Are tree1 and tree1 the same?"
      puts is_same_tree(tree1, tree1) # true

      puts "\nIs tree2 a subtree of tree1?"
      puts is_subtree(tree1, tree2) # true

      puts "\nAll tests complete."
    end
end
