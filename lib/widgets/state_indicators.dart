import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class LoadingIndicator extends StatelessWidget {
  final String message;
  final bool isSmall;

  const LoadingIndicator({
    super.key,
    required this.message,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: isSmall ? 20.0 : 50.0,
            height: isSmall ? 20.0 : 50.0,
            child: CircularProgressIndicator(
              strokeWidth: isSmall ? 3.0 : 4.0,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFff4444)),
            ),
          ),
          SizedBox(height: isSmall ? 12.0 : 20.0),
          Text(
            message,
            style: TextStyle(
              color: AppColors.textTertiary,
              fontSize: isSmall ? 14.0 : 16.0,
            ),
          ),
        ],
      ),
    );
  }
}

class OfflineIndicator extends StatelessWidget {
  final VoidCallback onRetry;

  const OfflineIndicator({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingXL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.wifi_off,
              size: 64,
              color: AppColors.error,
            ),
            const SizedBox(height: AppSizes.spacingLarge),
            Text(
              AppStrings.noInternet,
              style: AppTextStyles.errorTitle,
            ),
            const SizedBox(height: AppSizes.spacingMedium),
            Text(
              AppStrings.noInternetMessage,
              textAlign: TextAlign.center,
              style: AppTextStyles.errorMessage,
            ),
            const SizedBox(height: AppSizes.spacingXL),
            ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingLarge,
                  vertical: AppSizes.paddingMedium,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.borderRadiusLarge),
                ),
                backgroundColor: Colors.transparent,
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSizes.borderRadiusLarge),
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.error,
                      AppColors.primary,
                    ],
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingLarge,
                  vertical: AppSizes.paddingMedium,
                ),
                child: Text(
                  AppStrings.retry,
                  style: AppTextStyles.buttonText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ErrorIndicator extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorIndicator({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingXL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '⚠️',
              style: TextStyle(fontSize: 64),
            ),
            const SizedBox(height: AppSizes.spacingLarge),
            const Text(
              'Oops! Something went wrong',
              style: AppTextStyles.errorTitle,
            ),
            const SizedBox(height: AppSizes.spacingMedium),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.errorMessage,
            ),
            const SizedBox(height: AppSizes.spacingXL),
            ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingLarge,
                  vertical: AppSizes.paddingMedium,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.borderRadiusLarge),
                ),
                backgroundColor: Colors.transparent,
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSizes.borderRadiusLarge),
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.error,
                      AppColors.primary,
                    ],
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingLarge,
                  vertical: AppSizes.paddingMedium,
                ),
                child: Text(
                  AppStrings.retry,
                  style: AppTextStyles.buttonText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EmptyStateIndicator extends StatelessWidget {
  final String message;

  const EmptyStateIndicator({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        message,
        style: AppTextStyles.errorMessage,
      ),
    );
  }
}
