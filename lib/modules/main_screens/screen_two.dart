import 'package:flutter/material.dart';
import 'package:scube_task_app/core/constants/app_colors.dart';
import 'package:scube_task_app/widgets/custom_appbar.dart';

class ScreenTwo extends StatelessWidget {
  const ScreenTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F4F8),
      appBar: const CustomAppBar(
          title: 'SCM',
          backgroundColor: AppColors.titleColor,
        ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            /// Data / Revenue
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [
                  _topBtn("Data View", true),
                  _topBtn("Revenue View", false),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// Gauge
            Container(
              height: 200,
              decoration: _card(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.donut_large, size: 120, color: Colors.blue),
                  SizedBox(height: 8),
                  Text("57.00",
                      style:
                          TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  Text("kWh/Sqft"),
                ],
              ),
            ),

            const SizedBox(height: 12),

            /// Radio
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.radio_button_off),
                SizedBox(width: 6),
                Text("Today Data"),
                SizedBox(width: 20),
                Icon(Icons.radio_button_checked, color: Colors.blue),
                SizedBox(width: 6),
                Text("Custom Date Data"),
              ],
            ),

            const SizedBox(height: 12),

            /// Date Row
            Row(
              children: [
                _dateBox("From Date"),
                const SizedBox(width: 10),
                _dateBox("To Date"),
                const SizedBox(width: 10),
                Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.search, color: Colors.white),
                ),
              ],
            ),

            const SizedBox(height: 16),

            _energyCard("20.05 kw"),

            const SizedBox(height: 12),

            _dataTile("Data A", "2798.50 (29.53%)", "35689 ৳"),
            _dataTile("Data B", "72598.50 (35.39%)", "5259689 ৳"),
            _dataTile("Data C", "6598.36 (83.90%)", "5698756 ৳"),
            _dataTile("Data D", "6598.26 (36.59%)", "356987 ৳"),
          ],
        ),
      ),
    );
  }

  Widget _topBtn(String text, bool active) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: active ? Colors.blue : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Center(
          child: Text(text,
              style: TextStyle(
                  color: active ? Colors.white : Colors.black54)),
        ),
      ),
    );
  }

  Widget _dateBox(String text) {
    return Expanded(
      child: Container(
        height: 45,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: const TextStyle(color: Colors.black54)),
            const Icon(Icons.calendar_today, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _energyCard(String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _card(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Energy Chart",
              style: TextStyle(fontWeight: FontWeight.w600)),
          Text(value,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue)),
        ],
      ),
    );
  }

  Widget _dataTile(String title, String data, String cost) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: _card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text("Data : $data"),
          Text("Cost : $cost"),
        ],
      ),
    );
  }

  BoxDecoration _card() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(color: Colors.black12, blurRadius: 4),
      ],
    );
  }
}
