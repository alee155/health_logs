import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AddHeartRateScreen extends StatefulWidget {
  const AddHeartRateScreen({super.key});

  @override
  State<AddHeartRateScreen> createState() => _AddHeartRateScreenState();
}

class _AddHeartRateScreenState extends State<AddHeartRateScreen> {
  final TextEditingController _heartRateController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  String? selectedDay;
  final List<String> dayOptions = ['Morning', 'Afternoon', 'Evening', 'Night'];
  final List<int> heartRateChips = [60, 70, 80, 90, 100, 110, 120];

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

  void _saveHeartRateRecord() {
    final heartRate = _heartRateController.text.trim();
    if (heartRate.isEmpty || selectedDay == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter heart rate and select day")),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Saved $heartRate bpm on ${selectedDate.toLocal().toString().split(' ')[0]} ($selectedDay)",
        ),
      ),
    );

    _heartRateController.clear();
    setState(() => selectedDay = null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010618),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFF010618),
        title: Text(
          'Add Heart Rate',
          style: GoogleFonts.poppins(color: Colors.white, fontSize: 22.sp),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Heart Rate (bpm)',
              style: GoogleFonts.poppins(color: Colors.white, fontSize: 14.sp),
            ),
            10.h.verticalSpace,
            TextField(
              controller: _heartRateController,
              keyboardType: TextInputType.number,
              style: GoogleFonts.poppins(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'e.g. 75',
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFF1A1D2F),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            12.h.verticalSpace,
            Wrap(
              spacing: 10.w,
              children:
                  heartRateChips.map((value) {
                    return ChoiceChip(
                      label: Text('$value'),
                      labelStyle: GoogleFonts.poppins(
                        color:
                            _heartRateController.text == '$value'
                                ? Colors.white
                                : Colors.white70,
                      ),
                      selected: _heartRateController.text == '$value',
                      selectedColor: Colors.blue,
                      onSelected: (_) {
                        setState(
                          () => _heartRateController.text = value.toString(),
                        );
                      },
                      backgroundColor: const Color(0xFF1A1D2F),
                      shape: StadiumBorder(
                        side: BorderSide(color: Colors.grey.shade700),
                      ),
                    );
                  }).toList(),
            ),
            20.h.verticalSpace,
            Text(
              'Select Day',
              style: GoogleFonts.poppins(color: Colors.white, fontSize: 14.sp),
            ),
            10.h.verticalSpace,
            Wrap(
              spacing: 10.w,
              children:
                  dayOptions.map((day) {
                    return ChoiceChip(
                      label: Text(day),
                      labelStyle: GoogleFonts.poppins(
                        color:
                            selectedDay == day ? Colors.white : Colors.white70,
                      ),
                      selected: selectedDay == day,
                      selectedColor: Colors.blue,
                      onSelected: (_) => setState(() => selectedDay = day),
                      backgroundColor: const Color(0xFF1A1D2F),
                      shape: StadiumBorder(
                        side: BorderSide(color: Colors.grey.shade700),
                      ),
                    );
                  }).toList(),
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
                      selectedDate.toLocal().toString().split(' ')[0],
                      style: GoogleFonts.poppins(color: Colors.white),
                    ),
                    const Icon(Icons.calendar_today, color: Colors.white),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveHeartRateRecord,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  "Save",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
