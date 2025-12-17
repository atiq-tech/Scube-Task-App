import 'package:flutter/material.dart';
import 'package:scube_task_app/core/constants/app_colors.dart';
import 'package:scube_task_app/modules/main_screens/screen_four.dart';
import 'package:scube_task_app/widgets/custom_appbar.dart';
import 'package:scube_task_app/widgets/energy_circle1.dart';

class ScreenThree extends StatefulWidget {
  const ScreenThree({super.key});

  @override
  State<ScreenThree> createState() => _ScreenThreeState();
}

class _ScreenThreeState extends State<ScreenThree> {
bool isIconClick= false;

@override
  void initState() {
    isIconClick = true;
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const CustomAppBar(
          title: 'SCM',
          backgroundColor: AppColors.titleColor,
        ),
        backgroundColor:AppColors.bgColor,
        body: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 80),
                    color: AppColors.bgColor,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 15,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                          color: const Color.fromARGB(255, 144, 158, 175),
                          width: 2),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(28),
                        topRight: Radius.circular(28),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 25),
                          SizedBox(
                            width: 160,
                            height: 130,
                            child: CustomPaint(
                              size: const Size(200, 200),
                              painter: EnergyCircle1(
                                backgroundColor: const Color.fromARGB(255, 235, 241, 241),
                              ),
                            ),
                          ),
                          SizedBox(height: 15),
                        
                          Container(
                    width: 312,height: 240,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:  BorderRadius.circular(8),
                      border:isIconClick == true?  Border.all(
                      color: const Color.fromARGB(255, 144, 175, 160),
                      width: 1):null,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                      Container(
                      width: 312,height: 39,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                            color: const Color.fromARGB(255, 144, 158, 175),
                            width: 1),
                        borderRadius:  BorderRadius.circular(8)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                            Image.asset(
                          "assets/icons/Vector.png",
                          width: 24,
                          height: 24,
                        ),
                          Text(
                            'Data & Cost Info',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          ],),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                isIconClick = !isIconClick;
                              });
                            },
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: const BoxDecoration(
                                color: AppColors.loginMain,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                isIconClick
                                    ? Icons.keyboard_double_arrow_up_rounded
                                    : Icons.keyboard_double_arrow_down_rounded,
                                color: AppColors.dataCardColor,
                                size: 18,
                              ),
                            ),
                          )
                        ],
                      ),
                      ),
                       isIconClick == true? Container(
                          height: 213,
                          width: 312,
                          padding: EdgeInsets.only(left: 15,right: 10,top: 20),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                buildDataCostRow(
                                    dataLabel: 'Data 1',
                                    costLabel: 'Cost 1',
                                    dataValue: '2798.50 (29.53%)',
                                    costValue: '35689 ৳',
                                  ),
                                  const SizedBox(height: 6),
                            
                                  buildDataCostRow(
                                    dataLabel: 'Data 2',
                                    costLabel: 'Cost 2',
                                    dataValue: '2798.50 (29.53%)',
                                    costValue: '35689 ৳',
                                  ),
                                  const SizedBox(height: 6),
                            
                                  buildDataCostRow(
                                    dataLabel: 'Data 3',
                                    costLabel: 'Cost 3',
                                    dataValue: '2798.50 (29.53%)',
                                    costValue: '35689 ৳',
                                  ),
                                  const SizedBox(height: 6),
                            
                                  buildDataCostRow(
                                    dataLabel: 'Data 4',
                                    costLabel: 'Cost 4',
                                    dataValue: '2798.50 (29.53%)',
                                    costValue: '35689 ৳',
                                  ),
                                  ],
                                  ),
                          ),
                        ):Container(),
                              ],
                              ),
                    ),
                            )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Positioned(
              top: 20,
              left: 20,
              right: 20,
              child: Container(
                height: 48,
                width: 312, 
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                  color: const Color.fromARGB(255, 144, 158, 175),
                  width: 1),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Data View
                      Row(
                        children: [
                          Radio(
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                            fillColor:MaterialStateColor.resolveWith((states) => AppColors.rowIconColor,),
                            value: true,
                            groupValue: true,
                            onChanged: null, // disabled
                            activeColor: AppColors.rowIconColor, // filled color
                          ),
                          const SizedBox(width: 5),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ScreenFour(),
                                ),
                              );
                            },
                            child: Text(
                              'Data View',
                              style: TextStyle(
                                  fontSize: 16,
                                  color: AppColors.rowIconColor,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Radio(
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                            fillColor:MaterialStateColor.resolveWith((states) => AppColors.containerColor,),
                            value: true,
                            groupValue: true,
                            onChanged: null, // disabled
                            activeColor: AppColors.containerColor, // filled color
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Revenue View',
                            style: TextStyle(
                                fontSize: 16,
                                color: AppColors.containerColor,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ],
                                    ),
                  )
                ),
              ),
            ),
          ],
        ),
    );
  }
}

Widget buildDataCostRow({
  required String dataLabel,
  required String costLabel,
  required String dataValue,
  required String costValue,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Text(
            '$dataLabel   : ',
            style: const TextStyle(
              color: AppColors.rowIconColor,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            dataValue,
            style: const TextStyle(
              color: AppColors.textColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      Row(
        children: [
          Text(
            '$costLabel   : ',
            style: const TextStyle(
              color: AppColors.rowIconColor,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            costValue,
            style: const TextStyle(
              color: AppColors.textColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ],
  );
}

