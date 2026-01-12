import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../services/user_service.dart';
import '../widgets/expandable_user_card.dart';
import '../widgets/state_indicators.dart';
import '../utils/error_utils.dart';
import '../models/user.dart';
import '../screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Qore AI Labs - User Directory',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const UserListScreen(),
      },
    );
  }
}

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final UserService _userService = UserService();
  final ScrollController _scrollController = ScrollController();
  List<User> _allUsers = []; // All users fetched from API
  List<User> _displayedUsers = []; // Users currently displayed (paginated)
  List<User> _filteredUsers = []; // Users after search filter
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  String? _errorMessage;
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _fetchUsers();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    
    if (currentScroll >= maxScroll - AppConstants.scrollThreshold && 
        !_isLoadingMore && 
        _hasMore) {
      _loadMoreUsers();
    }
  }

  Future<void> _fetchUsers({bool forceRefresh = false}) async {
    if (forceRefresh) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
        _hasMore = true;
      });
    } else {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    try {
      final users = await _userService.fetchUsers(forceRefresh: forceRefresh);
      
      setState(() {
        _allUsers = users;
        _filteredUsers = users;
        _displayedUsers = users.take(AppConstants.pageSize).toList();
        _isLoading = false;
        _hasMore = users.length > AppConstants.pageSize;
        _errorMessage = null;
      });
    } catch (e) {
      setState(() {
        _errorMessage = ErrorUtils.getErrorMessage(e.toString());
        _isLoading = false;
      });
    }
  }

  Future<void> _loadMoreUsers() async {
    if (_isLoadingMore || !_hasMore) return;
    
    setState(() {
      _isLoadingMore = true;
    });

    try {
      // Calculate next batch from filtered users
      final currentLength = _displayedUsers.length;
      final nextBatch = _filteredUsers.skip(currentLength).take(AppConstants.pageSize).toList();
      
      setState(() {
        _displayedUsers.addAll(nextBatch);
        _isLoadingMore = false;
        _hasMore = _displayedUsers.length < _filteredUsers.length;
      });
    } catch (e) {
      setState(() {
        _isLoadingMore = false;
        _errorMessage = ErrorUtils.getErrorMessage(e.toString());
      });
    }
  }

  void _filterUsers(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredUsers = _allUsers;
      } else {
        _filteredUsers = _allUsers.where((user) {
          final searchLower = query.toLowerCase();
          return user.name.toLowerCase().contains(searchLower) ||
              user.email.toLowerCase().contains(searchLower) ||
              user.company.name.toLowerCase().contains(searchLower) ||
              user.username.toLowerCase().contains(searchLower);
        }).toList();
      }
      
      // Reset displayed users to first page of filtered results
      _displayedUsers = _filteredUsers.take(AppConstants.pageSize).toList();
      _hasMore = _filteredUsers.length > AppConstants.pageSize;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),
            
            // Search Bar
            _buildSearchBar(),
            
            // Loading indicator below search bar
            if (_isLoading)
              const Padding(
                padding: EdgeInsets.all(AppSizes.paddingLarge),
                child: LoadingIndicator(message: AppStrings.loadingUsers, isSmall: true),
              ),
            
            // Error message below search bar
            if (_errorMessage != null && !_isLoading)
              Padding(
                padding: const EdgeInsets.all(AppSizes.paddingLarge),
                child: ErrorIndicator(
                  message: _errorMessage!,
                  onRetry: _fetchUsers,
                ),
              ),
            
            // Content area
            if (!_isLoading && _errorMessage == null)
              Expanded(
                child: Column(
                  children: [
                    Expanded(child: _buildUserList()),
                    if (_isLoadingMore) 
                      const LoadingIndicator(
                        message: AppStrings.loadingMore,
                        isSmall: true,
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: AppSizes.paddingXL, 
        horizontal: AppSizes.paddingMedium,
      ),
      child: Column(
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [
                AppColors.error,
                AppColors.secondary,
                AppColors.primary,
                AppColors.error,
              ],
              stops: [0.0, 0.33, 0.66, 1.0],
            ).createShader(bounds),
            child: Text(
              AppStrings.appName,
              style: AppTextStyles.headline,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            AppStrings.tagline,
            style: AppTextStyles.subtitle,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width > 600 ? AppSizes.paddingXL : AppSizes.paddingMedium,
        vertical: AppSizes.spacingSmall,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppSizes.borderRadius),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: TextField(
        controller: _searchController,
        focusNode: _searchFocusNode,
        onChanged: _filterUsers,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 16,
        ),
        decoration: InputDecoration(
          hintText: AppStrings.searchHint,
          hintStyle: TextStyle(
            color: AppColors.textTertiary,
            fontSize: 14,
          ),
          prefixIcon: Icon(
            Icons.search_outlined,
            color: AppColors.textTertiary,
            size: 22,
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    _searchController.clear();
                    _filterUsers('');
                    _searchFocusNode.unfocus();
                  },
                  icon: Icon(
                    Icons.clear,
                    color: AppColors.textTertiary,
                    size: 20,
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSizes.paddingLarge,
            vertical: AppSizes.paddingMedium,
          ),
        ),
      ),
    );
  }

  Widget _buildUserList() {
    if (_displayedUsers.isEmpty) {
      return EmptyStateIndicator(
        message: _searchController.text.isEmpty 
            ? AppStrings.noUsersFound 
            : AppStrings.noSearchResults,
      );
    }

    return RefreshIndicator(
      onRefresh: () => _fetchUsers(forceRefresh: true),
      color: AppColors.error,
      backgroundColor: AppColors.cardBackground,
      child: ListView.builder(
        controller: _scrollController,
        padding: EdgeInsets.all(
          MediaQuery.of(context).size.width > 600 ? AppSizes.paddingXL : AppSizes.paddingMedium
        ),
        itemCount: _displayedUsers.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).size.width > 600 ? 25 : 20,
            ),
            child: ExpandableUserCard(user: _displayedUsers[index]),
          );
        },
      ),
    );
  }
}
