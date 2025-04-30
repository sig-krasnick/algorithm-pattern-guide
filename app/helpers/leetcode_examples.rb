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

end