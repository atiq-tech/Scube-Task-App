import 'package:flutter/material.dart';
import 'package:scube_task_app/core/constants/app_colors.dart';
import 'package:scube_task_app/modules/main_screens/screen_four.dart';
import 'package:scube_task_app/modules/main_screens/screen_two_three.dart';
import 'package:scube_task_app/widgets/common_appbar.dart';
import 'package:scube_task_app/widgets/energy_circle2.dart';

class ScreenOne extends StatefulWidget {
  const ScreenOne({super.key});

  @override
  State<ScreenOne> createState() => _ScreenOneState();
}

class _ScreenOneState extends State<ScreenOne> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const CommonAppbar(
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
                              painter: EnergyCircle2(
                                backgroundColor: AppColors.pichartColor,
                                valueText: '55.00',
                                unitText: 'kWh/Sqft',
                                progress: 0.6, 
                              ),
                            ),
                          ),

                          SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children:  [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: AppColors.containerColor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    'Today Data',
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: AppColors.containerColor,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                              SizedBox(width: 25),
                              Row(
                              mainAxisSize: MainAxisSize.min, 
                              children: [
                                 Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: AppColors.rowIconColor,
                                      shape: BoxShape.circle,
                                    ),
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
                                    'Custom Data Data',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: AppColors.rowIconColor,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                              )
                            ],
                          ),
                          SizedBox(height: 20),
                          Container(
                          width: 312,height: 267,
                          padding: const EdgeInsets.only(left: 4,right: 4,top: 20,bottom: 5),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                color: const Color.fromARGB(255, 144, 158, 175),
                                width: 1),
                            borderRadius:  BorderRadius.circular(8)
                          ),
                          child: Column(children: [
                          Container(
                          width: 249,height: 39,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                            Text(
                            'Energy Chart',
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColors.textColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '5.53 kw',
                            style: const TextStyle(
                              fontSize: 32,
                              color: AppColors.textColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          ],),
                          ),

                          SizedBox(height: 15),
                          buildDataCardRow(
                            circleLabel: 'Data A',
                            circleColor: AppColors.circleColor,
                            dataLabel1: 'Data',
                            dataValue1: '2798.50 (29.53%)',
                            dataLabel2: 'Cost',
                            dataValue2: '35689 ৳',
                          ),

                          SizedBox(height: 5),
                          buildDataCardRow(
                            circleLabel: 'Data B',
                            circleColor: Color(0xff7BD7FF),
                            dataLabel1: 'Data',
                            dataValue1: '72598.50 (35.39%)',
                            dataLabel2: 'Cost',
                            dataValue2: '5259689 ৳',
                          ),
                          
                          SizedBox(height: 5),
                          buildDataCardRow(
                            circleLabel: 'Data C',
                            circleColor: Color(0xff9747FF),
                            dataLabel1: 'Data',
                            dataValue1: '6598.36 (83.90%)',
                            dataLabel2: 'Cost',
                            dataValue2: '5698756 ৳',
                          ),
                          
                        SizedBox(height: 5),
                        buildDataCardRow(
                            circleLabel: 'Data D',
                            circleColor:Color(0xffFF9A00),
                            dataLabel1: 'Data',
                            dataValue1: '6598.26 (36.59%)',
                            dataLabel2: 'Cost',
                            dataValue2: '356987 ৳',
                          ),
                          ],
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
                      
                      Row(
                        children: [
                          Radio(
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                            fillColor:MaterialStateColor.resolveWith((states) => AppColors.containerColor,),
                            value: true,
                            groupValue: true,
                            onChanged: null, 
                            activeColor: AppColors.containerColor, 
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Data View',
                            style: TextStyle(
                                fontSize: 16,
                                color: AppColors.containerColor,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Radio(
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                            fillColor:MaterialStateColor.resolveWith((states) => AppColors.rowIconColor,),
                            value: true,
                            groupValue: true,
                            onChanged: null, 
                            activeColor: AppColors.rowIconColor, 
                          ),
                          const SizedBox(width: 5),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ScreenTwoThree(),
                                ),
                              );
                            },
                            child: Text(
                              'Revenue View',
                              style: TextStyle(
                                  fontSize: 16,
                                  color: AppColors.rowIconColor,
                                  fontWeight: FontWeight.w600),
                            ),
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
Widget buildDataCardRow({
  required String circleLabel,
  required Color circleColor,
  required String dataLabel1,
  required String dataValue1,
  required String dataLabel2,
  required String dataValue2,
  Color textColor = AppColors.textColor,
  Color rowIconColor = AppColors.rowIconColor,
  Color dividerColor = AppColors.bgColor,
  double width = 296,
  double height = 42,
}) {
  return Container(
    width: width,
    height: height,
    padding: const EdgeInsets.only(left: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(
        color: const Color.fromARGB(255, 144, 158, 175),
        width: 1,
      ),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: circleColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  circleLabel,
                  style: TextStyle(
                    fontSize: 14,
                    color: textColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 5),
            Container(width: 1.5, height: 30, color: dividerColor),
            const SizedBox(width: 5),
            SizedBox(
              width: 157,
              height: 34,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Text(
                          '$dataLabel1    : ',
                          style: TextStyle(
                            color: rowIconColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          dataValue1,
                          style: TextStyle(
                            color: textColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          '$dataLabel2    : ',
                          style: TextStyle(
                            color: rowIconColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          dataValue2,
                          style: TextStyle(
                            color: textColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

