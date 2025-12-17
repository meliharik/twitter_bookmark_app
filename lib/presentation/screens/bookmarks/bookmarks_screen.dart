import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/date_formatter.dart';
import '../../providers/auth_provider.dart';
import '../../providers/bookmark_provider.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadInitialData();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadInitialData() async {
    final bookmarkProvider = context.read<BookmarkProvider>();
    await Future.wait([
      bookmarkProvider.loadBookmarks(refresh: true),
      bookmarkProvider.loadCategories(),
    ]);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<BookmarkProvider>().loadMoreBookmarks();
    }
  }

  Future<void> _handleSignOut() async {
    final authProvider = context.read<AuthProvider>();
    await authProvider.signOut();

    if (!mounted) return;
    context.go(AppRouter.signIn);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TwitMark'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _handleSignOut,
          ),
        ],
      ),
      body: Consumer<BookmarkProvider>(
        builder: (context, provider, _) {
          if (provider.state == BookmarkState.loading &&
              provider.bookmarks.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.state == BookmarkState.error &&
              provider.bookmarks.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    provider.errorMessage ?? 'An error occurred',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.loadBookmarks(refresh: true),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (provider.bookmarks.isEmpty) {
            return const Center(
              child: Text('No bookmarks found'),
            );
          }

          return Column(
            children: [
              // Search bar
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search bookmarks...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        provider.searchBookmarks('');
                      },
                    ),
                  ),
                  onSubmitted: (value) => provider.searchBookmarks(value),
                ),
              ),
              // Category filter
              if (provider.categories.isNotEmpty)
                SizedBox(
                  height: 50,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    children: [
                      FilterChip(
                        label: const Text('All'),
                        selected: provider.selectedCategory == null,
                        onSelected: (_) => provider.filterByCategory(null),
                      ),
                      const SizedBox(width: 8),
                      ...provider.categories.map(
                        (category) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(category),
                            selected: provider.selectedCategory == category,
                            onSelected: (_) =>
                                provider.filterByCategory(category),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              // Bookmarks list
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => provider.refreshBookmarks(),
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: provider.bookmarks.length +
                        (provider.state == BookmarkState.loadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == provider.bookmarks.length) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }

                      final bookmark = provider.bookmarks[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: ListTile(
                          title: Text(
                            bookmark.text,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text('@${bookmark.authorHandle}'),
                              if (bookmark.tweetCreatedAt != null)
                                Text(
                                  DateFormatter.formatRelative(
                                    bookmark.tweetCreatedAt.toString(),
                                  ),
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              if (bookmark.category != null)
                                Chip(
                                  label: Text(bookmark.category!),
                                  backgroundColor: bookmark.categoryColor != null
                                      ? Color(int.parse(
                                          bookmark.categoryColor!
                                              .replaceAll('#', '0xFF'),
                                        ))
                                      : null,
                                ),
                            ],
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () async {
                              final confirmed = await showDialog<bool>(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: const Text('Delete Bookmark'),
                                  content: const Text(
                                    'Are you sure you want to delete this bookmark?',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, false),
                                      child: const Text('Cancel'),
                                    ),
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, true),
                                      child: const Text('Delete'),
                                    ),
                                  ],
                                ),
                              );

                              if (confirmed == true) {
                                await provider.deleteBookmark(bookmark.id);
                              }
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
