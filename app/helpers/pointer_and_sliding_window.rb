module PointerAndSlidingWindow
  module_function

  module_function

  # 🔁 Two Pointers Example
  #
  # Problem: Valid Palindrome
  # Given a string, determine if it is a palindrome, ignoring non-alphanumeric characters and case.
  #
  # Input Examples:
  #   valid_palindrome("A man, a plan, a canal: Panama") => true
  #   valid_palindrome("race a car") => false
  #
  # Time Complexity: O(n), where n is the length of the string.
  def valid_palindrome(s)
    left, right = 0, s.length - 1

    while left < right
      # Skip non-alphanumeric characters on the left
      left += 1 until left >= right || s[left].match?(/[a-zA-Z0-9]/)

      # Skip non-alphanumeric characters on the right
      right -= 1 until left >= right || s[right].match?(/[a-zA-Z0-9]/)

      # Compare lowercase versions of characters
      return false if s[left].downcase != s[right].downcase

      left += 1
      right -= 1
    end

    true
  end

  # 📏 Sliding Window Example
  #
  # Problem: Maximum Average Subarray I
  # Given an array and an integer k, find the subarray of length k with the maximum average.
  #
  # Input Examples:
  #   find_max_average([1, 12, -5, -6, 50, 3], 4) => 12.75
  #   find_max_average([5], 1) => 5.0
  #
  # Time Complexity: O(n), where n is the length of the array.
  def find_max_average(nums, k)
    # Calculate the initial sum of the first window of size k
    window_sum = nums[0...k].sum
    max_sum = window_sum
    puts "Initial window: #{nums[0...k].inspect} → sum = #{window_sum}"

    # Slide the window through the array
    (k...nums.length).each do |i|
      outgoing = nums[i - k]
      incoming = nums[i]
      window_sum += incoming - outgoing
      max_sum = [ max_sum, window_sum ].max

      current_window = nums[(i - k + 1)..i]
      puts "Window #{i - k + 1}-#{i}: #{current_window.inspect}"
      puts "  - Add #{incoming}, Remove #{outgoing}"
      puts "  - Window sum = #{window_sum}"
      puts "  - Max sum so far = #{max_sum}"
    end

    # Return the maximum average
    average = max_sum.to_f / k
    puts "Final max average: #{average}"

    average
  end

  # 📏 Sliding Window (Dynamic Size)
  #
  # Problem: Minimum Size Subarray Sum
  # Given an array of positive integers and a target sum, find the length
  # of the smallest contiguous subarray with sum >= target.
  #
  # Input Examples:
  #   min_subarray_len(7, [2, 3, 1, 2, 4, 3]) => 2   # [4,3]
  #   min_subarray_len(15, [1,2,3,4,5]) => 5         # [1,2,3,4,5]
  #
  # Time Complexity: O(n), where n is the number of elements in the array.
  def min_subarray_len(target, nums)
    left = 0
    sum = 0
    min_len = Float::INFINITY

    nums.each_with_index do |num, right|
      sum += num
      puts "Right = #{right}, Added #{num}, Window Sum = #{sum}"

      while sum >= target
        window_len = right - left + 1
        min_len = [ min_len, window_len ].min

        puts "  - Shrinking window: [#{left}, #{right}] (size #{window_len})"
        puts "  - New min_len = #{min_len}"

        sum -= nums[left]
        puts "  - Removed nums[#{left}] = #{nums[left]}, New Sum = #{sum}"
        left += 1
      end
    end

    result = min_len == Float::INFINITY ? 0 : min_len
    puts "Final Result: #{result}"
    result
  end

  # 🔁 Two Pointers — Two Sum II
  #
  # Problem Statement:
  #   Given a 1-indexed, sorted array of integers numbers that is sorted in non-decreasing order, find two numbers such that they add up to a specific target number.
  #   Return the indices of the two numbers (as an array) such that they add up to the target.
  #
  # Input Examples:
  #   two_sum_sorted([2, 7, 11, 15], 9) => [1, 2]
  #   two_sum_sorted([1, 2, 3, 4, 4, 9, 56, 90], 8) => [4, 5]
  #
  # Time Complexity: O(n), where n is the length of the array
  def two_sum_sorted(numbers, target)
    left = 0
    right = numbers.length - 1

    while left < right
      sum = numbers[left] + numbers[right]
      puts "Checking: numbers[#{left}] + numbers[#{right}] = #{numbers[left]} + #{numbers[right]} = #{sum}"

      if sum == target
        puts "✅ Found it! Returning [#{left + 1}, #{right + 1}]"
        return [ left + 1, right + 1 ]  # 1-based index
      elsif sum < target
        puts "🔼 Sum too small, moving left pointer right"
        left += 1
      else
        puts "🔽 Sum too large, moving right pointer left"
        right -= 1
      end
    end
    puts "❌ No solution found"
    []
  end

  # 🟩 Best Time to Buy and Sell Stock
  #
  # Input Examples:
  #   max_profit([7, 1, 5, 3, 6, 4]) => 5  # Buy at 1, sell at 6
  #   max_profit([7, 6, 4, 3, 1]) => 0     # No profit possible
  #
  # Time Complexity: O(n)
  def max_profit(prices)
    min_price = Float::INFINITY
    max_profit = 0

    prices.each_with_index do |price, i|
      if price < min_price
        min_price = price
        puts "Day #{i}: New min price = #{min_price}"
      else
        profit = price - min_price
        max_profit = [ max_profit, profit ].max
        puts "Day #{i}: Current price = #{price}, Profit if sold = #{profit}, Max Profit = #{max_profit}"
      end
    end

    puts "Final max profit: #{max_profit}"
    max_profit
  end

    # 🟦 Longest Substring Without Repeating Characters
    #
    # Problem Statement:
    # Given a string s, find the length of the longest substring without repeating characters.
    #
    # Input Examples:
    #   length_of_longest_substring("abcabcbb") => 3  # "abc"
    #   length_of_longest_substring("bbbbb") => 1     # "b"
    #
    # Time Complexity: O(n)

    def length_of_longest_substring(s)
      left = 0                         # Start of window
      seen = {}                        # Map of char => last seen index
      max_len = 0                      # Track longest window size

      s.chars.each_with_index do |char, right|
        # If we've seen this char and it's within the current window, shrink from left
        if seen[char] && seen[char] >= left
          puts "⚠️  Duplicate '#{char}' at #{right}, moving left from #{left} to #{seen[char] + 1}"
          left = seen[char] + 1
        end

        seen[char] = right             # Update last seen index
        current_len = right - left + 1
        max_len = [ max_len, current_len ].max

        puts "Window: '#{s[left..right]}' (#{left}-#{right}), Length = #{current_len}, Max = #{max_len}"
      end

      puts "✅ Final max length: #{max_len}"
      max_len
    end

    # 🌧️ Trapping Rain Water - Hard Two Pointer Problem
    #
    # Problem Statement:
    #   Given n non-negative integers representing an elevation map where the width 
    #   of each bar is 1, compute how much water it can trap after raining.
    #
    # Input Examples:
    #   trap([0,1,0,2,1,0,1,3,2,1,2,1]) => 6
    #   trap([3,0,2,0,4]) => 7
    #
    # Algorithm: Two Pointers with Max Heights
    # - Use left and right pointers moving towards center
    # - Track left_max and right_max seen so far
    # - Water trapped at position = min(left_max, right_max) - current_height
    # - Move pointer with smaller max height (bottleneck determines water level)
    #
    # Time Complexity: O(n)
    # Space Complexity: O(1)
    def trap(height)
      return 0 if height.empty? || height.length < 3
      
      left = 0
      right = height.length - 1
      left_max = 0
      right_max = 0
      water_trapped = 0
      
      puts "Starting trap calculation for heights: #{height.inspect}"
      puts "Array length: #{height.length}"
      
      while left < right
        if height[left] < height[right]
          # Process left side (left side is the bottleneck)
          if height[left] >= left_max
            left_max = height[left]
            puts "Left #{left}: New left_max = #{left_max}, no water trapped"
          else
            water = left_max - height[left]
            water_trapped += water
            puts "Left #{left}: height=#{height[left]}, left_max=#{left_max}, water=#{water}, total=#{water_trapped}"
          end
          left += 1
        else
          # Process right side (right side is the bottleneck)
          if height[right] >= right_max
            right_max = height[right]
            puts "Right #{right}: New right_max = #{right_max}, no water trapped"
          else
            water = right_max - height[right]
            water_trapped += water
            puts "Right #{right}: height=#{height[right]}, right_max=#{right_max}, water=#{water}, total=#{water_trapped}"
          end
          right -= 1
        end
        
        puts "  Pointers: left=#{left}, right=#{right}, left_max=#{left_max}, right_max=#{right_max}"
      end
      
      puts "🌧️  Total water trapped: #{water_trapped}"
      water_trapped
    end
    
end
