import 'package:flutter/material.dart';
import 'package:scube_task_app/core/constants/app_colors.dart';
import 'package:scube_task_app/widgets/custom_appbar.dart';

class NoDataScreen extends StatelessWidget {
  const NoDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: const CustomAppBar(
          title: 'SCM',
          backgroundColor: AppColors.titleColor,
        ),
      body: Center(
        child: Container(
          width: 312,
          height: 700,
          decoration: BoxDecoration(
            color: AppColors.titleColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children:  [
              Image.asset(
                'assets/images/nodataimg.png',
                width: 259,
                height: 193,
                fit: BoxFit.cover,
              ),
              Text(
                "No data is here,\n  please wait.",
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.hintColor,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}