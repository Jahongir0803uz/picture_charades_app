class Level {
  final int id;
  final String image1;
  final String image2;
  final String answer;
  final String hint;
  final List<String> letters;

  Level({
    required this.id,
    required this.image1,
    required this.image2,
    required this.answer,
    required this.hint,
    required this.letters,
  });
}

final List<Level> levels = [
  Level(
    id: 1,
    image1: "assets/images/bow.png",
    image2: "assets/images/owl.png",
    answer: "BOWL",
    hint: "a vessel or a container",
    letters: ["O", "L", "W", "B"],
  ),
  Level(
    id: 2,
    image1: "assets/images/bee.png",
    image2: "assets/images/ear.png",
    answer: "BEAR",
    hint: "a large & heavy animal",
    letters: ["R","A","B","E"],
  ),
  Level(
    id: 3,
    image1: "assets/images/pan.png",
    image2: "assets/images/ant.png",
    answer: "PANT",
    hint: "short & quick breaths",
    letters: ["P","A","T","N"],
  ),
  Level(
    id: 4,
    image1: "assets/images/tea.png",
    image2: "assets/images/ear.png",
    answer: "TEAR",
    hint: "a drop from a person's eye",
    letters: ["T","R","A","E"],
  ),
  Level(
    id: 5,
    image1: "assets/images/bee.png",
    image2: "assets/images/gun.png",
    answer: "BEGIN",
    hint: "start",
    letters: ["B","I","N","E","G"],
  ),
  Level(
    id: 6,
    image1: "assets/images/brain.png",
    image2: "assets/images/bow.png",
    answer: "RAINBOW",
    hint: "a seven color arch",
    letters: ["W","A","O","B","N","I","R"],
  ),
  Level(
    id: 7,
    image1: "assets/images/lemon.png",
    image2: "assets/images/key.png",
    answer: "MONKEY",
    hint: "animal that lives on trees",
    letters: ["M","K","Y","O","E","N"],
  ),
  Level(
    id: 8,
    image1: "assets/images/book.png",
    image2: "assets/images/key.png",
    answer: "BOOKING",
    hint: "reserving ticket",
    letters: ["O","B","O","G","I","K","N"],
  ),
];
