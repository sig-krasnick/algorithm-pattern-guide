class ProblemRegistry
  class Problem
    attr_accessor :id, :title, :module_name, :method_name, :time_complexity, 
                  :space_complexity, :difficulty, :patterns, :description, 
                  :examples, :leetcode_url, :source_code, :complexity_explanations

    def initialize(attributes = {})
      attributes.each do |key, value|
        send("#{key}=", value) if respond_to?("#{key}=")
      end
    end

    def category
      module_name.gsub(/([A-Z])/, ' \1').strip
    end

    def slug
      id.to_s.downcase.gsub(/[^a-z0-9]+/, '-')
    end
  end

  PROBLEMS = [
    # Array & Hashing Problems
    Problem.new(
      id: :two_sum,
      title: "Two Sum",
      module_name: "ArrayHashingExamples",
      method_name: "two_sum",
      time_complexity: "O(n)",
      space_complexity: "O(n)",
      difficulty: "Easy",
      patterns: ["Hash Map", "Array"],
      description: "Given an array of integers and a target, return the indices of two numbers that add up to the target.",
      examples: ["nums = [2,7,11,15], target = 9 → [0,1]"],
      leetcode_url: "https://leetcode.com/problems/two-sum/",
      complexity_explanations: {
        time: {
          why: "Single pass through the array",
          detailed: "We visit each element exactly once in the loop. For each element, hash lookup and insertion are O(1) operations.",
          example: "Array of 1000 elements = ~1000 operations"
        },
        space: {
          why: "Hash map stores up to n elements",
          detailed: "In the worst case, we might store almost every element in the hash map before finding the solution.",
          example: "Array [1,2,3,4] with target 7 stores 3 elements in hash"
        }
      }
    ),
    
    Problem.new(
      id: :contains_duplicate,
      title: "Contains Duplicate",
      module_name: "ArrayHashingExamples", 
      method_name: "contains_duplicate",
      time_complexity: "O(n)",
      space_complexity: "O(n)",
      difficulty: "Easy",
      patterns: ["Hash Set", "Array"],
      description: "Returns true if the input array has any duplicates, false otherwise.",
      examples: ["[1,2,3,1] → true", "[1,2,3,4] → false"],
      leetcode_url: "https://leetcode.com/problems/contains-duplicate/"
    ),

    Problem.new(
      id: :group_anagrams,
      title: "Group Anagrams",
      module_name: "ArrayHashingExamples",
      method_name: "group_anagrams",
      time_complexity: "O(n * k log k)",
      space_complexity: "O(n * k)",
      difficulty: "Medium",
      patterns: ["Hash Map", "String", "Sorting"],
      description: "Groups words that are anagrams of each other.",
      examples: ['["eat","tea","tan","ate","nat","bat"] → [["eat","tea","ate"],["tan","nat"],["bat"]]'],
      leetcode_url: "https://leetcode.com/problems/group-anagrams/"
    ),

    Problem.new(
      id: :top_k_frequent,
      title: "Top K Frequent Elements",
      module_name: "ArrayHashingExamples",
      method_name: "top_k_frequent", 
      time_complexity: "O(n log n)",
      space_complexity: "O(n)",
      difficulty: "Medium",
      patterns: ["Hash Map", "Sorting", "Heap"],
      description: "Returns the k most frequent elements in the array.",
      examples: ["[1,1,1,2,2,3], k=2 → [1,2]"],
      leetcode_url: "https://leetcode.com/problems/top-k-frequent-elements/"
    ),

    Problem.new(
      id: :product_except_self,
      title: "Product of Array Except Self",
      module_name: "ArrayHashingExamples",
      method_name: "product_except_self",
      time_complexity: "O(n)",
      space_complexity: "O(1)",
      difficulty: "Medium", 
      patterns: ["Array", "Prefix Sum"],
      description: "Returns a new array such that each index has the product of all elements except itself.",
      examples: ["[1,2,3,4] → [24,12,8,6]"],
      leetcode_url: "https://leetcode.com/problems/product-of-array-except-self/"
    ),

    # Binary Search & Sorting Problems  
    Problem.new(
      id: :binary_search,
      title: "Binary Search",
      module_name: "BinarySearchAndSorting",
      method_name: "self.binary_search",
      time_complexity: "O(log n)",
      space_complexity: "O(1)",
      difficulty: "Easy",
      patterns: ["Binary Search"],
      description: "Search in sorted array of integers and return index if target is found.",
      examples: ["nums = [-1,0,3,5,9,12], target = 9 → 4"],
      leetcode_url: "https://leetcode.com/problems/binary-search/",
      complexity_explanations: {
        time: {
          why: "We halve the search space each iteration",
          detailed: "Each comparison eliminates half of the remaining elements. We can eliminate at most log₂(n) halves.",
          example: "Array of 1000 elements needs max 10 comparisons (2¹⁰ = 1024)"
        },
        space: {
          why: "Only using a few variables",
          detailed: "We only store left, right, and mid pointers - constant space regardless of input size.",
          example: "Same memory usage for array of 10 or 10,000 elements"
        }
      }
    ),

    Problem.new(
      id: :search_range,
      title: "Find First and Last Position",
      module_name: "BinarySearchAndSorting", 
      method_name: "self.search_range",
      time_complexity: "O(log n)",
      space_complexity: "O(1)",
      difficulty: "Medium",
      patterns: ["Binary Search", "Two Pointers"],
      description: "Find the starting and ending position of a given target value.",
      examples: ["nums = [5,7,7,8,8,10], target = 8 → [3,4]"],
      leetcode_url: "https://leetcode.com/problems/find-first-and-last-position-of-element-in-sorted-array/"
    ),

    Problem.new(
      id: :merge_sort,
      title: "Merge Sort",
      module_name: "BinarySearchAndSorting",
      method_name: "self.merge_sort", 
      time_complexity: "O(n log n)",
      space_complexity: "O(n)",
      difficulty: "Medium",
      patterns: ["Divide and Conquer", "Sorting"],
      description: "Sort an array using Merge Sort algorithm.",
      examples: ["[5,2,3,1] → [1,2,3,5]"],
      leetcode_url: "https://leetcode.com/problems/sort-an-array/"
    ),

    # Two Pointers & Sliding Window
    Problem.new(
      id: :valid_palindrome,
      title: "Valid Palindrome", 
      module_name: "PointerAndSlidingWindow",
      method_name: "valid_palindrome",
      time_complexity: "O(n)",
      space_complexity: "O(1)",
      difficulty: "Easy",
      patterns: ["Two Pointers", "String"],
      description: "Determine if string is a palindrome, ignoring non-alphanumeric characters and case.",
      examples: ['"A man, a plan, a canal: Panama" → true'],
      leetcode_url: "https://leetcode.com/problems/valid-palindrome/"
    ),

    Problem.new(
      id: :two_sum_sorted,
      title: "Two Sum II - Input Array Is Sorted",
      module_name: "PointerAndSlidingWindow",
      method_name: "two_sum_sorted",
      time_complexity: "O(n)",
      space_complexity: "O(1)", 
      difficulty: "Medium",
      patterns: ["Two Pointers", "Array"],
      description: "Find two numbers in sorted array that add up to target. Return 1-indexed positions.",
      examples: ["[2,7,11,15], target=9 → [1,2]"],
      leetcode_url: "https://leetcode.com/problems/two-sum-ii-input-array-is-sorted/"
    ),

    Problem.new(
      id: :max_profit,
      title: "Best Time to Buy and Sell Stock",
      module_name: "PointerAndSlidingWindow", 
      method_name: "max_profit",
      time_complexity: "O(n)",
      space_complexity: "O(1)",
      difficulty: "Easy",
      patterns: ["Two Pointers", "Greedy"],
      description: "Find maximum profit from buying and selling stock once.",
      examples: ["[7,1,5,3,6,4] → 5 (buy at 1, sell at 6)"],
      leetcode_url: "https://leetcode.com/problems/best-time-to-buy-and-sell-stock/"
    ),

    Problem.new(
      id: :longest_substring_no_repeat,
      title: "Longest Substring Without Repeating Characters",
      module_name: "PointerAndSlidingWindow",
      method_name: "length_of_longest_substring",
      time_complexity: "O(n)",
      space_complexity: "O(k)",
      difficulty: "Medium", 
      patterns: ["Sliding Window", "Hash Map"],
      description: "Find the length of the longest substring without repeating characters.",
      examples: ['"abcabcbb" → 3 ("abc")'],
      leetcode_url: "https://leetcode.com/problems/longest-substring-without-repeating-characters/"
    ),

    Problem.new(
      id: :trap,
      title: "Trapping Rain Water",
      module_name: "PointerAndSlidingWindow",
      method_name: "trap",
      time_complexity: "O(n)",
      space_complexity: "O(1)",
      difficulty: "Hard",
      patterns: ["Two Pointers", "Array"],
      description: "Calculate how much water can be trapped after raining given elevation heights.",
      examples: ["[0,1,0,2,1,0,1,3,2,1,2,1] → 6", "[3,0,2,0,4] → 7"],
      leetcode_url: "https://leetcode.com/problems/trapping-rain-water/",
      complexity_explanations: {
        time: {
          why: "Single pass with two pointers moving towards center",
          detailed: "We visit each element exactly once. Each position is processed when either left or right pointer reaches it.",
          example: "Array of 12 elements needs exactly 12 operations (6 from each pointer)"
        },
        space: {
          why: "Only using a few variables regardless of input size",
          detailed: "We only store left_max, right_max, and two pointers - constant space that doesn't grow with input.",
          example: "Same memory usage for array of 10 or 10,000 elements"
        }
      }
    ),

    # Stack & Queue Problems
    Problem.new(
      id: :valid_parentheses,
      title: "Valid Parentheses",
      module_name: "StackQueueProblems",
      method_name: "valid_parentheses",
      time_complexity: "O(n)",
      space_complexity: "O(n)",
      difficulty: "Easy",
      patterns: ["Stack"],
      description: "Determine if the input string of brackets is valid.",
      examples: ['"()[]{}" → true', '"(]" → false'],
      leetcode_url: "https://leetcode.com/problems/valid-parentheses/"
    ),

    Problem.new(
      id: :daily_temperatures,
      title: "Daily Temperatures",
      module_name: "StackQueueProblems",
      method_name: "daily_temperatures",
      time_complexity: "O(n)",
      space_complexity: "O(n)",
      difficulty: "Medium",
      patterns: ["Stack", "Monotonic Stack"],
      description: "For each day, return the number of days to wait for a warmer temperature.",
      examples: ["[73,74,75,71,69,72,76,73] → [1,1,4,2,1,1,0,0]"],
      leetcode_url: "https://leetcode.com/problems/daily-temperatures/"
    ),

    # Trees & Recursion
    Problem.new(
      id: :max_depth,
      title: "Maximum Depth of Binary Tree",
      module_name: "TreesAndRecursion",
      method_name: "self.max_depth",
      time_complexity: "O(n)",
      space_complexity: "O(h)",
      difficulty: "Easy",
      patterns: ["Tree", "DFS", "Recursion"],
      description: "Return the maximum depth of the binary tree.",
      examples: ["[3,9,20,null,null,15,7] → 3"],
      leetcode_url: "https://leetcode.com/problems/maximum-depth-of-binary-tree/"
    ),

    Problem.new(
      id: :is_same_tree,
      title: "Same Tree",
      module_name: "TreesAndRecursion",
      method_name: "self.is_same_tree",
      time_complexity: "O(n)",
      space_complexity: "O(h)",
      difficulty: "Easy",
      patterns: ["Tree", "DFS", "Recursion"],
      description: "Check if two binary trees are the same.",
      examples: ["p = [1,2,3], q = [1,2,3] → true"],
      leetcode_url: "https://leetcode.com/problems/same-tree/"
    ),

    Problem.new(
      id: :level_order,
      title: "Binary Tree Level Order Traversal",
      module_name: "TreesAndRecursion", 
      method_name: "self.level_order",
      time_complexity: "O(n)",
      space_complexity: "O(n)",
      difficulty: "Medium",
      patterns: ["Tree", "BFS", "Queue"],
      description: "Return the level order traversal of a binary tree.",
      examples: ["[3,9,20,null,null,15,7] → [[3],[9,20],[15,7]]"],
      leetcode_url: "https://leetcode.com/problems/binary-tree-level-order-traversal/"
    ),

    # Graphs & Traversal
    Problem.new(
      id: :count_components,
      title: "Number of Connected Components",
      module_name: "GraphsAndTraversal",
      method_name: "count_components",
      time_complexity: "O(V + E)",
      space_complexity: "O(V)",
      difficulty: "Medium",
      patterns: ["Graph", "DFS", "Union Find"],
      description: "Count connected components using DFS traversal.",
      examples: ["n=5, edges=[[0,1],[1,2],[3,4]] → 2"],
      leetcode_url: "https://leetcode.com/problems/number-of-connected-components-in-an-undirected-graph/"
    ),

    Problem.new(
      id: :bfs_shortest_paths,
      title: "Shortest Path in Unweighted Graph",
      module_name: "GraphsAndTraversal",
      method_name: "bfs_shortest_paths",
      time_complexity: "O(V + E)",
      space_complexity: "O(V)",
      difficulty: "Medium",
      patterns: ["Graph", "BFS", "Shortest Path"],
      description: "Find shortest distances from starting node using BFS.",
      examples: ["edges=[[0,1],[1,2],[2,3]], start=0 → {0=>0, 1=>1, 2=>2, 3=>3}"],
      leetcode_url: "https://leetcode.com/problems/shortest-path-in-binary-matrix/"
    ),

    # Dynamic Programming
    Problem.new(
      id: :climbing_stairs,
      title: "Climbing Stairs",
      module_name: "DynamicProgramming",
      method_name: "climbing_stairs",
      time_complexity: "O(n)",
      space_complexity: "O(1)",
      difficulty: "Easy",
      patterns: ["Dynamic Programming", "Fibonacci"],
      description: "Count distinct ways to climb n stairs (1 or 2 steps at a time).",
      examples: ["n = 3 → 3 (1+1+1, 1+2, 2+1)"],
      leetcode_url: "https://leetcode.com/problems/climbing-stairs/",
      complexity_explanations: {
        time: {
          why: "We calculate each step once from 2 to n",
          detailed: "Instead of naive recursion (exponential), we use bottom-up DP to compute each step exactly once.",
          example: "For n=50, we do 48 iterations instead of 2^50 recursive calls"
        },
        space: {
          why: "Only storing the last two values",
          detailed: "We optimize space by only keeping prev2 and prev1 instead of an entire DP array.",
          example: "Uses same memory for n=10 or n=10,000"
        }
      }
    ),

    Problem.new(
      id: :house_robber,
      title: "House Robber",
      module_name: "DynamicProgramming",
      method_name: "house_robber",
      time_complexity: "O(n)",
      space_complexity: "O(1)",
      difficulty: "Medium",
      patterns: ["Dynamic Programming", "Array"],
      description: "Rob houses in a line, but can't rob adjacent houses. Find maximum money.",
      examples: ["[2,7,9,3,1] → 12 (rob houses 0,2,4)"],
      leetcode_url: "https://leetcode.com/problems/house-robber/"
    ),

    Problem.new(
      id: :coin_change,
      title: "Coin Change",
      module_name: "DynamicProgramming",
      method_name: "coin_change",
      time_complexity: "O(amount × coins)",
      space_complexity: "O(amount)",
      difficulty: "Medium",
      patterns: ["Dynamic Programming", "Knapsack"],
      description: "Find minimum number of coins needed to make the amount.",
      examples: ["coins=[1,3,4], amount=6 → 2 (3+3)"],
      leetcode_url: "https://leetcode.com/problems/coin-change/"
    ),

    Problem.new(
      id: :longest_increasing_subsequence,
      title: "Longest Increasing Subsequence",
      module_name: "DynamicProgramming",
      method_name: "longest_increasing_subsequence",
      time_complexity: "O(n²)",
      space_complexity: "O(n)",
      difficulty: "Hard",
      patterns: ["Dynamic Programming", "LIS"],
      description: "Find the length of the longest strictly increasing subsequence.",
      examples: ["[10,9,2,5,3,7,101,18] → 4"],
      leetcode_url: "https://leetcode.com/problems/longest-increasing-subsequence/"
    ),

    # Real World Applications  
    Problem.new(
      id: :distribute_payroll,
      title: "Payroll Distribution",
      module_name: "RealWorldApplications",
      method_name: "distribute_payroll",
      time_complexity: "O(n log n)",
      space_complexity: "O(n)",
      difficulty: "Hard",
      patterns: ["Math", "Proportional Allocation", "Greedy"],
      description: "Distribute payroll funds proportionally when insufficient, handling remainders fairly.",
      examples: ["amount=30, {a:10,b:5,c:10,d:8} → {a:9,b:5,c:9,d:7}"],
      leetcode_url: nil
    )
  ].freeze

  def self.all
    PROBLEMS
  end

  def self.by_category
    PROBLEMS.group_by(&:category)
  end

  def self.find(id)
    PROBLEMS.find { |p| p.id.to_s == id.to_s }
  end

  def self.categories
    PROBLEMS.map(&:category).uniq.sort
  end

  def self.search(query)
    return PROBLEMS if query.blank?
    
    query = query.downcase
    PROBLEMS.select do |problem|
      problem.title.downcase.include?(query) ||
      problem.description.downcase.include?(query) ||
      problem.patterns.any? { |p| p.downcase.include?(query) }
    end
  end

  def self.by_pattern
    pattern_groups = {}
    PROBLEMS.each do |problem|
      problem.patterns.each do |pattern|
        pattern_groups[pattern] ||= []
        pattern_groups[pattern] << problem
      end
    end
    pattern_groups.sort_by { |pattern, problems| [-problems.count, pattern] }.to_h
  end

  def self.find_by_pattern(pattern)
    return [] if pattern.blank?
    
    PROBLEMS.select do |problem|
      problem.patterns.any? { |p| p.downcase == pattern.downcase }
    end
  end

  def self.all_patterns
    PROBLEMS.flat_map(&:patterns).uniq.sort
  end

  def self.pattern_counts
    PROBLEMS.flat_map(&:patterns).tally.sort_by { |pattern, count| [-count, pattern] }.to_h
  end
end