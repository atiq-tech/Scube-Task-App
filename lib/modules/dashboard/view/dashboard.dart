import 'package:flutter/material.dart';
import 'package:scube_task_app/core/constants/app_colors.dart';
import 'package:scube_task_app/core/utils/icons.dart';
import 'package:scube_task_app/modules/dashboard/view/dashboard_two.dart';
import 'package:scube_task_app/modules/main_screens/screen_one.dart';
import 'package:scube_task_app/widgets/custom_appbar.dart';

class ScmElectricityScreen extends StatefulWidget {
  const ScmElectricityScreen({super.key});

  @override
  State<ScmElectricityScreen> createState() => _ScmElectricityScreenState();
}

class _ScmElectricityScreenState extends State<ScmElectricityScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
        appBar: const CustomAppBar(
        title: 'SCM',
        backgroundColor: AppColors.titleColor,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            children: [
             
              Container(
                margin: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.titleColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: AppColors.borderColor, width: 2),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 4),
                  ],
                ),
                height: MediaQuery.of(context).size.height * 0.7,
                child: Column(
                  children: [
                    /// TAB BAR (ATTACHED)
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                      child: TabBar(
                        controller: _tabController,
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicatorPadding: EdgeInsets.zero,
                        labelPadding: EdgeInsets.zero,
                        indicator: BoxDecoration(
                          color: const Color(0xff2F6BFF),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8),
                          ),
                        ),
                        labelColor: Colors.white,
                        unselectedLabelColor: Colors.black54,
                        tabs: const [
                          Tab(height: 42, text: 'Summery'),
                          Tab(height: 42, text: 'SLD'),
                          Tab(height: 42, text: 'Data'),
                        ],
                      ),
                    ),

                    /// FULL WIDTH LINE (NO PADDING)
                    Container(
                      width: double.infinity,
                      height: 1,
                      color: AppColors.bgColor,
                    ),

                    /// TAB VIEW
                    Expanded(
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          /// SUMMARY TAB
                          SingleChildScrollView(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const Center(
                                  child: Text(
                                    'Electricity',
                                    style: TextStyle(
                                        fontSize: 16,
                                        color: AppColors.dividerolor,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  width: double.infinity,
                                  height: 1,
                                  color: AppColors.dividerolor,
                                ),
                                const SizedBox(height: 17),

                                Center(
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      SizedBox(
                                        width: 150,
                                        height: 150,
                                        child: CircularProgressIndicator(
                                          value: 1.0, 
                                          strokeWidth: 25,
                                          backgroundColor: AppColors.circleColor, 
                                          valueColor: const AlwaysStoppedAnimation(
                                           AppColors.circleColor, 
                                          ),
                                        ),
                                      ),
                                      Container(
                                        height: 42,
                                        width: 67,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisSize: MainAxisSize.min,
                                          children: const [
                                            Text(
                                              'Total Power',
                                              style: TextStyle(fontWeight: FontWeight.w400,fontSize: 12, color: AppColors.textColor),
                                            ),
                                            Text(
                                              '5.53 kw',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.textColor
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),


                                const SizedBox(height: 20),

                                 Padding(
                                   padding: const EdgeInsets.symmetric(horizontal: 26),
                                   child: Container(
                                    width: 254,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: const Color.fromARGB(255, 194, 215, 231),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      children: [
                                        // SOURCE (LEFT - START)
                                        Container(
                                          width: 127,
                                          height: 32,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: const Color(0xff2F7DE1),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: const Text(
                                            'Source',
                                            style: TextStyle(
                                              color: AppColors.titleColor,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                   
                                        // LOAD (RIGHT)
                                        Container(
                                          width: 127,
                                          height: 32,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: const Text(
                                            'Load',
                                            style: TextStyle(
                                              color: AppColors.rowIconColor,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                                                   ),
                                 ),
                                 const SizedBox(height: 10),
                                Container(
                                  width: double.infinity,
                                  height: 1,
                                  color: AppColors.dividerolor,
                                ),
                                const SizedBox(height: 17),

                                 GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const ScreenOne(),
                                      ),
                                    );
                                  },
                                  child: _dataCard(
                                    imagePath: 'assets/icons/dr.png',
                                    icon: Icons.solar_power,
                                    title: 'Data View',
                                    status: 'Active',
                                    d1: '55505.63',
                                    d2: '58805.63',
                                  ),
                                ),
                                _dataCard(
                                  imagePath: 'assets/icons/dt.png',
                                  icon: Icons.battery_charging_full,
                                  title: 'Data Type 2',
                                  status: 'Active',
                                  d1: '55505.63',
                                  d2: '58805.63',
                                ),
                                _dataCard(
                                  imagePath: 'assets/icons/dtr.png',
                                  icon: Icons.power_off,
                                  title: 'Data Type 3',
                                  status: 'Inactive',
                                  d1: '55505.63',
                                  d2: '58805.63',
                                  inactive: true,
                                ),
                              ],
                            ),
                          ),

                          /// SLD TAB
                          const Center(child: Text('SLD')),

                          /// DATA TAB
                          const Center(child: Text('Data')),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              /// BOTTOM GRID
              Container(
                margin: const EdgeInsets.all(12),
                child: GridView.builder(
                  itemCount: iconList.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 4,
                    crossAxisSpacing: 18,
                    childAspectRatio: 3.5,
                  ),
                  itemBuilder: (context, index) {
                    return _BottomItem(
                      imagePath: iconList[index],
                      label: labelList[index],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dataCard({
    required String imagePath, 
    required IconData icon,
    required String title,
    required String status,
    required String d1,
    required String d2,
    bool inactive = false,
  }) {
    return Container(
      height: 71,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.only(left: 10,right: 10,top: 5),
      decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(
        color: AppColors.borderColor,
        width: 2,
      ),
      boxShadow: const [
        BoxShadow(color: Colors.black12, blurRadius: 4),
      ],
      color: title == "Data Type 3"
          ? null
          : AppColors.dataCardColor,
      gradient: title == "Data Type 3"
          ? const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        AppColors.dataCardColor, 
        AppColors.dataCardColor, 
        AppColors.dataCardColor, 
        Color.fromARGB(255, 93, 129, 172),   
      ],
      ): null,
      ),

      child: Row(
        children: [
           Image.asset(
          imagePath,
          width: 28,
          height: 28,
          color: inactive ? Colors.grey : null,
        ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    title == "Data Type 2" ? 
                    Container(height: 12,width: 12,
                     decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      color: AppColors.container1Color
                    ),
                                  
                    )
                    :Container(height: 12,width: 12,
                      decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      color: AppColors.containerColor
                    ),
                    ),
                    const SizedBox(width: 6),
                    Text(title,
                        style: const TextStyle(
                          color: AppColors.textColor,
                          fontSize: 14,
                            fontWeight: FontWeight.w500)),
                    const SizedBox(width: 6),
                    Text('($status)',
                        style: TextStyle(
                          fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: inactive
                                ? AppColors.inactiveColor
                                : AppColors.loginMain)),
                  ],
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Text('Data 1    : ',style: TextStyle(
                    color: AppColors.rowIconColor,
                    fontSize: 12,
                      fontWeight: FontWeight.w400),),
                    Text('$d1',style: TextStyle(
                    color: AppColors.textColor,
                    fontSize: 12,
                      fontWeight: FontWeight.w400),),
                  ],
                ),
                 Row(
                  children: [
                    Text('Data 2    : ',style: TextStyle(
                    color: AppColors.rowIconColor,
                    fontSize: 12,
                      fontWeight: FontWeight.w400),),
                    Text('$d2',style: TextStyle(
                    color: AppColors.textColor,
                    fontSize: 12,
                      fontWeight: FontWeight.w400),),
                  ],
                ),
              ],
            ),
          ),
           Image.asset(
            "assets/icons/back.png",
            width: 24,
            height: 24,
          ),
        ],
      ),
    );
  }
}

class _BottomItem extends StatelessWidget {
  final String imagePath;
  final String label;

  const _BottomItem(
      {Key? key, required this.imagePath, required this.label})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => const NoDataScreen()),
        );
      },
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Colors.grey, width: 1),
        ),
        child: Row(
          children: [
            const SizedBox(width: 10),
            Image.asset(imagePath, width: 24, height: 24),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.rowIconColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}




