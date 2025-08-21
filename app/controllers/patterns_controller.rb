class PatternsController < ApplicationController
  # GET /patterns
  # Show all patterns with problem counts
  def index
    @pattern_counts = ProblemRegistry.pattern_counts
    @total_patterns = @pattern_counts.count
    @total_problems = ProblemRegistry.all.count
  end
  
  # GET /patterns/:pattern
  # Show all problems with a specific pattern
  def show
    @pattern = params[:pattern]
    @problems = ProblemRegistry.find_by_pattern(@pattern)
    
    if @problems.empty?
      redirect_to patterns_path, alert: "Pattern not found: #{@pattern}"
      return
    end
    
    @problem_count = @problems.count
    @related_patterns = find_related_patterns(@pattern)
  end
  
  private
  
  def find_related_patterns(current_pattern)
    # Find patterns that commonly appear together with the current pattern
    related = Hash.new(0)
    
    @problems.each do |problem|
      problem.patterns.each do |pattern|
        next if pattern.downcase == current_pattern.downcase
        related[pattern] += 1
      end
    end
    
    # Sort by frequency and return top 5
    related.sort_by { |pattern, count| [-count, pattern] }.first(5).map(&:first)
  end
end