module ApplicationHelper
  def difficulty_class(difficulty)
    case difficulty.downcase
    when 'easy'
      'bg-green-100 text-green-800'
    when 'medium'
      'bg-yellow-100 text-yellow-800'
    when 'hard'
      'bg-red-100 text-red-800'
    else
      'bg-gray-100 text-gray-800'
    end
  end
  
  def complexity_with_tooltip(complexity_value, explanation, css_class = "")
    return content_tag(:code, complexity_value, class: "#{css_class} px-2 py-1 rounded text-sm font-mono") unless explanation
    
    tooltip_content = content_tag(:div, class: "tooltip-content") do
      content = content_tag(:div, "Why #{complexity_value}?", class: "tooltip-title")
      content += content_tag(:div, explanation[:why])
      if explanation[:detailed]
        content += content_tag(:div, explanation[:detailed], class: "mt-2")
      end
      if explanation[:example]
        content += content_tag(:div, "Example: #{explanation[:example]}", class: "tooltip-example")
      end
      content
    end
    
    help_icon = content_tag(:span, "?", class: "complexity-help-icon text-xs bg-gray-300 text-gray-700 rounded-full w-4 h-4 inline-flex items-center justify-center")
    
    content_tag(:div, class: "complexity-tooltip inline-block") do
      content_tag(:code, complexity_value, class: "#{css_class} px-2 py-1 rounded text-sm font-mono") + 
      help_icon + 
      tooltip_content
    end
  end
  
  def pattern_description(pattern)
    descriptions = {
      "Hash Map" => "Use hash tables for O(1) lookups and frequency counting. Great for key-value relationships.",
      "Array" => "Fundamental data structure problems involving indexing, iteration, and manipulation.",
      "Two Pointers" => "Use two pointers moving towards each other or in the same direction to solve in O(n) time.",
      "Binary Search" => "Divide and conquer on sorted data to achieve O(log n) search complexity.",
      "Dynamic Programming" => "Break problems into subproblems and memoize results to avoid redundant computation.",
      "Tree" => "Hierarchical data structure problems involving traversal, construction, and manipulation.",
      "Stack" => "LIFO data structure for parsing, expression evaluation, and nested structure problems.",
      "Sliding Window" => "Maintain a window of elements and slide it to find optimal subarrays efficiently.",
      "DFS" => "Depth-first search for exploring all paths in trees and graphs recursively.",
      "BFS" => "Breadth-first search for shortest path and level-order traversal problems.",
      "Graph" => "Problems involving vertices, edges, and relationships between entities.",
      "String" => "Text processing, pattern matching, and character manipulation problems.",
      "Greedy" => "Make locally optimal choices hoping to find a global optimum.",
      "Sorting" => "Arrange elements in order using various sorting algorithms and techniques.",
      "Recursion" => "Solve problems by breaking them down into smaller instances of the same problem."
    }
    
    descriptions[pattern] || "A useful algorithmic pattern for solving coding problems efficiently."
  end
  
  def get_pattern_complexity_range(pattern)
    problems = ProblemRegistry.find_by_pattern(pattern)
    return {} if problems.empty?
    
    time_complexities = problems.map(&:time_complexity).compact
    space_complexities = problems.map(&:space_complexity).compact
    
    result = {
      time_range: time_complexities.uniq,
      space_range: space_complexities.uniq,
      time_counts: time_complexities.tally,
      space_counts: space_complexities.tally
    }
    
    result[:time] = time_complexities.uniq.join(", ") if time_complexities.any?
    result[:space] = space_complexities.uniq.join(", ") if space_complexities.any?
    
    result
  end
end
