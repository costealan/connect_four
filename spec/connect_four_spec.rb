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
end