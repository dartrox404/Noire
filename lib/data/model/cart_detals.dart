class CartDetals {
  final String headingone,
      headingsecond,
      headingthird,
      subutitleone,
      subtitlesecond,
      subtitlethird;

  CartDetals({
    required this.headingone,
    required this.headingsecond,
    required this.headingthird,
    required this.subutitleone,
    required this.subtitlesecond,
    required this.subtitlethird,
  });
}

List<CartDetals> cartlist = [
  CartDetals(
    headingone: "Service temperature",
    headingsecond: "Food Parings",
    headingthird: "Grapes",
    subutitleone: "18",
    subtitlesecond: "Game,red meats, strong cheese",
    subtitlethird: 'Cabernet Sauvigan,Caberent Franc,Meriot',
  ),
];
