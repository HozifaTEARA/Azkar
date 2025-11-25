class Item {
  String title;
  String text;
  String details;
  bool checked;

  Item({
    required this.title,
    required this.text,
    required this.details,
    this.checked = false,
  });
}


List<Item> morningAzkar = [
  Item(
    title: "أصبحنا وأصبح الملك لله",
    text: "أصبحنا وأصبح الملك لله، والحمد لله...",
    details: "ذكر عظيم لبدء يومك.",
  ),
  Item(
    title: "اللهم بك أصبحنا",
    text: "اللهم بك أصبحنا وبك أمسينا...",
    details: "دعاء مأثور عن النبي ﷺ.",
  ),
  Item(
    title: "آية الكرسي",
    text: "اللّهُ لا إِلٰهَ إلَّا هُوَ...",
    details: "من قالها حين يصبح أُجير من الجن حتى يمسي.",
  ),
  Item(
    title: "المعوذات",
    text: "سورة الإخلاص – الفلق – الناس",
    details: "تُقرأ 3 مرات.",
  ),
  Item(
    title: "لا إله إلا الله وحده لا شريك له",
    text: "لا إله إلا الله وحده لا شريك له...",
    details: "تقال 100 مرة.",
  ),
];

List<Item> eveningAzkar = [
  Item(
    title: "آية الكرسي",
    text: "اللّهُ لا إِلـٰهَ إِلاّ هُوَ...",
    details: "من قالها حين يمسي أُجير حتى يصبح.",
  ),
  Item(
    title: "المعوذات",
    text: "الإخلاص – الفلق – الناس",
    details: "تكرر 3 مرات.",
  ),
  Item(
    title: "حسبي الله لا إله إلا هو",
    text: "حَسْبِيَ اللَّهُ لَا إِلَهَ إِلَّا هُوَ...",
    details: "تقال 7 مرات.",
  ),
  Item(
    title: "اللهم ما أمسى بي من نعمة",
    text: "اللهم ما أمسى بي من نعمة...",
    details: "أداء شكر اليوم.",
  ),
  Item(
    title: "أمسينا وأمسى الملك لله",
    text: "أمسينا وأمسى الملك لله...",
    details: "ذكر المساء الأساسي.",
  ),
];
