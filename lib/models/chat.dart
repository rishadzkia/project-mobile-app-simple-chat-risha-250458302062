class Chat {
  String image;
  String name;
  String pesan;
  String tanggalPesan;
  Chat({
    required this.image,
    required this.name,
    required this.pesan,
    required this.tanggalPesan,
  });
}

var chatList = [
  Chat(
    image:
        'https://i.pinimg.com/736x/37/3f/90/373f901d0f83371dc848cec61e53ec68.jpg',
    name: 'Risha',
    pesan: 'Hai, apa kabar?',
    tanggalPesan: '10:30 AM',
  ),
  Chat(
    image:
        'https://i.pinimg.com/736x/37/3f/90/373f901d0f83371dc848cec61e53ec68.jpg',
    name: 'Adzkia',
    pesan: 'Hai, apa kabar?',
    tanggalPesan: '10:30 AM',
  ),
  Chat(
    image:
        'https://i.pinimg.com/736x/37/3f/90/373f901d0f83371dc848cec61e53ec68.jpg',
    name: 'Putri',
    pesan: 'Hai, apa kabar?',
    tanggalPesan: '10:30 AM',
  ),
];
