import 'package:flutter/foundation.dart';
import '../../core/constants/app_constants.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/bookmark_entity.dart';
import '../../domain/usecases/bookmark/delete_bookmark_usecase.dart';
import '../../domain/usecases/bookmark/get_bookmarks_usecase.dart';
import '../../domain/usecases/bookmark/get_categories_usecase.dart';
import '../../domain/usecases/bookmark/update_bookmark_category_usecase.dart';

enum BookmarkState {
  initial,
  loading,
  loaded,
  loadingMore,
  error,
}

class BookmarkProvider extends ChangeNotifier {
  final GetBookmarksUseCase getBookmarksUseCase;
  final DeleteBookmarkUseCase deleteBookmarkUseCase;
  final UpdateBookmarkCategoryUseCase updateBookmarkCategoryUseCase;
  final GetCategoriesUseCase getCategoriesUseCase;

  BookmarkProvider({
    required this.getBookmarksUseCase,
    required this.deleteBookmarkUseCase,
    required this.updateBookmarkCategoryUseCase,
    required this.getCategoriesUseCase,
  });

  BookmarkState _state = BookmarkState.initial;
  BookmarkState get state => _state;

  List<BookmarkEntity> _bookmarks = [];
  List<BookmarkEntity> get bookmarks => _bookmarks;

  List<String> _categories = [];
  List<String> get categories => _categories;

  String? _selectedCategory;
  String? get selectedCategory => _selectedCategory;

  String? _searchQuery;
  String? get searchQuery => _searchQuery;

  int _currentPage = 1;
  int _totalPages = 1;
  bool get hasMore => _currentPage < _totalPages;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void _setState(BookmarkState state) {
    _state = state;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    _setState(BookmarkState.error);
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> loadBookmarks({
    bool refresh = false,
  }) async {
    if (refresh) {
      _currentPage = 1;
      _bookmarks = [];
      _setState(BookmarkState.loading);
    } else if (_state == BookmarkState.loading || _state == BookmarkState.loadingMore) {
      return;
    } else {
      _setState(BookmarkState.loadingMore);
    }

    _errorMessage = null;

    final result = await getBookmarksUseCase.call(
      GetBookmarksParams(
        page: _currentPage,
        size: AppConstants.defaultPageSize,
        search: _searchQuery,
        category: _selectedCategory,
      ),
    );

    result.fold(
      (failure) {
        _setError(_mapFailureToMessage(failure));
      },
      (response) {
        if (refresh) {
          _bookmarks = response.items;
        } else {
          _bookmarks.addAll(response.items);
        }
        _currentPage = response.currentPage;
        _totalPages = response.totalPages;
        _setState(BookmarkState.loaded);
      },
    );
  }

  Future<void> loadMoreBookmarks() async {
    if (!hasMore || _state == BookmarkState.loadingMore) return;
    _currentPage++;
    await loadBookmarks();
  }

  Future<void> refreshBookmarks() async {
    await loadBookmarks(refresh: true);
  }

  Future<void> searchBookmarks(String query) async {
    _searchQuery = query.isEmpty ? null : query;
    await loadBookmarks(refresh: true);
  }

  Future<void> filterByCategory(String? category) async {
    _selectedCategory = category;
    await loadBookmarks(refresh: true);
  }

  Future<bool> deleteBookmark(String bookmarkId) async {
    final result = await deleteBookmarkUseCase.call(bookmarkId);

    return result.fold(
      (failure) {
        _setError(_mapFailureToMessage(failure));
        return false;
      },
      (_) {
        _bookmarks.removeWhere((bookmark) => bookmark.id == bookmarkId);
        notifyListeners();
        return true;
      },
    );
  }

  Future<bool> updateBookmarkCategory({
    required String bookmarkId,
    required String category,
    String? categoryId,
  }) async {
    final result = await updateBookmarkCategoryUseCase.call(
      UpdateBookmarkCategoryParams(
        bookmarkId: bookmarkId,
        category: category,
        categoryId: categoryId,
      ),
    );

    return result.fold(
      (failure) {
        _setError(_mapFailureToMessage(failure));
        return false;
      },
      (updatedBookmark) {
        final index = _bookmarks.indexWhere((b) => b.id == bookmarkId);
        if (index != -1) {
          _bookmarks[index] = updatedBookmark;
          notifyListeners();
        }
        return true;
      },
    );
  }

  Future<void> loadCategories() async {
    final result = await getCategoriesUseCase.call();

    result.fold(
      (failure) {
        // Silently fail for categories
      },
      (categories) {
        _categories = categories;
        notifyListeners();
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is NetworkFailure) {
      return failure.message;
    } else if (failure is UnauthorizedFailure) {
      return failure.message;
    } else {
      return 'An unexpected error occurred. Please try again.';
    }
  }
}
