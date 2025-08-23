# day1_array_hashing_examples.rb
#
# require_relative 'day1_array_hashing_examples'
# include ArrayHashingExamples

# puts two_sum([2, 7, 11, 15], 9).inspect
# puts contains_duplicate([1, 2, 3, 1])        # => true
# puts group_anagrams(["eat", "tea", "tan", "ate", "nat", "bat"]).inspect
# puts top_k_frequent([1,1,1,2,2,3], 2).inspect
# puts product_except_self([1, 2, 3, 4]).inspect
# puts product_except_self_with_division([2, 3, 0, 5]).inspect

# Method	              Time Complexity
# two_sum	                  O(n)
# contains_duplicate	      O(n)
# group_anagrams	          O(n * k log k)
# top_k_frequent	          O(n log n)
# product_except_self	      O(n)
# product_except_self	      O(n)
#         _with_division
require "set"

module ArrayHashingExamples
  # 🧮 1. Two Sum
  # Given an array of integers and a target, return the indices of two numbers that add up to the target.
  # Uses a hash map to store complements for quick lookup.
  #
  # Time Complexity: O(n)
  # Why: One pass through nums with constant-time hash lookups.
  def two_sum(nums, target)
    hash = {}
    nums.each_with_index do |num, i|
      complement = target - num
      return [ hash[complement], i ] if hash.key?(complement)
      hash[num] = i
    end
    []  # no solution
  end
  module_function :two_sum

  # 🔁 2. Contains Duplicate
  # Returns true if the input array has any duplicates, false otherwise.
  # Uses a Set to keep track of seen elements.
  # Time Complexity: O(n)
  # Why: Single pass through the array while checking and adding to a Set.
  def contains_duplicate(nums)
    seen = Set.new
    nums.each do |num|
      return true if seen.include?(num)
      seen.add(num)
    end
    false
  end
  module_function :contains_duplicate

  # 🔤 3. Group Anagrams
  # Groups words that are anagrams of each other.
  # Sorts the characters in each word and uses that sorted string as the hash key.
  # Time Complexity: O(n * k log k)
  # Where:
  # n = number of strings
  # k = average length of a string
  # Why: Each word is sorted (which takes O(k log k)), and we do that for each of the n words.
  def group_anagrams(strs)
    groups = Hash.new { |h, k| h[k] = [] }
    strs.each do |s|
      key = s.chars.sort.join
      groups[key] << s
    end
    groups.values
  end
  module_function :group_anagrams

  # Problem Statement:
  #
  # Given an array of strings 'words', group the anagrams together.
  # Two strings are anagrams if they contain the same characters in different orders.
  # Return a list of groups, where each group contains strings that are anagrams of each other.
  #
  ## Example:
  # Input:  ["eat", "tea", "tan", "ate", "nat", "bat"]
  # Output: [["eat", "tea", "ate"], ["tan", "nat"], ["bat"]]
  #
  # This method uses a character counting approach for better performance.
  # - n = number of words
  # - k = average length of each word
  #
  # Per word:
  # - Character counting takes O(k)
  # - Creating/using the array as a hash key takes O(k) (in Ruby, array hashing depends on contents)
  # - Hash insert is O(1) on average
  #
  # Therefore, total time complexity = O(n × k)

  # Reasoning:
  # - We must visit each character in every word to correctly group anagrams.
  # - Using counting avoids sorting (O(k log k)), making this method faster especially for longer words.

  def better_group_anagrams(words)
    groups = Hash.new { |h, k| h[k] = [] }

    words.each do |word|
      # Create a 26-length array for 'a' to 'z'
      count = Array.new(26, 0)
      word.each_char { |c| count[c.ord - 'a'.ord] += 1 }
      groups[count] << word
    end

    groups.values
  end
  module_function :better_group_anagrams


  # 🔝 4. Top K Frequent Elements
  # Returns the k most frequent elements in the array.
  # Builds a frequency hash, sorts it in descending order, and returns the top k keys.
  # Time Complexity: O(n log n)
  # Why:
  #  Building frequency hash: O(n)
  #   Sorting the hash: O(n log n)
  #   Extracting top k: **O(k)` but dominated by the sort.
  def top_k_frequent(nums, k)
    freq = nums.tally
     freq.sort_by { |_, count| -count }.map(&:first).take(k)
  end
  module_function :top_k_frequent

  # ✖️ 5. Product of Array Except Self (prefix/suffix method)
  # Returns a new array such that each index has the product of all elements except itself.
  # Does not use division — builds prefix and suffix products in two passes.
  #
  # Time Complexity: O(n)
  # # Why: Two passes through the array — one forward, one backward — both linear.
  def product_except_self(nums)
    n = nums.length
    res = Array.new(n, 1)

    prefix = 1
    (0...n).each do |i|
      res[i] = prefix
      prefix *= nums[i]
    end

    suffix = 1
    (n - 1).downto(0) do |i|
      res[i] *= suffix
      suffix *= nums[i]
    end

    res
  end
  module_function :product_except_self

  # ⚠️ 6. Product of Array Except Self (alternate: with division and zero handling)
  # Returns the same result as above but uses division.
  # Handles arrays with 0 or more zeroes explicitly.
  #
  # Time Complexity: O(n)
  # Why: One pass to compute total product and zero count, and another to compute the output.

  def product_except_self_with_division(nums)
    total_product = 1
    zero_count = 0

    nums.each do |num|
      if num == 0
        zero_count += 1
      else
        total_product *= num
      end
    end

    nums.map do |num|
      if zero_count > 1
        0
      elsif zero_count == 1
        num == 0 ? total_product : 0
      else
        total_product / num
      end
    end
  end
  module_function :product_except_self_with_division
end
