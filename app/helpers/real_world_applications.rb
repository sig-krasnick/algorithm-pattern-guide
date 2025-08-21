# ============================
# Module: RealWorldApplications
#
# This module includes real-world problems that appear in technical interviews
# and production systems. These problems focus on practical applications rather
# than pure algorithmic challenges:
# - Payroll distribution with proportional allocation
# - Resource allocation and load balancing
# - Rate limiting and quota management
# - Cache eviction policies
# - System design scenarios
#
# Each method includes:
# - Problem statement with real-world context
# - Multiple test cases and edge cases
# - Debug output for understanding the logic
# - Time and space complexity analysis
# ============================

module RealWorldApplications
  module_function

  # ----------------------------------------
  # 1. Payroll Distribution - Proportional Allocation
  #
  # Problem: Gusto has a payroll to distribute. Given the amount of current funds
  # and a hash of recipients, calculate the fair distribution of funds.
  #
  # Rules:
  # - If sufficient funds: pay everyone in full
  # - If insufficient funds: distribute proportionally
  # - Handle remainder fairly using highest fractional parts
  #
  # Examples:
  # amount = 40, recipients = {a: 10, b: 5, c: 10, d: 8}
  # Output: {a: 10, b: 5, c: 10, d: 8} (full payment)
  #
  # amount = 30, recipients = {a: 10, b: 5, c: 10, d: 8}
  # Output: {a: 9, b: 5, c: 9, d: 7} (proportional with remainder distribution)
  #
  # Time Complexity: O(n log n) due to sorting for remainder distribution
  # Space Complexity: O(n)
  # ----------------------------------------
  def distribute_payroll(amount, recipients)
    return {} if recipients.empty? || amount <= 0
    
    total_owed = recipients.values.sum
    puts "Total owed: #{total_owed}, Available funds: #{amount}"
    
    # If we have enough funds, pay everyone in full
    if amount >= total_owed
      puts "Sufficient funds - paying everyone in full"
      return recipients.dup
    end
    
    # Calculate proportional distribution
    result = {}
    distributed = 0
    fractional_parts = []
    
    puts "\nCalculating proportional distribution:"
    recipients.each do |name, owed|
      exact_proportion = (amount * owed) / total_owed.to_f
      base_amount = exact_proportion.floor
      fractional_part = exact_proportion - base_amount
      
      result[name] = base_amount
      distributed += base_amount
      fractional_parts << [name, fractional_part]
      
      puts "#{name}: owed=#{owed}, proportion=#{exact_proportion.round(3)}, base=#{base_amount}, fractional=#{fractional_part.round(3)}"
    end
    
    # Distribute remainder based on highest fractional parts
    remainder = amount - distributed
    puts "\nRemainder to distribute: #{remainder}"
    
    if remainder > 0
      # Sort by fractional part (descending) to give remainder fairly
      fractional_parts.sort_by! { |_, frac| -frac }
      
      puts "Distributing remainder to recipients with highest fractional parts:"
      remainder.times do |i|
        name = fractional_parts[i][0]
        result[name] += 1
        puts "  +1 to #{name} (fractional part: #{fractional_parts[i][1].round(3)})"
      end
    end
    
    puts "\nFinal distribution: #{result}"
    puts "Total distributed: #{result.values.sum}"
    result
  end

  # ----------------------------------------
  # 2. Load Balancer - Round Robin with Weights
  #
  # Problem: Distribute incoming requests across servers based on their capacity.
  # Each server has a weight representing its processing power.
  #
  # Input: servers = {server1: 3, server2: 1, server3: 2}, requests = 12
  # Output: {server1: 6, server2: 2, server3: 4}
  #
  # Time Complexity: O(n + requests)
  # Space Complexity: O(n)
  # ----------------------------------------
  def distribute_load(servers, requests)
    return {} if servers.empty? || requests <= 0
    
    total_weight = servers.values.sum
    result = Hash.new(0)
    
    puts "Servers: #{servers}"
    puts "Total requests: #{requests}, Total weight: #{total_weight}"
    
    # Calculate base distribution
    remaining_requests = requests
    servers.each do |server, weight|
      base_requests = (requests * weight) / total_weight
      result[server] = base_requests
      remaining_requests -= base_requests
      puts "#{server}: weight=#{weight}, base_requests=#{base_requests}"
    end
    
    # Distribute remaining requests using round-robin
    puts "\nDistributing #{remaining_requests} remaining requests:"
    servers.keys.cycle do |server|
      break if remaining_requests == 0
      result[server] += 1
      remaining_requests -= 1
      puts "  +1 request to #{server}"
    end
    
    puts "Final load distribution: #{result}"
    result
  end

  # ----------------------------------------
  # 3. Rate Limiter - Token Bucket Algorithm
  #
  # Problem: Implement a rate limiter that allows a certain number of requests
  # per time window, with burst capacity.
  #
  # Time Complexity: O(1) per request
  # Space Complexity: O(1)
  # ----------------------------------------
  class TokenBucket
    def initialize(capacity, refill_rate)
      @capacity = capacity
      @tokens = capacity
      @refill_rate = refill_rate  # tokens per second
      @last_refill = Time.now
      puts "Token bucket initialized: capacity=#{@capacity}, rate=#{@refill_rate}/sec"
    end
    
    def allow_request(tokens_needed = 1)
      refill_tokens
      
      if @tokens >= tokens_needed
        @tokens -= tokens_needed
        puts "Request allowed: used #{tokens_needed} tokens, #{@tokens} remaining"
        true
      else
        puts "Request denied: need #{tokens_needed} tokens, only #{@tokens} available"
        false
      end
    end
    
    def current_tokens
      refill_tokens
      @tokens
    end
    
    private
    
    def refill_tokens
      now = Time.now
      time_passed = now - @last_refill
      tokens_to_add = (time_passed * @refill_rate).floor
      
      if tokens_to_add > 0
        @tokens = [@tokens + tokens_to_add, @capacity].min
        @last_refill = now
        puts "Refilled #{tokens_to_add} tokens, current: #{@tokens}"
      end
    end
  end

  # ----------------------------------------
  # 4. Cache Eviction - LRU (Least Recently Used)
  #
  # Problem: Implement LRU cache that evicts least recently used items
  # when capacity is exceeded.
  #
  # Time Complexity: O(1) for get/put operations
  # Space Complexity: O(capacity)
  # ----------------------------------------
  class LRUCache
    def initialize(capacity)
      @capacity = capacity
      @cache = {}
      @order = []  # Most recent at end
      puts "LRU Cache initialized with capacity: #{@capacity}"
    end
    
    def get(key)
      if @cache.key?(key)
        # Move to end (most recent)
        @order.delete(key)
        @order.push(key)
        puts "Cache hit: #{key} = #{@cache[key]}"
        @cache[key]
      else
        puts "Cache miss: #{key}"
        nil
      end
    end
    
    def put(key, value)
      if @cache.key?(key)
        # Update existing key
        @cache[key] = value
        @order.delete(key)
        @order.push(key)
        puts "Updated: #{key} = #{value}"
      else
        # Add new key
        if @cache.size >= @capacity
          # Evict least recently used
          lru_key = @order.shift
          @cache.delete(lru_key)
          puts "Evicted LRU: #{lru_key}"
        end
        
        @cache[key] = value
        @order.push(key)
        puts "Added: #{key} = #{value}"
      end
      
      puts "Cache state: #{@cache}, Order: #{@order}"
    end
    
    def size
      @cache.size
    end
  end

  # ----------------------------------------
  # 5. Resource Pool Manager - Connection Pooling
  #
  # Problem: Manage a pool of database connections with max capacity,
  # timeout, and health checking.
  #
  # Time Complexity: O(1) for acquire/release
  # Space Complexity: O(max_connections)
  # ----------------------------------------
  class ResourcePool
    def initialize(max_size, create_resource_proc)
      @max_size = max_size
      @create_resource = create_resource_proc
      @available = []
      @in_use = Set.new
      @created_count = 0
      puts "Resource pool initialized: max_size=#{@max_size}"
    end
    
    def acquire
      if @available.any?
        resource = @available.pop
        @in_use.add(resource)
        puts "Reused resource: #{resource}"
        resource
      elsif @created_count < @max_size
        resource = @create_resource.call
        @in_use.add(resource)
        @created_count += 1
        puts "Created new resource: #{resource}"
        resource
      else
        puts "Pool exhausted: #{@in_use.size}/#{@max_size} in use"
        nil
      end
    end
    
    def release(resource)
      if @in_use.include?(resource)
        @in_use.delete(resource)
        @available.push(resource)
        puts "Released resource: #{resource}"
        true
      else
        puts "Resource not in use: #{resource}"
        false
      end
    end
    
    def stats
      {
        total_created: @created_count,
        in_use: @in_use.size,
        available: @available.size,
        utilization: (@in_use.size.to_f / @max_size * 100).round(1)
      }
    end
  end

  # ----------------------------------------
  # 6. Fair Scheduling - Time Slice Allocation
  #
  # Problem: Allocate CPU time slices fairly among processes based on priority.
  #
  # Input: processes = {P1: 2, P2: 1, P3: 3}, total_time = 100
  # Output: {P1: 33, P2: 17, P3: 50} (proportional to priority)
  #
  # Time Complexity: O(n)
  # Space Complexity: O(n)
  # ----------------------------------------
  def allocate_time_slices(processes, total_time)
    return {} if processes.empty? || total_time <= 0
    
    total_priority = processes.values.sum
    result = {}
    allocated = 0
    
    puts "Processes: #{processes}"
    puts "Total time: #{total_time}, Total priority: #{total_priority}"
    
    # Allocate time proportional to priority
    processes.each do |process, priority|
      time_slice = (total_time * priority) / total_priority
      result[process] = time_slice
      allocated += time_slice
      puts "#{process}: priority=#{priority}, time_slice=#{time_slice}"
    end
    
    # Handle any remaining time due to integer division
    remaining = total_time - allocated
    if remaining > 0
      # Give remaining time to highest priority process
      highest_priority_process = processes.max_by { |_, priority| priority }[0]
      result[highest_priority_process] += remaining
      puts "Remaining #{remaining} time units given to #{highest_priority_process}"
    end
    
    puts "Final allocation: #{result}"
    result
  end

  # ----------------------------------------
  # Test Runner for Quick Experiments
  # ----------------------------------------
  def run_tests
    puts "=== Real-World Applications Examples ===\n"
    
    puts "1. Payroll Distribution Test Cases:"
    
    # Test case 1: Sufficient funds
    puts "\nTest 1 - Sufficient funds:"
    distribute_payroll(40, {a: 10, b: 5, c: 10, d: 8})
    
    # Test case 2: Insufficient funds with remainder
    puts "\nTest 2 - Insufficient funds:"
    distribute_payroll(30, {a: 10, b: 5, c: 10, d: 8})
    
    # Test case 3: Very limited funds
    puts "\nTest 3 - Very limited funds:"
    distribute_payroll(10, {a: 10, b: 5, c: 10, d: 8})
    
    puts "\n" + "="*50
    
    puts "\n2. Load Balancer Test:"
    distribute_load({server1: 3, server2: 1, server3: 2}, 12)
    
    puts "\n" + "="*50
    
    puts "\n3. Time Slice Allocation Test:"
    allocate_time_slices({P1: 2, P2: 1, P3: 3}, 100)
    
    puts "\nAll real-world application tests completed!"
  end
end