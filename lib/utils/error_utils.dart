class ErrorUtils {
  static String getErrorMessage(String error) {
    if (error.contains('Network error') || error.contains('connection')) {
      return 'Network connection failed. Please check your internet connection and try again.';
    } else if (error.contains('timeout')) {
      return 'Request timed out. Please check your connection and try again.';
    } else if (error.contains('404')) {
      return 'Service not available. Please try again later.';
    } else if (error.contains('500') || error.contains('503')) {
      return 'Server error. Please try again later.';
    } else {
      return 'Failed to load users. Please check your connection and try again.';
    }
  }
}
