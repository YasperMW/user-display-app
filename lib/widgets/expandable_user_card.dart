import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/app_constants.dart';
import '../models/user.dart';

class ExpandableUserCard extends StatefulWidget {
  final User user;

  const ExpandableUserCard({super.key, required this.user});

  @override
  State<ExpandableUserCard> createState() => _ExpandableUserCardState();
}

class _ExpandableUserCardState extends State<ExpandableUserCard>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;
  late AnimationController _controller;
  late Animation<double> _expandAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppConstants.animationDuration,
    );
    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _rotationAnimation = Tween<double>(begin: 0.0, end: 0.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleExpand() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  Future<void> _openMap(String lat, String lng) async {
    final url = '${AppConstants.mapUrl}$lat,$lng';
    
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(
          Uri.parse(url),
          mode: LaunchMode.externalApplication,
        );
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not launch map'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error opening map'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _openEmail(String email) async {
    final url = '${AppConstants.emailUrl}$email';
    
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(
          Uri.parse(url),
          mode: LaunchMode.externalApplication,
        );
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not open email app'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error opening email app'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _openPhone(String phone) async {
    final url = '${AppConstants.phoneUrl}$phone';
    
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(
          Uri.parse(url),
          mode: LaunchMode.externalApplication,
        );
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not open phone app'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error opening phone app'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _openWebsite(String website) async {
    // Add https:// if not present
    String url = website;
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      url = 'https://$url';
    }
    
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(
          Uri.parse(url),
          mode: LaunchMode.externalApplication,
        );
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not open website'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error opening website'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: _isExpanded ? 1.0 : 0.0),
      duration: AppConstants.animationDuration,
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: 1.0 - (value * 0.02),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(AppSizes.borderRadius),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.05 + (value * 0.1)),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: value * 0.4),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              children: [
                // Subtle top border
                Container(
                  height: 2,
                  decoration: BoxDecoration(
                    color: AppColors.textTertiary,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(AppSizes.borderRadius),
                      topRight: Radius.circular(AppSizes.borderRadius),
                    ),
                  ),
                ),
                
                // Card content
                InkWell(
                  onTap: _toggleExpand,
                  borderRadius: BorderRadius.circular(AppSizes.borderRadius),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.paddingMedium),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeaderRow(),
                        const SizedBox(height: AppSizes.spacingSmall),
                        _buildBasicInfo(),
                      ],
                    ),
                  ),
                ),
                
                // Expanded details
                SizeTransition(
                  sizeFactor: _expandAnimation,
                  axisAlignment: -1.0,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(
                      AppSizes.paddingMedium, 
                      0, 
                      AppSizes.paddingMedium, 
                      AppSizes.paddingMedium
                    ),
                    child: Column(
                      children: [
                        const Divider(
                          color: AppColors.divider,
                          thickness: 1,
                        ),
                        const SizedBox(height: AppSizes.spacingMedium),
                        _buildExpandedDetails(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeaderRow() {
    return Row(
      children: [
        // User number
        Container(
          width: AppSizes.userNumberSize,
          height: AppSizes.userNumberSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [
                AppColors.error,
                AppColors.primary,
              ],
            ),
          ),
          child: Center(
            child: Text(
              '${widget.user.id}',
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSizes.spacingSmall),
        _buildAvatar(),
        const SizedBox(width: AppSizes.spacingSmall),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.user.name,
                style: AppTextStyles.userName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                '@${widget.user.username}',
                style: AppTextStyles.userHandle,
              ),
            ],
          ),
        ),
        RotationTransition(
          turns: _rotationAnimation,
          child: Icon(
            Icons.keyboard_arrow_down,
            color: AppColors.textTertiary,
            size: 28,
          ),
        ),
      ],
    );
  }

  Widget _buildAvatar() {
    final initials = _getInitials(widget.user.name);
    return Container(
      width: AppSizes.avatarSize,
      height: AppSizes.avatarSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.textTertiary,
        border: Border.all(
          color: AppColors.textSecondary,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 6,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Center(
        child: Text(
          initials,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _buildBasicInfo() {
    return Column(
      children: [
        _buildClickableEmail(),
        const SizedBox(height: AppSizes.spacingSmall),
        _buildInfoRow(
          icon: Icons.business_outlined,
          label: 'COMPANY',
          value: widget.user.company.name,
        ),
      ],
    );
  }

  Widget _buildClickableEmail() {
    return InkWell(
      onTap: () => _openEmail(widget.user.email),
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
      child: Container(
        padding: const EdgeInsets.all(AppSizes.paddingSmall),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
          color: Colors.white.withValues(alpha: 0.02),
        ),
        child: _buildInfoRow(
          icon: Icons.email_outlined,
          label: 'EMAIL',
          value: widget.user.email,
          valueColor: Colors.blue[300]!,
        ),
      ),
    );
  }

  Widget _buildExpandedDetails() {
    return Column(
      children: [
        _buildClickablePhone(),
        const SizedBox(height: AppSizes.spacingSmall),
        _buildWebsite(),
        const SizedBox(height: AppSizes.spacingSmall),
        _buildAddress(),
        const SizedBox(height: AppSizes.spacingSmall),
        _buildCoordinates(),
        const SizedBox(height: AppSizes.spacingMedium),
        _buildCompanyDetails(),
      ],
    );
  }

  Widget _buildClickablePhone() {
    return InkWell(
      onTap: () => _openPhone(widget.user.phone),
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
      child: Container(
        padding: const EdgeInsets.all(AppSizes.paddingSmall),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
          color: Colors.white.withValues(alpha: 0.02),
        ),
        child: _buildDetailRow(
          icon: Icons.phone_outlined,
          label: 'Phone',
          value: widget.user.phone,
          iconColor: Colors.green[400]!,
        ),
      ),
    );
  }

  Widget _buildWebsite() {
    return InkWell(
      onTap: () => _openWebsite(widget.user.website),
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
      child: Container(
        padding: const EdgeInsets.all(AppSizes.paddingSmall),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
          color: Colors.white.withValues(alpha: 0.02),
        ),
        child: _buildDetailRow(
          icon: Icons.language_outlined,
          label: 'Website',
          value: widget.user.website,
          iconColor: Colors.blue[400]!,
        ),
      ),
    );
  }

  Widget _buildAddress() {
    return _buildDetailRow(
      icon: Icons.location_on_outlined,
      label: 'Address',
      value: widget.user.address.fullAddress,
    );
  }

  Widget _buildCoordinates() {
    return InkWell(
      onTap: () => _openMap(widget.user.address.geo.lat, widget.user.address.geo.lng),
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
      child: Container(
        padding: const EdgeInsets.all(AppSizes.paddingSmall),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
          color: Colors.white.withValues(alpha: 0.02),
        ),
        child: Row(
          children: [
            Icon(
              Icons.map_outlined,
              color: Colors.blue[400],
              size: 20,
            ),
            const SizedBox(width: AppSizes.spacingSmall),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.coordinatesHint,
                    style: AppTextStyles.label.copyWith(
                      color: Colors.blue[300],
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Lat: ${widget.user.address.geo.lat}, Lng: ${widget.user.address.geo.lng}',
                    style: AppTextStyles.value,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.open_in_new,
              color: Colors.blue[400],
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompanyDetails() {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingSmall),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
        border: Border.all(
          color: AppColors.textTertiary.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.business_center_outlined,
                color: AppColors.textTertiary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                AppStrings.companyDetails,
                style: AppTextStyles.label.copyWith(
                  color: AppColors.textGrey,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.spacingSmall),
          _buildCompanyDetail(
            AppStrings.catchphrase,
            widget.user.company.catchPhrase,
          ),
          const SizedBox(height: 8),
          _buildCompanyDetail(
            AppStrings.business,
            widget.user.company.bs,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: valueColor ?? AppColors.textGrey,
          size: 18,
        ),
        const SizedBox(width: AppSizes.spacingSmall),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.label,
              ),
              const SizedBox(height: 5),
              Text(
                value,
                style: AppTextStyles.value.copyWith(
                  color: valueColor ?? AppColors.textGrey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    Color? iconColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: iconColor ?? AppColors.textTertiary,
          size: 20,
        ),
        const SizedBox(width: AppSizes.spacingSmall),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label.toUpperCase(),
                style: AppTextStyles.label,
              ),
              const SizedBox(height: 5),
              Text(
                value,
                style: AppTextStyles.value.copyWith(
                  color: AppColors.textGrey,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCompanyDetail(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.label.copyWith(
            color: AppColors.textSecondary,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTextStyles.value.copyWith(
            color: AppColors.textGrey,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  String _getInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts.first.isNotEmpty ? parts.first[0].toUpperCase() : '?';
    }
    final first = parts.first.isNotEmpty ? parts.first[0] : '';
    final last = parts.last.isNotEmpty ? parts.last[0] : '';
    final initials = '$first$last'.toUpperCase();
    return initials.isNotEmpty ? initials : '?';
  }
}
