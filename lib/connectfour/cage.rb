# frozen_string_literal: true

class Cage

  attr_accessor :grid

  def initialize
    @grid = Array.new(7) { Array.new(6) }
  end

  def is_free?(column)
    grid[column][-1] ? false : true
  end


end
