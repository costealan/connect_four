require_relative '../lib/connect_four'
describe Connect do
  describe '#valid_coordinates?' do
  let(:board) {described_class.new}
    context 'when given the right coordinates' do
      it 'returns true' do
        correct_coordinates_1 = board.valid_coordinates?(1, 7)
        correct_coordinates_2 = board.valid_coordinates?(6, 1)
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
end