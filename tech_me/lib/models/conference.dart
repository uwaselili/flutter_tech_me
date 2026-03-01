class Conference {
  final String title, date, speakers, venue, type, imageUrl;
  final String? entryFee, schedule;

  Conference({
    required this.title, required this.date, required this.speakers,
    required this.venue, required this.type, required this.imageUrl,
    this.entryFee, this.schedule,
  });
}