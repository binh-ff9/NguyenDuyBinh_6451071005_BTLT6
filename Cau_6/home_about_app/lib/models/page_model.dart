class PageModel {
  final String title;
  final String description;
  final String? nextRoute;

  const PageModel({
    required this.title,
    required this.description,
    this.nextRoute,
  });
}
