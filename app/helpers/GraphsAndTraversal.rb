# ============================
# Module: GraphsAndTraversal
#
# This module includes foundational graph traversal algorithms used in LeetCode and interviews:
# - DFS to count connected components
# - BFS to compute shortest paths
# - Union Find to detect cycles
#
# Each method supports graphs with either:
# - Integer node labels (0 to n-1)
# - String node labels ('A', 'B', etc.)
#
# ============================

module GraphsAndTraversal
  module_function

  # ----------------------------------------
  # 1. Count Connected Components using DFS
  #
  # Input:
  #   n: number of nodes (ignored for letter-labeled graphs)
  #   edges: array of edges [u, v]
  # Output:
  #   Integer — number of connected components
  #
  # Time Complexity: O(N + E)
  # Space Complexity: O(N)
  # Example: count_components(nil, [['A', 'B'], ['A', 'C'], ['D', 'E']])
  # Output: 2 (components: {A, B, C}, {D, E})
  # ----------------------------------------
  def count_components(n_or_nil, edges)
    is_letters = edges.flatten.any? { |v| v.is_a?(String) }

    graph = Hash.new { |h, k| h[k] = [] }
    edges.each { |u, v| graph[u] << v; graph[v] << u }

    visited = {}
    count = 0

    dfs = lambda do |node|
      return if visited[node]
      puts "Visiting #{node}"
      visited[node] = true
      graph[node].each { |neighbor| dfs.call(neighbor) }
    end

    nodes = is_letters ? graph.keys : (0...n_or_nil).to_a

    nodes.each do |node|
      next if visited[node]
      puts "Starting DFS at #{node} (new component)"
      dfs.call(node)
      count += 1
    end

    puts "Total connected components: #{count}"
    count
  end

  # ----------------------------------------
  # 2. Shortest Distance using BFS
  #
  # Input:
  #   edges: array of [u, v] pairs
  #   start: starting node (integer or string)
  # Output:
  #   Hash of distances from start to each reachable node
  #
  # Time Complexity: O(N + E)
  # Space Complexity: O(N)
  # Example: bfs_shortest_paths([[0, 1], [1, 2], [2, 3]], 0)
  # Output: {0 => 0, 1 => 1, 2 => 2, 3 => 3}
  # Example: bfs_shortest_paths([['A', 'B'], ['B', 'C'], ['C', 'D']], 'A')
  # Output: {A => 0, B => 1, C => 2, D => 3}
  # ----------------------------------------
  def bfs_shortest_paths(edges, start)
    graph = Hash.new { |h, k| h[k] = [] }
    edges.each { |u, v| graph[u] << v; graph[v] << u }

    distances = Hash.new(-1)
    distances[start] = 0
    queue = [start]

    until queue.empty?
      current = queue.shift
      puts "Visiting #{current}, distance: #{distances[current]}"
      graph[current].each do |neighbor|
        next if distances[neighbor] != -1
        distances[neighbor] = distances[current] + 1
        queue << neighbor
      end
    end

    puts "Final distances from #{start}:"
    distances.each { |node, dist| puts "#{node}: #{dist}" }
    distances
  end

  # ----------------------------------------
  # 3. Detect Cycles using Union Find (Disjoint Set)
  #
  # Input:
  #   edges: array of [u, v] pairs (integers or strings)
  # Output:
  #   Boolean — true if a cycle is detected, false otherwise
  #
  # Time Complexity: O(E * α(N)), where α is the inverse Ackermann function
  # Space Complexity: O(N)
  # Example: has_cycle_union_find([[0, 1], [1, 2], [2, 0]])
  # Output: true (cycle exists)
  # Example: has_cycle_union_find([['A', 'B'], ['B', 'C'], ['C', 'A']])
  # Output: true (cycle exists)
  # ----------------------------------------
  def has_cycle_union_find(edges)
    parent = {}

    find = lambda do |x|
      parent[x] ||= x
      parent[x] = find.call(parent[x]) if parent[x] != x
      parent[x]
    end

    edges.each do |u, v|
      root_u = find.call(u)
      root_v = find.call(v)

      puts "Checking edge #{u}-#{v} (roots: #{root_u}, #{root_v})"

      if root_u == root_v
        puts "Cycle detected when adding edge #{u}-#{v}"
        return true
      end

      parent[root_u] = root_v
    end

    puts "No cycles found"
    false
  end
end
