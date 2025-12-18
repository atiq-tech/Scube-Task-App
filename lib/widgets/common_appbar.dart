import 'package:flutter/material.dart';
import 'package:scube_task_app/core/constants/app_colors.dart';
import 'package:scube_task_app/modules/dashboard/view/dashboard.dart';

class CommonAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;
  final bool showNotification;
  final Color backgroundColor;

  const CommonAppbar({
    super.key,
    required this.title,
    this.onBack,
    this.showNotification = true,
    this.backgroundColor = AppColors.titleColor,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
        preferredSize: const Size.fromHeight(360),
      child: AppBar(
        backgroundColor: backgroundColor,
        elevation: 1,
        leading: GestureDetector(
          onTap: onBack ?? () => 
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Dashboard(),
              ),
            ),
          child: const Icon(Icons.arrow_back,size: 24, color: AppColors.textColor),
        ),
        title: Text(
          title,
          style: const TextStyle(color: AppColors.textColor,fontSize: 16,fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          if (showNotification)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(
                    Icons.notifications_none,
                    color: AppColors.rowIconColor,
                    size: 26,
                  ),
                  Positioned(
                    top: 2,
                    right: 5,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Color(0xffDF2222),
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 10,
                        minHeight: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}