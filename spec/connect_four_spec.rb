require_relative '../lib/connect_four'
describe Connect do
  describe '#valid_coordinates?' do
  let(:board) {described_class.new}
    context 'when given the right coordinates' do
      it 'returns true' do
        correct_coordinates_1 = board.valid_coordinates?(1, 6)
        correct_coordinates_2 = board.valid_coordinates?(7, 1)
        expect(correct_coordinates_1).to be true
        expect(correct_coordinates_2).to be true
      end
    end

    context 'when given the wrong coordinates' do
      it 'returns false' do
        wrong_coordinates_1 = board.valid_coordinates?(-1, 80)
        wrong_coordinates_2 = board.valid_coordinates?(7, 0)

        expect(wrong_coordinates_1).to be false    
        expect(wrong_coordinates_2).to be false    
      end
    end
  end

  describe '#available_coordinate?' do
  let(:board) {described_class.new}

    context 'when given a free coordinate' do
      it 'returns true' do
        coordinate = board.available_coordinate?(0, 1)
        expect(coordinate).to be true
      end
    end

    context 'when given an already taken coordinate' do
      let(:board_taken) {described_class.new([[0, 1]])}
      it 'returns false' do
        taken_coordinate = board_taken.available_coordinate?(0, 1)
        expect(taken_coordinate).to be false
      end
    end

  end

  describe '#landing?' do

    context 'when the chosen coordinate is from the first row' do
      let(:first_row) {described_class.new}
      it 'returns true' do
        landing = first_row.landing?(4,1)
        expect(landing).to be true
      end
    end

    context 'when the chosen coordinate has a occupied coordinate bellow it' do
      let(:occupied_bellow) {described_class.new([[4, 1]])}
      it 'returns true' do
        landing = occupied_bellow.landing?(4, 2)
        expect(landing).to be true
      end
    end

    context 'when the chosen coordinate does not have an occupied coordinate bellow it' do 
      let(:free_fall) {described_class.new}
      it 'returns false' do 
        landing = free_fall.landing?(2, 4)
        expect(landing).to be false
      end
    end
  end

  describe '#add_chip' do
    context 'when the conditions are correct -available space, correct coordinates and has a place to land' do 
      let(:game) {described_class.new} 
      it 'adds the coordinate to taken' do
        game.add_chip(4, 1, game.player_one)
        result = game.taken
        expect(result).to eq([[4, 1]])
      end

      it 'adds the coordinate to player 1 and none to player 2' do
        game.add_chip(4,1, game.player_one)
        current_player = game.player_one
        waiting_player = game.player_two
        expect(current_player).to include([4, 1])
        expect(waiting_player).not_to include([4, 1])
      end

      it 'add the coordinate to player 2 and none to player 1' do
        game.add_chip(4,1, game.player_two)
        current_player = game.player_two
        waiting_player = game.player_one
        expect(current_player).to include([4, 1])
        expect(waiting_player).not_to include([4, 1])
      end
    end

    
  end

  describe '#first_turn' do
    context 'when the random number is less than 51' do
      subject(:player_one_begins) { described_class.new}
      it 'gives @turn the value of player_one' do
        random_number = 40
        player_one_begins.first_turn(random_number)
        result = player_one_begins.turn
        expect(result).to equal(player_one_begins.player_one)
      end
    end

    context 'when the random number if greater or equal than 51' do
      subject(:player_two_begins) { described_class.new }
      it 'gives @turn the value of player_two' do
        random_number = 51
        player_two_begins.first_turn(random_number)
        result = player_two_begins.turn
        expect(result).to equal(player_two_begins.player_two)
      end
    end
  end

  describe '#change_turn' do 
    context 'when player one finishes their turn' do 
      subject(:game) { described_class.new([[4, 1]], [4, 1])}
      it 'changes turn to player two' do
        game.turn = game.player_one
        game.change_turn
        result = game.turn
        expect(result).to equal(game.player_two)
      end
    end
    
    context 'when player two finished their turn' do
      subject(:game) { described_class.new([[4,1]], [], [4, 1])}
      it 'changes turn to player one' do
        game.turn = game.player_two
        game.change_turn
        result = game.turn
        expect(result).to equal(game.player_one)
      end
    end
  end

  describe 'winner?' do
    context 'when there are four horizontally adjacent coordinates going left for player one' do
      taken_slots = [[2, 1],[3, 1], [2,2], [4, 1], [5, 1], [6, 1], [7, 1]]
      player_one_coordinates = [[6, 1], [5, 1], [4, 1], [7, 1]]
      player_two_coordinates = [[2, 1],[3, 1], [2,2]]
      subject(:winner_left_one) { described_class.new(taken_slots, player_one_coordinates, player_two_coordinates)}
      it 'declares player one as the winner' do
        winner_left_one.turn = winner_left_one.player_one
        winner = winner_left_one.winner?
        expect(winner).to equal(winner_left_one.player_one)
      end
    end

     context 'when there are four horizontally adjacent coordinates going left for player two' do
      taken_slots = [[2, 1],[3, 1], [2,2], [4, 1], [5, 1], [6, 1], [7, 1]]
      player_two_coordinates = [[4, 1], [5, 1], [6, 1], [7, 1]]
      player_one_coordinates = [[2, 1],[3, 1], [2,2]]
      subject(:winner_left_two) { described_class.new(taken_slots, player_one_coordinates, player_two_coordinates)}
      it 'declares player one as the winner' do
        winner_left_two.turn = winner_left_two.player_two
        winner = winner_left_two.winner?
        expect(winner).to equal(winner_left_two.player_two)
      end
    end

    context 'when there are four horizontal adjacent coordinates going right for player one' do
      taken_slots = [[2, 1],[3, 1], [2,2], [4, 1], [5, 1], [6, 1], [7, 1]]
      player_one_coordinates = [[7, 1], [5, 1], [6, 1], [4, 1]]
      player_two_coordinates = [[2, 1],[3, 1], [2,2]]
      subject(:winner_right_one) { described_class.new(taken_slots, player_one_coordinates, player_two_coordinates)}
      it 'delcares player one as the winner' do
        winner_right_one.turn = winner_right_one.player_one
        winner = winner_right_one.winner?
        expect(winner).to equal(winner_right_one.player_one)
      end
    end

    context 'when there are four horizontal adjacent coordinates going right for player two' do
      taken_slots = [[2, 1],[3, 1], [2,2], [4, 1], [5, 1], [6, 1], [7, 1]]
      player_two_coordinates = [[7, 1], [5, 1], [6, 1], [4, 1]]
      player_one_coordinates = [[2, 1],[3, 1], [2,2]]
      subject(:winner_right_two) { described_class.new(taken_slots, player_one_coordinates, player_two_coordinates)}
      it 'delcares player two as the winner' do
        winner_right_two.turn = winner_right_two.player_two
        winner = winner_right_two.winner?
        expect(winner).to equal(winner_right_two.player_two)
      end
    end

    context 'when there four vertical coordinates going down for player one' do
      taken_slots = [[4, 1], [4, 2], [4, 3], [4, 4],[2, 1], [3, 1], [5, 1]]
      player_one_coordinates = [[4, 1], [4, 2], [4, 3], [4, 4]]
      player_two_coordinates = [[2, 1], [3, 1], [5, 1]]
      subject(:winner_vertical_one) { described_class.new(taken_slots, player_one_coordinates, player_two_coordinates) }
      it 'declares player one as the winner' do
        winner_vertical_one.turn = winner_vertical_one.player_one
        winner = winner_vertical_one.winner?
        expect(winner).to equal(winner_vertical_one.player_one)
      end
    end

      context 'when there four vertical coordinates going down for player two' do
      taken_slots = [[4, 1], [4, 2], [4, 3], [4, 4],[2, 1], [3, 1], [5, 1]]
      player_two_coordinates = [[4, 1], [4, 2], [4, 3], [4, 4]]
      player_one_coordinates = [[2, 1], [3, 1], [5, 1]]
      subject(:winner_vertical_two) { described_class.new(taken_slots, player_one_coordinates, player_two_coordinates) }
      it 'declares player two as the winner' do
        winner_vertical_two.turn = winner_vertical_two.player_two
        winner = winner_vertical_two.winner?
        expect(winner).to equal(winner_vertical_two.player_two)
      end
    end

    context 'when there is a right diagonal match for player one' do 
      taken_slots=[[3, 1], [4, 1], [4, 2], [5, 1], [7, 1], [6, 1], [5, 2], [6, 2], [5, 3], [6, 3], [6, 4]]
      player_one_coordinates = [[3, 1], [4, 2], [7, 1], [6, 2], [5, 3], [6, 4]]
      player_two_coordinates = [[4, 1], [5, 1], [5, 2], [6, 1], [6,3]]
      subject(:diagonal_right) {described_class.new(taken_slots, player_one_coordinates, player_two_coordinates)}
      it 'delcares player one as the winner' do
        diagonal_right.turn = diagonal_right.player_one
        winner = diagonal_right.winner?
        expect(winner).to equal(diagonal_right.player_one)
      end
    end

    context 'when there is a right diagonal match for player two' do 
      taken_slots=[[3, 1], [4, 1], [4, 2], [5, 1], [7, 1], [6, 1], [5, 2], [6, 2], [5, 3], [6, 3], [6, 4]]
      player_two_coordinates = [[3, 1], [4, 2], [7, 1], [6, 2], [5, 3], [6, 4]]
      player_one_coordinates = [[4, 1], [5, 1], [5, 2], [6, 1], [6,3]]
      subject(:diagonal_right_two) {described_class.new(taken_slots, player_one_coordinates, player_two_coordinates)}
      it 'delcares player one as the winner' do
        diagonal_right_two.turn = diagonal_right_two.player_two
        winner = diagonal_right_two.winner?
        expect(winner).to equal(diagonal_right_two.player_two)
      end
    end

    context 'when there is a left diagonal match for player one' do
      taken_slots = [[6,1], [5, 1], [5, 2], [4, 1], [4, 2], [3, 1], [2, 1], [3, 2], [3, 4], [3, 3], [3, 4]]
      player_one_coordinates = [[6, 1], [5, 2], [4, 2], [2, 1], [4, 3], [3, 4]]
      player_two_coordinates = [[5, 1], [4, 1], [3, 1], [3, 2], [3, 3]]
      subject(:diagonal_left) {described_class.new(taken_slots, player_one_coordinates, player_two_coordinates)}

      it 'declares player one as winner' do
        diagonal_left.turn = diagonal_left.player_one
        winner = diagonal_left.winner?
        expect(winner).to equal(diagonal_left.player_one)
      end
    end

    context 'when there is a left diagonal match for player two' do
      taken_slots = [[6,1], [5, 1], [5, 2], [4, 1], [4, 2], [3, 1], [2, 1], [3, 2], [3, 4], [3, 3], [3, 4]]
      player_two_coordinates = [[6, 1], [5, 2], [4, 2], [2, 1], [4, 3], [3, 4]]
      player_one_coordinates = [[5, 1], [4, 1], [3, 1], [3, 2], [3, 3]]
      subject(:diagonal_left_two) {described_class.new(taken_slots, player_one_coordinates, player_two_coordinates)}

      it 'declares player one as winner' do
        diagonal_left_two.turn = diagonal_left_two.player_two
        winner = diagonal_left_two.winner?
        expect(winner).to equal(diagonal_left_two.player_two)
      end
    end
  end

  describe '#tie?' do
    context 'when the board is full and there is no declared winner' do
      taken_slots = [[1, 1], [3, 1], [5, 1], [7, 1], [2, 2], [4, 2], [6, 2], [1, 3], [3, 3], [5, 3], [7, 3], [1, 4], [3, 4], [5, 4], [7, 4], [2, 5], [4, 5], [6, 5], [2, 6], [4, 6], [6, 6], [2, 1], [4, 1], [6, 1], [1, 2], [3, 2], [5, 2], [7, 2], [2, 3], [4, 3], [6, 3], [2, 4], [4, 4], [6, 4], [1, 5], [3, 5], [5, 5], [7, 5], [1, 6], [3, 6], [5, 6], [7, 6]]
      player_one_coordinates = [[1, 1], [3, 1], [5, 1], [7, 1], [2, 2], [4, 2], [6, 2], [1, 3], [3, 3], [5, 3], [7, 3], [1, 4], [3, 4], [5, 4], [7, 4], [2, 5], [4, 5], [6, 5], [2, 6], [4, 6], [6, 6]]
      player_two_coordinates = [[2, 1], [4, 1], [6, 1], [1, 2], [3, 2], [5, 2], [7, 2], [2, 3], [4, 3], [6, 3], [2, 4], [4, 4], [6, 4], [1, 5], [3, 5], [5, 5], [7, 5], [1, 6], [3, 6], [5, 6], [7, 6]]
      subject(:tie) { described_class.new(taken_slots, player_one_coordinates, player_two_coordinates)}
      it 'calls tie' do
        result = tie.tie?
        expect(result).to be true
      end
    end
  end

  describe '#game_loop' do
    subject(:game) { described_class.new }
    before do
      allow(game).to receive(:first_turn)
      allow(game).to receive(:turn_flow)
    end

    context 'when there is no winner and no tie' do
      it 'calls #change_turn to keep the game going on' do
        allow(game).to receive(:tie?).and_return(false, false, true)
        allow(game).to receive(:change_turn)

        game.game_loop
        expect(game).to have_received(:change_turn).twice
      end
    end

    context 'when there is a tie' do
      it 'doesnt call #change_turn, ending the game' do
        allow(game).to receive(:tie?).and_return(true)
        allow(game).to receive(:change_turn)

        game.game_loop
        expect(game).not_to have_received(:change_turn)
      end
    end

    context 'when there is a winner' do
      it 'doesnt call #change_turn, ending the game' do
        game.instance_variable_set(:@winner, game.player_one)
        allow(game).to receive(:change_turn)

        game.game_loop
        expect(game).not_to have_received(:change_turn)
      end
    end
  end

  describe '#user_coordinates' do
    subject(:game) { described_class.new }
    before do
      allow(game).to receive(:puts)
    end
    context 'when user gives the right input' do 
      it 'calls add_chip' do
        allow(game).to receive(:gets).and_return("2 1")
        allow(game).to receive(:add_chip)

        game.user_coordinates
        expect(game).to have_received(:add_chip).once
      end
    end

    context 'when the conditions are incorrect' do
      let(:game_duplicate) {described_class.new([[4, 1]])} 
      it 'it prompts user to add other input' do
        allow(game_duplicate).to receive(:gets).and_return("4 1", "2 1")
        allow(game_duplicate).to receive(:add_chip)
        allow(game_duplicate).to receive(:puts) 

        game_duplicate.user_coordinates
        expect(game_duplicate).to have_received(:puts).with('wrong input, please enter a correct coordinate').once
      end
    end
  end
end