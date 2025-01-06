class MainMenuModel {
  bool? isActive;
  String title;
  String imgIcon;
  String imgIconActive;

  MainMenuModel({
    this.isActive = false,
    required this.title,
    required this.imgIcon,
    required this.imgIconActive,
  });

  Map get toMap => {
        'isActive': isActive,
        'title': title,
        'imgIcon': imgIcon,
        'imgIconActive': imgIconActive,
      };
}
