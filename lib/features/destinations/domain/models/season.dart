/// Mùa du lịch — value JSON dùng đúng tên enum ('xuan', 'ha', 'thu', 'dong').
enum Season {
  xuan('Xuân', '🌸'),
  ha('Hạ', '☀️'),
  thu('Thu', '🍂'),
  dong('Đông', '❄️');

  const Season(this.labelVi, this.emoji);

  final String labelVi;
  final String emoji;
}
