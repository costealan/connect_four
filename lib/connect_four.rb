class Connect

  def initialize(taken = [])
    @taken = taken
  end

  def valid_coordinates?(x, y)
    if x >= 1 && x <= 6 && y >= 1 && y <= 7
      return true  
    else
      false
    end 
  end

  def available_coordinate?(x, y)
    !@taken.include?([x, y])
  end
  
end