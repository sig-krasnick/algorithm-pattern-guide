# day1_array_hashing_examples.rb

module 1ArrayHashingExamples
  # 1. Two Sum
  def self.two_sum(nums, target)
    hash = {}
    nums.each_with_index do |num, i|
      complement = target - num
      return [hash[complement], i] if hash.key?(complement)
      hash[num] = i
    end
  end

  # 2. Contains Duplicate
  def self.contains_duplicate(nums)
    seen = Set.new
    nums.each do |num|
      return true if seen.include?(num)
      seen.add(num)
    end
    false
  end

  # 3. Group Anagrams
  def self.group_anagrams(strs)
    groups = Hash.new { |h, k| h[k] = [] }
    strs.each do |s|
      key = s.chars.sort.join
      groups[key] << s
    end
    groups.values
  end

  # 4. Top K Frequent Elements (simplified)
  def self.top_k_frequent(nums, k)
    freq = Hash.new(0)
    nums.each { |num| freq[num] += 1 }
    sorted = freq.sort_by { |_, count| -count }
    sorted.first(k).map { |pair| pair[0] }
  end

  # 5. Product of Array Except Self (prefix/suffix method)
  def self.product_except_self(nums)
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

  # Optional: alternate version with zero-handling using division
  def self.product_except_self_with_division(nums)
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
end

