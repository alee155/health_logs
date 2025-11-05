import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:myhealthlog/widgets/custom_save_button.dart';

class AddSleepScreen extends StatefulWidget {
  const AddSleepScreen({super.key});

  @override
  State<AddSleepScreen> createState() => _AddSleepScreenState();
}

class _AddSleepScreenState extends State<AddSleepScreen> {
  final TextEditingController _sleepController = TextEditingController();
  DateTime selectedDate = DateTime.now();

  final List<String> weekdays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  /// Align selected date with tapped weekday
  void _selectDay(String day) {
    DateTime today = DateTime.now();
    int targetWeekday = weekdays.indexOf(day) + 1;

    int diff = targetWeekday - today.weekday;
    DateTime newDate = today.add(Duration(days: diff));

    // Clamp to today or earlier
    if (newDate.isAfter(today)) {
      newDate = newDate.subtract(const Duration(days: 7));
    }

    setState(() {
      selectedDate = newDate;
    });
  }

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(data: ThemeData.dark(), child: child!);
      },
    );
    if (picked != null && picked != selectedDate) {
      setState(() => selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010618),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFF010618),
        title: Text(
          'Add Sleep',
          style: GoogleFonts.poppins(color: Colors.white, fontSize: 22.sp),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Day',
              style: GoogleFonts.poppins(color: Colors.white, fontSize: 14.sp),
            ),
            10.h.verticalSpace,
            SizedBox(
              height: 40.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: weekdays.length,
                itemBuilder: (context, index) {
                  final day = weekdays[index];
                  final isSelected = selectedDate.weekday == index + 1;

                  return GestureDetector(
                    onTap: () => _selectDay(day),
                    child: Container(
                      margin: EdgeInsets.only(right: 10.w),
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color:
                            isSelected ? Colors.blue : const Color(0xFF1A1D2F),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Center(
                        child: Text(
                          day,
                          style: GoogleFonts.poppins(
                            color: isSelected ? Colors.white : Colors.grey,
                            fontSize: 13.sp,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            20.h.verticalSpace,
            Text(
              'Hours of Sleep',
              style: GoogleFonts.poppins(color: Colors.white, fontSize: 14.sp),
            ),
            10.h.verticalSpace,
            TextField(
              controller: _sleepController,
              keyboardType: TextInputType.number,
              style: GoogleFonts.poppins(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'e.g. 7.5',
                hintStyle: GoogleFonts.poppins(color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFF1A1D2F),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            20.h.verticalSpace,
            Text(
              'Select Date',
              style: GoogleFonts.poppins(color: Colors.white, fontSize: 14.sp),
            ),
            10.h.verticalSpace,
            GestureDetector(
              onTap: () => _pickDate(context),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1D2F),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      DateFormat('yyyy-MM-dd').format(selectedDate),
                      style: GoogleFonts.poppins(color: Colors.white),
                    ),
                    const Icon(Icons.calendar_today, color: Colors.white),
                  ],
                ),
              ),
            ),
            const Spacer(),
            CustomSaveButton(onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
