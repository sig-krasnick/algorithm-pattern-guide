module Leetcode_Examples
  def is_alien_sorted(words, order)
    alphabet_hash = {}
    order.chars.each_with_index do |letter, index|
      alphabet_hash[letter] = index
    end

    word_positions = words.map do |word|
      word.chars.map { |letter| alphabet_hash[letter] }
    end

    word_positions.each_cons(2) do |first, second|
      return false if (first <=> second) <= 0
    end

    true
  end
  module_function :is_alien_sorted



  # Problem: LeetCode #268 – Easy
  # Given an array nums containing n distinct numbers in the range [0, n], return the only number in the range that is missing from the array.

  # Example:
  # Input: nums = [3, 0, 1]
  # Output: 2
  def missing_number(num_list)
    num_hash = {}
    num_list.each do |num|
      num_hash[num] = true
    end
    min_val = num_list.min
    max_val = num_list.max
    (min_val..max_val).each do |num|
      return num if num_hash[num].nil?
    end
    nil
  end
  module_function :missing_number

  # Binary Search
  # LeetCode #704 – Easy
  # Problem:
  # Given an array of integers nums which is sorted in ascending order, and an integer target, return the index if the target is found. If not, return -1.
  # You must write an algorithm with O(log n) runtime complexity.

  # Example:
  # Input: nums = [-1,0,3,5,9,12], target = 9
  # Output: 4

  def binary_search(nums, target)
    left = 0
    right = nums.length -1
    while left <= right
      mid = (left + right) / 2
      if nums[mid] == target
        return mid
      elsif nums[mid] < target
        left = mid + 1
      else
        right = mid - 1
      end
    end
    -1
  end
  module_function :binary_search

#   Kth Largest Element in an Array
# LeetCode #215 – Medium
# Problem:
# Given an integer array nums and an integer k, return the kth largest element in the array.
# Note that it is the kth largest element in sorted order, not the kth distinct element.

# Example:
# Input: nums = [3,2,1,5,6,4], k = 2
# Output: 5
# 
#nums.each
#
#sorted_num = <nums 0
# (1..nums.length - 1).each do |i|
#  
#
  def find_kth_largest(nums, k)
  end
end
