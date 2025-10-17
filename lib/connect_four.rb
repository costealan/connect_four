class Connect
attr_accessor :player_one, :player_two, :turn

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


    left = 1
    i = 1
    while @turn.include?([x - i, y])
      left += 1
      i += 1
    end


    right = 1
    i = 1
    while @turn.include?([x + i, y])
      right += 1
      i += 1
    end

    down = 1
    i = 1
    while @turn.include?([x, y - i])
      down += 1
      i += 1
    end

    diagonal_left = 1
    i = 1
    while @turn.include?([x - i, y - i])
      diagonal_left += 1
      i += 1
    end

    diagonal_right = 1
    i = 1
    while @turn.include?([x + i, y - i])
      diagonal_right += 1
      i += 1
    end
    
    if [left, right, down, diagonal_left, diagonal_right].any? { |d| d >= 4}
      @winner = @turn
      winner_message
      @winner
    end

  end

  def winner_message
    if @winner == @player_one
      puts 'player one wins!'
    else
      puts 'player two wins!'
    end
  end

  def tie?
    @taken.length == 42 && @winner == nil
  end

  def game_loop(random_number = rand(1..100))
    first_turn(random_number)
    loop do
      turn_flow
      break if @winner || tie?
      change_turn
    end
  end

  def turn_flow
    puts @turn == @player_one ? 'player one turn' : 'player two turn'
    user_coordinates
    print_board
    winner? 
  end

  def user_coordinates
    puts 'coose a coordinate x y'
    x, y = gets.chomp.split(" ").map(&:to_i)
    if valid_coordinates?(x, y) && available_coordinate?(x, y) && landing?(x, y)
      add_chip(x, y, @turn)
    else
      puts 'wrong input, please enter a correct coordinate'
      user_coordinates
    end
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
      @taken.push([x, y])
      current_player.push([x, y])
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
  end
end
