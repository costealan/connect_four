class Connect

  def initialize(taken = [])
    @taken = taken
  end

  def valid_coordinates?(x, y)
    if x.between?(1, 7) && y.between?(1, 6)
      return true  
    else
      false
    end 
  end

  def available_coordinate?(x, y)
    !@taken.include?([x, y])
  end
  
  def landing?(x, y)
    if y == 1 
      true
    elsif @taken.include?([x, y - 1])
      true
    else
      false
    end
  end
end