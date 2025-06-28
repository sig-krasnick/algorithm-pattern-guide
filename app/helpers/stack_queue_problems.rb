
# frozen_string_literal: true

# 🧱 Day 3: Stack, Queues, and Monotonic Stack
# Each method includes:
# - Problem Statement
# - Example Inputs/Outputs
# - Debug Prints
# - Time Complexity
# - Implemented as module functions

module StackQueueProblems
  module_function

  # 1. Valid Parentheses
  # Problem: Determine if the input string of brackets is valid.
  # Input: "()[]{}", Output: true
  # Input: "(]", Output: false
  # Time Complexity: O(n)
  def valid_parentheses(s)
    stack = []
    map = { ")" => "(", "}" => "{", "]" => "[" }
    s = s.gsub(/[^()\[\]{}]/, "") # remove all non parentheses characters
    s.each_char.with_index do |char, idx|
      if map.values.include?(char)
        stack.push(char)
        puts "Stack after push #{idx}: #{stack.inspect}"
      elsif map.keys.include?(char)
        top = stack.pop
        puts "Stack after pop #{idx}: #{stack.inspect} (popped: #{top})"
        return false if top != map[char]
      end
    end
    stack.empty?
  end

  # 2. Min Stack
  # Problem: Design a stack that supports push, pop, top, and retrieving the minimum element in constant time.
  # Time Complexity: O(1) for all operations
  class MinStack
    def initialize
      @stack = []
      @min_stack = []
    end

    def push(val)
      @stack.push(val)
      min_val = @min_stack.empty? ? val : [ val, @min_stack.last ].min
      @min_stack.push(min_val)
    end

    def pop
      @stack.pop
      @min_stack.pop
    end

    def top
      @stack.last
    end

    def get_min
      @min_stack.last
    end
  end

  # 3. Evaluate Reverse Polish Notation
  # Problem: Evaluate the value of an arithmetic expression in Reverse Polish Notation.
  # Input: ["2", "1", "+", "3", "*"], Output: 9
  # Time Complexity: O(n)
  def eval_rpn(tokens)
    stack = []
    tokens.each_with_index do |token, idx|
      if %w[+ - * /].include?(token)
        b, a = stack.pop, stack.pop
        result = a.send(token, b)
        stack.push(result)
        puts "Step #{idx}: Performed #{a} #{token} #{b} = #{result}"
      else
        stack.push(token.to_i)
        puts "Step #{idx}: Pushed #{token}"
      end
    end
    stack.pop
  end

  # 4. Daily Temperatures
  # Problem: For each day, return the number of days to wait for a warmer temperature.
  # Input: [73,74,75,71,69,72,76,73], Output: [1,1,4,2,1,1,0,0]
  # Time Complexity: O(n)
  def daily_temperatures(temps)
    result = Array.new(temps.size, 0)
    stack = []
    temps.each_with_index do |temp, today|
      while !stack.empty? && temps[stack.last] < temp
        prev_day = stack.pop
        result[prev_day] = today - prev_day
        puts "Found warmer day: #{prev_day} -> #{today} = #{result[prev_day]}"
      end
      stack.push(today)
    end
    result
  end

  # 5. Next Greater Element I
  # Problem: Find the next greater element for elements in nums1 from nums2.
  # Input: nums1 = [4,1,2], nums2 = [1,3,4,2], Output: [-1,3,-1]
  # Time Complexity: O(n)
  def next_greater_element(nums1, nums2)
    stack, map = [], {}
    nums2.each do |num|
      while !stack.empty? && stack.last < num
        popped = stack.pop
        map[popped] = num
        puts "Mapping #{popped} -> #{num}"
      end
      stack.push(num)
    end
    nums1.map { |num| map[num] || -1 }
  end

  # 6. Sliding Window Maximum
  # Problem: Return max in every sliding window of size k
  # Input: [1,3,-1,-3,5,3,6,7], k = 3, Output: [3,3,5,5,6,7]
  # Time Complexity: O(n)
  def max_sliding_window(nums, k)
    return [] if nums.empty?
    result, deque = [], []
    nums.each_with_index do |num, i|
      deque.shift if !deque.empty? && deque.first <= i - k
      while !deque.empty? && nums[deque.last] < num
        deque.pop
      end
      deque.push(i)
      result << nums[deque.first] if i >= k - 1
    end
    result
  end

  # 7. Design Circular Queue (simplified)
  # Time Complexity: O(1) for all operations
  class MyCircularQueue
    def initialize(k)
      @queue = Array.new(k)
      @head = 0
      @tail = 0
      @size = 0
      @capacity = k
    end

    def en_queue(value)
      return false if is_full
      @queue[@tail] = value
      @tail = (@tail + 1) % @capacity
      @size += 1
      true
    end

    def de_queue
      return false if is_empty
      @head = (@head + 1) % @capacity
      @size -= 1
      true
    end

    def front
      return -1 if is_empty
      @queue[@head]
    end

    def rear
      return -1 if is_empty
      @queue[(@tail - 1 + @capacity) % @capacity]
    end

    def is_empty
      @size == 0
    end

    def is_full
      @size == @capacity
    end
  end
end
