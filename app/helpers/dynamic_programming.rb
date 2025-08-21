# ============================
# Module: DynamicProgramming
#
# This module includes foundational dynamic programming problems used in LeetCode and interviews:
# - Basic DP: Fibonacci, Climbing Stairs
# - 1D DP: House Robber, Coin Change
# - 2D DP: Unique Paths, Longest Common Subsequence
# - String DP: Edit Distance, Palindromic Subsequences
# - Array DP: Longest Increasing Subsequence, Maximum Subarray
#
# Each method includes:
# - Problem statement and examples
# - Time and space complexity analysis
# - Debug output for understanding the DP table/memoization
# ============================

module DynamicProgramming
  module_function

  # ----------------------------------------
  # 1. Climbing Stairs - Basic DP Introduction
  #
  # Problem: You're climbing a staircase with n steps. Each time you can climb 1 or 2 steps.
  # How many distinct ways can you climb to the top?
  #
  # Input: n = 3
  # Output: 3 (1+1+1, 1+2, 2+1)
  #
  # Time Complexity: O(n)
  # Space Complexity: O(1)
  # ----------------------------------------
  def climbing_stairs(n)
    return 1 if n <= 1
    
    prev2, prev1 = 1, 1
    
    (2..n).each do |i|
      current = prev1 + prev2
      puts "Step #{i}: ways = #{prev1} + #{prev2} = #{current}"
      prev2, prev1 = prev1, current
    end
    
    puts "Total ways to climb #{n} stairs: #{prev1}"
    prev1
  end

  # ----------------------------------------
  # 2. House Robber - Classic 1D DP
  #
  # Problem: Rob houses in a line, but can't rob adjacent houses.
  # Find maximum money you can rob.
  #
  # Input: [2, 7, 9, 3, 1]
  # Output: 12 (rob houses 0, 2, 4 → 2 + 9 + 1 = 12)
  #
  # Time Complexity: O(n)
  # Space Complexity: O(1)
  # ----------------------------------------
  def house_robber(nums)
    return 0 if nums.empty?
    return nums[0] if nums.length == 1
    
    prev2, prev1 = 0, nums[0]
    puts "House 0: max = #{prev1}"
    
    (1...nums.length).each do |i|
      current = [prev1, prev2 + nums[i]].max
      puts "House #{i}: max(#{prev1}, #{prev2} + #{nums[i]}) = #{current}"
      prev2, prev1 = prev1, current
    end
    
    puts "Maximum money robbed: #{prev1}"
    prev1
  end

  # ----------------------------------------
  # 3. Coin Change - Unbounded Knapsack DP
  #
  # Problem: Given coins of different denominations and amount,
  # find minimum number of coins needed to make the amount.
  #
  # Input: coins = [1, 3, 4], amount = 6
  # Output: 2 (3 + 3 = 6)
  #
  # Time Complexity: O(amount * coins.length)
  # Space Complexity: O(amount)
  # ----------------------------------------
  def coin_change(coins, amount)
    dp = Array.new(amount + 1, Float::INFINITY)
    dp[0] = 0
    
    (1..amount).each do |i|
      coins.each do |coin|
        if coin <= i && dp[i - coin] != Float::INFINITY
          dp[i] = [dp[i], dp[i - coin] + 1].min
          puts "Amount #{i}: using coin #{coin}, min coins = #{dp[i]}"
        end
      end
    end
    
    result = dp[amount] == Float::INFINITY ? -1 : dp[amount]
    puts "Minimum coins for amount #{amount}: #{result}"
    result
  end

  # ----------------------------------------
  # 4. Longest Increasing Subsequence - Classic Array DP
  #
  # Problem: Find the length of the longest strictly increasing subsequence.
  #
  # Input: [10, 9, 2, 5, 3, 7, 101, 18]
  # Output: 4 ([2, 3, 7, 18] or [2, 3, 7, 101])
  #
  # Time Complexity: O(n²)
  # Space Complexity: O(n)
  # ----------------------------------------
  def longest_increasing_subsequence(nums)
    return 0 if nums.empty?
    
    dp = Array.new(nums.length, 1)
    
    (1...nums.length).each do |i|
      (0...i).each do |j|
        if nums[j] < nums[i]
          dp[i] = [dp[i], dp[j] + 1].max
          puts "nums[#{i}]=#{nums[i]} > nums[#{j}]=#{nums[j]}, dp[#{i}] = #{dp[i]}"
        end
      end
    end
    
    result = dp.max
    puts "Longest increasing subsequence length: #{result}"
    puts "DP array: #{dp.inspect}"
    result
  end

  # ----------------------------------------
  # 5. Unique Paths - 2D Grid DP
  #
  # Problem: Find number of unique paths from top-left to bottom-right
  # in an m×n grid (can only move right or down).
  #
  # Input: m = 3, n = 7
  # Output: 28
  #
  # Time Complexity: O(m * n)
  # Space Complexity: O(n) - space optimized
  # ----------------------------------------
  def unique_paths(m, n)
    prev = Array.new(n, 1)
    
    puts "Initial row: #{prev.inspect}"
    
    (1...m).each do |i|
      current = Array.new(n)
      current[0] = 1
      
      (1...n).each do |j|
        current[j] = current[j-1] + prev[j]
      end
      
      puts "Row #{i}: #{current.inspect}"
      prev = current
    end
    
    result = prev[n-1]
    puts "Total unique paths: #{result}"
    result
  end

  # ----------------------------------------
  # 6. Longest Common Subsequence - 2D String DP
  #
  # Problem: Find the length of longest common subsequence between two strings.
  #
  # Input: text1 = "abcde", text2 = "ace"
  # Output: 3 ("ace")
  #
  # Time Complexity: O(m * n)
  # Space Complexity: O(min(m, n)) - space optimized
  # ----------------------------------------
  def longest_common_subsequence(text1, text2)
    m, n = text1.length, text2.length
    prev = Array.new(n + 1, 0)
    
    (1..m).each do |i|
      current = Array.new(n + 1, 0)
      
      (1..n).each do |j|
        if text1[i-1] == text2[j-1]
          current[j] = prev[j-1] + 1
          puts "Match: '#{text1[i-1]}' at (#{i},#{j}), LCS = #{current[j]}"
        else
          current[j] = [current[j-1], prev[j]].max
        end
      end
      
      prev = current
    end
    
    result = prev[n]
    puts "Longest common subsequence length: #{result}"
    result
  end

  # ----------------------------------------
  # 7. Maximum Subarray (Kadane's Algorithm) - Array DP
  #
  # Problem: Find the contiguous subarray with largest sum.
  #
  # Input: [-2, 1, -3, 4, -1, 2, 1, -5, 4]
  # Output: 6 ([4, -1, 2, 1])
  #
  # Time Complexity: O(n)
  # Space Complexity: O(1)
  # ----------------------------------------
  def max_subarray(nums)
    max_ending_here = max_so_far = nums[0]
    
    puts "Start: max_ending_here = #{max_ending_here}, max_so_far = #{max_so_far}"
    
    (1...nums.length).each do |i|
      max_ending_here = [nums[i], max_ending_here + nums[i]].max
      max_so_far = [max_so_far, max_ending_here].max
      
      puts "Index #{i}: num=#{nums[i]}, max_ending_here=#{max_ending_here}, max_so_far=#{max_so_far}"
    end
    
    puts "Maximum subarray sum: #{max_so_far}"
    max_so_far
  end

  # ----------------------------------------
  # 8. Edit Distance (Levenshtein Distance) - 2D String DP
  #
  # Problem: Find minimum operations (insert, delete, replace) 
  # to convert word1 to word2.
  #
  # Input: word1 = "horse", word2 = "ros"
  # Output: 3 (replace 'h'→'r', delete 'r', delete 'e')
  #
  # Time Complexity: O(m * n)
  # Space Complexity: O(n) - space optimized
  # ----------------------------------------
  def edit_distance(word1, word2)
    m, n = word1.length, word2.length
    prev = (0..n).to_a
    
    puts "Initial: #{prev.inspect}"
    
    (1..m).each do |i|
      current = Array.new(n + 1)
      current[0] = i
      
      (1..n).each do |j|
        if word1[i-1] == word2[j-1]
          current[j] = prev[j-1]
          puts "Match '#{word1[i-1]}': no operation needed"
        else
          current[j] = [
            prev[j] + 1,      # delete
            current[j-1] + 1, # insert
            prev[j-1] + 1     # replace
          ].min
          puts "Different '#{word1[i-1]}' vs '#{word2[j-1]}': min operations = #{current[j]}"
        end
      end
      
      prev = current
      puts "Row #{i}: #{prev.inspect}"
    end
    
    result = prev[n]
    puts "Minimum edit distance: #{result}"
    result
  end

  # ----------------------------------------
  # 9. 0/1 Knapsack - Classic DP Problem
  #
  # Problem: Given weights, values, and capacity, find maximum value
  # that can be obtained (each item used at most once).
  #
  # Input: weights = [1, 3, 4, 5], values = [1, 4, 5, 7], capacity = 7
  # Output: 9 (items with weight 3 and 4, values 4 and 5)
  #
  # Time Complexity: O(n * capacity)
  # Space Complexity: O(capacity)
  # ----------------------------------------
  def knapsack_01(weights, values, capacity)
    n = weights.length
    prev = Array.new(capacity + 1, 0)
    
    (0...n).each do |i|
      current = Array.new(capacity + 1, 0)
      
      (1..capacity).each do |w|
        if weights[i] <= w
          current[w] = [prev[w], prev[w - weights[i]] + values[i]].max
          puts "Item #{i} (w=#{weights[i]}, v=#{values[i]}): capacity #{w}, max value = #{current[w]}"
        else
          current[w] = prev[w]
        end
      end
      
      prev = current
    end
    
    result = prev[capacity]
    puts "Maximum knapsack value: #{result}"
    result
  end

  # ----------------------------------------
  # 10. Palindromic Subsequences - String DP
  #
  # Problem: Find the length of longest palindromic subsequence.
  #
  # Input: "bbbab"
  # Output: 4 ("bbbb")
  #
  # Time Complexity: O(n²)
  # Space Complexity: O(n) - space optimized
  # ----------------------------------------
  def longest_palindromic_subsequence(s)
    n = s.length
    prev = Array.new(n, 0)
    
    # Fill diagonal (single characters)
    (0...n).each { |i| prev[i] = 1 }
    
    (n-2).downto(0) do |i|
      current = Array.new(n, 0)
      current[i] = 1
      
      (i+1...n).each do |j|
        if s[i] == s[j]
          current[j] = prev[j-1] + 2
          puts "Match s[#{i}]='#{s[i]}' == s[#{j}]='#{s[j]}': length = #{current[j]}"
        else
          current[j] = [current[j-1], prev[j]].max
        end
      end
      
      prev = current
    end
    
    result = prev[n-1]
    puts "Longest palindromic subsequence length: #{result}"
    result
  end

  # ----------------------------------------
  # Test Runner for Quick Experiments
  # ----------------------------------------
  def run_tests
    puts "=== Dynamic Programming Examples ===\n"
    
    puts "1. Climbing Stairs (n=5):"
    climbing_stairs(5)
    puts
    
    puts "2. House Robber ([2,7,9,3,1]):"
    house_robber([2, 7, 9, 3, 1])
    puts
    
    puts "3. Coin Change (coins=[1,3,4], amount=6):"
    coin_change([1, 3, 4], 6)
    puts
    
    puts "4. Longest Increasing Subsequence ([10,9,2,5,3,7,101,18]):"
    longest_increasing_subsequence([10, 9, 2, 5, 3, 7, 101, 18])
    puts
    
    puts "5. Maximum Subarray ([-2,1,-3,4,-1,2,1,-5,4]):"
    max_subarray([-2, 1, -3, 4, -1, 2, 1, -5, 4])
    puts
    
    puts "All DP tests completed!"
  end
end