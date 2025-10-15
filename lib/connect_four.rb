class Connect
attr_accessor :player_one, :player_two, :turn
  DIRECTION_PAIRS = [
    [[-1,  0], [ 1,  0]], # horizontal
    [[ 0, -1], [ 0,  1]], # vertical
    [[-1, -1], [ 1,  1]], # diagonal \
    [[-1,  1], [ 1, -1]]  # diagonal /
  ]
  def initialize(taken = [], player_one = [], player_two=[], turn = nil, winner = nil)
    @taken = taken
    @player_one = player_one
    @player_two = player_two
    @turn = turn
    @winner = winner
  end


  def winner?
    x, y = @turn&.last
    return nil unless x && y

    coords = @turn

    DIRECTION_PAIRS.each do |(d1, d2)|
      total = 1 + count_one_dir(coords, x, y, *d1) + count_one_dir(coords, x, y, *d2)
      if total >= 4
        @winner = @turn
        return @winner
      end
    end

    nil
  end

  def count_one_dir(coords, x, y, dx, dy)
    count = 0
    loop do
      x += dx
      y += dy
      break unless coords.include?([x, y])
      count += 1
    end
    count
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
  def print_board
  red   = "\e[31m"  
  yellow = "\e[33m" 
  reset = "\e[0m"

  puts "\nCurrent Board:"
    6.downto(1) do |y|
      row = (1..7).map do |x|
        if @player_one.include?([x, y])
          "#{red}O#{reset}"
        elsif @player_two.include?([x, y])
          "#{yellow}O#{reset}"
        else
          '.'
        end
      end
      puts row.join(' ')
    end
    puts "1 2 3 4 5 6 7"
    puts
  end
end

taken_slots = [[6,1], [5, 1], [5, 2], [4, 1], [4, 2], [3, 1], [2, 1], [3, 2], [3, 4], [3, 3], [3, 4]]
      
player_two_coordinates = [[6, 1], [5, 2], [4, 2], [2, 1], [4, 3], [3, 4]]
player_one_coordinates = [[5, 1], [4, 1], [3, 1], [3, 2], [3, 3]]
Connect.new(taken_slots, player_one_coordinates, player_two_coordinates).print_board