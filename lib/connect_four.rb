class Connect

  def valid_coordinates?(x, y)
    if x >= 1 && x <= 6 && y >= 1 && y <= 7
      return true  
    else
      false
    end 
  end
  
end