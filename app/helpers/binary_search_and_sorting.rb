module BinarySearchAndSorting
  # 1. Binary Search: Search in Sorted Array
  # Problem Statement:
  # Given a sorted array of integers and a target value, return the index if the target is found.
  # Otherwise, return -1.
  # Input: nums = [-1,0,3,5,9,12], target = 9
  # Output: 4
  # Time Complexity: O(log n)
  def self.binary_search(nums, target)
    left, right = 0, nums.size - 1

    while left <= right
      mid = left + (right - left) / 2
      puts "Debug: left=#{left}, right=#{right}, mid=#{mid}, nums[mid]=#{nums[mid]}"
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

  # 2. Binary Search Variant: Find First and Last Position of Element
  # Problem Statement:
  # Find the starting and ending position of a given target value.
  # Input: nums = [5,7,7,8,8,10], target = 8
  # Output: [3,4]
  # Time Complexity: O(log n)
  def self.search_range(nums, target)
    def find_bound(nums, target, is_first)
      left, right = 0, nums.size - 1
      bound = -1
      while left <= right
        mid = left + (right - left) / 2
        puts "Debug: left=#{left}, right=#{right}, mid=#{mid}, nums[mid]=#{nums[mid]}, is_first=#{is_first}"
        if nums[mid] == target
          bound = mid
          if is_first
            right = mid - 1
          else
            left = mid + 1
          end
        elsif nums[mid] < target
          left = mid + 1
        else
          right = mid - 1
        end
      end
      bound
    end

    [ find_bound(nums, target, true), find_bound(nums, target, false) ]
  end

  # 3. Sorting: Merge Sort
  # Problem Statement:
  # Sort an array using Merge Sort algorithm.
  # Input: [5,2,3,1]
  # Output: [1,2,3,5]
  # Time Complexity: O(n log n)
  def self.merge_sort(arr)
    return arr if arr.size <= 1

    mid = arr.size / 2
    left = merge_sort(arr[0...mid])
    right = merge_sort(arr[mid..-1])

    merge(left, right)
  end

  def self.merge(left, right)
    result = []
    i = j = 0

    while i < left.size && j < right.size
      if left[i] <= right[j]
        result << left[i]
        i += 1
      else
        result << right[j]
        j += 1
      end
    end

    result.concat(left[i..-1]) if i < left.size
    result.concat(right[j..-1]) if j < right.size

    puts "Debug: Merging left=#{left} right=#{right} => result=#{result}"
    result
  end

  # 4. Sorting: Quick Sort
  # Problem Statement:
  # Sort an array using Quick Sort algorithm.
  # Input: [5,2,3,1]
  # Output: [1,2,3,5]
  # Time Complexity: Average O(n log n), Worst-case O(n^2)
  def self.quick_sort(arr)
    return arr if arr.size <= 1

    pivot = arr.sample
    left = arr.select { |x| x < pivot }
    middle = arr.select { |x| x == pivot }
    right = arr.select { |x| x > pivot }

    puts "Debug: pivot=#{pivot}, left=#{left}, middle=#{middle}, right=#{right}"

    quick_sort(left) + middle + quick_sort(right)
  end

  # 5. Binary Search on Answer: Search Insert Position
  # Problem Statement:
  # Given a sorted array and a target value, return the index if found. If not, return the index where it would be inserted.
  # Input: nums = [1,3,5,6], target = 5
  # Output: 2
  # Time Complexity: O(log n)
  def self.search_insert(nums, target)
    left, right = 0, nums.size - 1

    while left <= right
      mid = left + (right - left) / 2
      puts "Debug: left=#{left}, right=#{right}, mid=#{mid}, nums[mid]=#{nums[mid]}"

      if nums[mid] == target
        return mid
      elsif nums[mid] < target
        left = mid + 1
      else
        right = mid - 1
      end
    end

    left
  end
end
