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
end