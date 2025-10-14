class Connect
attr_accessor :player_one, :player_two, :turn
  def initialize(taken = [], player_one = [], player_two=[], turn = nil)
    @taken = taken
    @player_one = player_one
    @player_two = player_two
    @turn = turn
  end

  def change_turn
    if @turn == @player_one
      @turn = @player_two
    else
      @turn = @player_one
    end
  end

  def first_turn(random_number)
    if random_number < 51
      @turn = @player_one
    else
      @turn = @player_two
    end
  end

  def add_chip(x, y, current_player)
    if valid_coordinates?(x, y) && available_coordinate?(x, y) && landing?(x, y)
      @taken.push([x, y])
      current_player.push([x, y])
    end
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

  def taken
    @taken
  end

end