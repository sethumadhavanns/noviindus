import 'package:flutter/material.dart';

import '../../domain/entities/category_entity.dart';
import '../../domain/usecases/get_category_list_usecase.dart';

class CategoryProvider extends ChangeNotifier {
  final GetCategoryListUseCase getCategoryListUseCase;
  bool showAllCategories = false;
  // Add a method to toggle showAllCategories
  void toggleShowAllCategories() {
    showAllCategories = !showAllCategories;
    notifyListeners();
  }

  void clearSelection() {
    selectedCategoryIds.clear();
    // notifyListeners();
  }

  // Helper to get categories to display in UI
  List<CategoryEntity> get categoriesToShow {
    int chipsPerRow = 3;
    int twoRowCount = chipsPerRow * 2;
    if (showAllCategories) return categories;
    return categories.take(twoRowCount).toList();
  }

  List<CategoryEntity> categories = [];
  int selectedIndex = 0;
  Set<int> selectedCategoryIds = {};
  bool isLoading = false;
  String? errorMessage;

  CategoryProvider({required this.getCategoryListUseCase});

  Future<void> loadCategories() async {
    if (categories.isNotEmpty)
      return; // Prevent repeated calls if already loaded

    isLoading = true;
    notifyListeners();
    try {
      categories = await getCategoryListUseCase.execute();
    } catch (e) {
      errorMessage = e.toString();
      categories = [];
    }
    isLoading = false;
    notifyListeners();
  }

  void selectIndex(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  // Toggle selection of category chip
  void toggleCategory(int id) {
    if (selectedCategoryIds.contains(id)) {
      selectedCategoryIds.remove(id);
    } else {
      selectedCategoryIds.add(id);
    }
    notifyListeners();
  }

  // For UI: check if selected
  bool isSelected(int id) => selectedCategoryIds.contains(id);
}
