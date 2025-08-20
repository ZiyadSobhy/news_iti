import 'package:news_iti/core/assets_manger.dart';

class CategoryModel {
  final String id;
  final String title;
  final String imagePath;

  const CategoryModel({
    required this.id,
    required this.title,
    required this.imagePath,
  });

  static List<CategoryModel> categories = _getCategories();

  static List<CategoryModel> _getCategories() => [
    CategoryModel(id: "sports", title: "Sports", imagePath: ImageManger.sports),
    CategoryModel(
      id: "entertainment",
      title: "Entertainment",
      imagePath: ImageManger.entertainment,
    ),
    CategoryModel(
      id: "business",
      title: "Business",
      imagePath: ImageManger.business,
    ),
    CategoryModel(
      id: "science",
      title: "Science",
      imagePath: ImageManger.science,
    ),
    CategoryModel(
      id: "technology",
      title: "Technology",
      imagePath: ImageManger.tech,
    ),
    CategoryModel(id: "health", title: "Health", imagePath: ImageManger.health),
    CategoryModel(
      id: "general",
      title: "General",
      imagePath: ImageManger.general,
    ),
  ];
}
