class ProblemsController < ApplicationController
  before_action :set_problem, only: [:show]
  
  # GET /problems
  # Landing page showing all categories
  def index
    @categories = ProblemRegistry.by_category
    @total_problems = ProblemRegistry.all.count
  end
  
  # GET /problems/category/:category
  # Show all problems in a specific category
  def category
    @category_name = params[:category]
    @problems = ProblemRegistry.by_category[@category_name] || []
    
    if @problems.empty?
      redirect_to problems_path, alert: "Category not found: #{@category_name}"
      return
    end
    
    @problem_count = @problems.count
  end
  
  # GET /problems/:id
  # Show individual problem details with source code
  def show
    if @problem.nil?
      redirect_to problems_path, alert: "Problem not found: #{params[:id]}"
      return
    end
    
    @source_code = load_source_code(@problem)
    @related_problems = find_related_problems(@problem)
  end
  
  # GET /problems/search
  # Search problems by title, description, or patterns
  def search
    @query = params[:q]
    @problems = ProblemRegistry.search(@query)
    @result_count = @problems.count
  end
  
  private
  
  def set_problem
    @problem = ProblemRegistry.find(params[:id])
  end
  
  def load_source_code(problem)
    # Load the actual source code from the helper modules
    begin
      helper_file_path = case problem.module_name
      when "ArrayHashingExamples"
        Rails.root.join("app", "helpers", "array_hashing_examples.rb")
      when "BinarySearchAndSorting"
        Rails.root.join("app", "helpers", "binary_search_and_sorting.rb")
      when "PointerAndSlidingWindow"
        Rails.root.join("app", "helpers", "pointer_and_sliding_window.rb")
      when "StackQueueProblems"
        Rails.root.join("app", "helpers", "stack_queue_problems.rb")
      when "TreesAndRecursion"
        Rails.root.join("app", "helpers", "trees_and_recursion.rb")
      when "GraphsAndTraversal"
        Rails.root.join("app", "helpers", "GraphsAndTraversal.rb")
      when "DynamicProgramming"
        Rails.root.join("app", "helpers", "dynamic_programming.rb")
      when "RealWorldApplications"
        Rails.root.join("app", "helpers", "real_world_applications.rb")
      else
        return "# Source code not found"
      end
      
      if File.exist?(helper_file_path)
        content = File.read(helper_file_path)
        extract_method_code(content, problem.method_name)
      else
        "# File not found: #{helper_file_path}"
      end
    rescue => e
      "# Error loading source: #{e.message}"
    end
  end
  
  def extract_method_code(file_content, method_name)
    lines = file_content.split("\n")
    method_start = nil
    method_end = nil
    indent_level = nil
    
    # Find the method definition (handle both def method_name and def self.method_name)
    method_pattern = method_name.start_with?('self.') ? 
                     method_name : 
                     "(self\.)?#{Regexp.escape(method_name)}"
    
    lines.each_with_index do |line, index|
      if line.match(/^\s*def\s+#{method_pattern}/)
        method_start = index
        indent_level = line.index('def')
        break
      end
    end
    
    return "# Method '#{method_name}' not found" unless method_start
    
    # Find the end of the method
    (method_start + 1...lines.length).each do |index|
      line = lines[index]
      next if line.strip.empty? || line.strip.start_with?('#')
      
      current_indent = line.index(/\S/)
      if current_indent && current_indent <= indent_level && !line.strip.empty?
        method_end = index - 1
        break
      end
    end
    
    method_end ||= lines.length - 1
    
    # Extract method with some context (comments above)
    start_index = method_start
    while start_index > 0 && (lines[start_index - 1].strip.start_with?('#') || lines[start_index - 1].strip.empty?)
      start_index -= 1
    end
    
    method_lines = lines[start_index..method_end]
    method_lines.join("\n")
  end
  
  def find_related_problems(current_problem)
    # Find problems with similar patterns or in same category
    related = ProblemRegistry.all.select do |problem|
      problem.id != current_problem.id &&
      (problem.category == current_problem.category ||
       (problem.patterns & current_problem.patterns).any?)
    end
    
    related.take(3) # Limit to 3 related problems
  end
end