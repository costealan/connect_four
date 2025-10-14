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

    context 'when the conditions are incorrect' do
      let(:game) {described_class.new([[4, 1]])} 
      it 'doesnt duplicate the coordinate in taken' do
        game.add_chip(4, 1, game.player_one)
        result = game.taken
        expect(result).to eq([[4, 1]])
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
end