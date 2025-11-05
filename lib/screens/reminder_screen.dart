import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReminderScreen extends StatefulWidget {
  const ReminderScreen({super.key});

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
  final List<String> healthOptions = [
    'Steps',
    'Sleep',
    'Heart Rate',
    'Oxygen',
    'Blood Pressure',
  ];
  String? selectedHealthOption;

  TimeOfDay selectedTime = TimeOfDay.now();
  List<String> selectedDays = [];
  String description = '';

  final List<String> daysOfWeek = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  void _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (picked != null && picked != selectedTime) {
      setState(() => selectedTime = picked);
    }
  }

  void _toggleDay(String day) {
    setState(() {
      if (selectedDays.contains(day)) {
        selectedDays.remove(day);
      } else {
        selectedDays.add(day);
      }
    });
  }

  void _saveReminder() {
    if (selectedHealthOption == null || description.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select a health type and enter a description"),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF0A0E23),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          title: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 8.w),
              Text(
                'Reminder Set!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: Text(
            'Your reminder for "$selectedHealthOption" has been set successfully.',
            style: TextStyle(color: Colors.white70, fontSize: 14.sp),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Go back to previous screen
              },
              child: Text(
                'OK',
                style: TextStyle(color: Colors.blue, fontSize: 14.sp),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010618),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Set Reminder",
          style: TextStyle(fontSize: 18.sp, color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Select Health Option
            Text(
              "Select Type",
              style: TextStyle(fontSize: 16.sp, color: Colors.white70),
            ),
            8.h.verticalSpace,
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  dropdownColor: const Color(0xFF0A0E23),
                  iconEnabledColor: Colors.white,
                  value: selectedHealthOption,
                  hint: Text(
                    "Choose Type",
                    style: TextStyle(color: Colors.white54),
                  ),
                  items:
                      healthOptions.map((option) {
                        return DropdownMenuItem(
                          value: option,
                          child: Text(
                            option,
                            style: const TextStyle(color: Colors.white),
                          ),
                        );
                      }).toList(),
                  onChanged:
                      (value) => setState(() => selectedHealthOption = value),
                ),
              ),
            ),

            20.h.verticalSpace,

            /// Description
            Text(
              "Description",
              style: TextStyle(fontSize: 16.sp, color: Colors.white70),
            ),
            8.h.verticalSpace,
            TextFormField(
              style: const TextStyle(color: Colors.white),
              maxLines: 2,
              onChanged: (val) => description = val,
              decoration: InputDecoration(
                hintText: "E.g. Remind me to log after walk",
                hintStyle: TextStyle(color: Colors.white54),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            20.h.verticalSpace,

            /// Time Picker
            Text(
              "Time",
              style: TextStyle(fontSize: 16.sp, color: Colors.white70),
            ),
            10.h.verticalSpace,
            GestureDetector(
              onTap: _pickTime,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedTime.format(context),
                      style: TextStyle(fontSize: 16.sp, color: Colors.white),
                    ),
                    const Icon(Icons.access_time, color: Colors.white),
                  ],
                ),
              ),
            ),

            20.h.verticalSpace,

            /// Repeat Days
            Text(
              "Repeat On",
              style: TextStyle(fontSize: 16.sp, color: Colors.white70),
            ),
            10.h.verticalSpace,
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children:
                  daysOfWeek.map((day) {
                    final isSelected = selectedDays.contains(day);
                    return GestureDetector(
                      onTap: () => _toggleDay(day),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 10.h,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.blue : Colors.white10,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Text(
                          day,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.white70,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
            ),

            const Spacer(),

            /// Save Button
            PrimaryButton(label: "Save Reminder", onPressed: _saveReminder),
          ],
        ),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
