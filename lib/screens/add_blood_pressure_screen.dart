import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myhealthlog/widgets/custom_save_button.dart';

class AddBPScreen extends StatefulWidget {
  const AddBPScreen({super.key});

  @override
  State<AddBPScreen> createState() => _AddBPScreenState();
}

class _AddBPScreenState extends State<AddBPScreen> {
  final TextEditingController _systolicController = TextEditingController();
  final TextEditingController _diastolicController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  String? selectedDay;

  final List<String> dayOptions = ['Morning', 'Afternoon', 'Evening', 'Night'];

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

  void _saveBPRecord() {
    final systolic = _systolicController.text.trim();
    final diastolic = _diastolicController.text.trim();

    if (systolic.isEmpty || diastolic.isEmpty || selectedDay == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please fill all fields")));
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Saved BP $systolic/$diastolic mmHg on ${selectedDate.toLocal().toString().split(' ')[0]} ($selectedDay)",
        ),
      ),
    );

    _systolicController.clear();
    _diastolicController.clear();
    setState(() => selectedDay = null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F23),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFF0A0F23),
        title: Text(
          'Add Blood Pressure',
          style: GoogleFonts.poppins(color: Colors.white, fontSize: 22.sp),
        ),
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // --- BP Card ---
            Card(
              color: const Color(0xFF1C1F36),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Blood Pressure (mmHg)',
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 14.sp,
                      ),
                    ),
                    12.h.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _systolicController,
                            keyboardType: TextInputType.number,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              labelText: "Systolic",
                              labelStyle: GoogleFonts.poppins(
                                color: Colors.white54,
                              ),
                              filled: true,
                              fillColor: const Color(0xFF2A2D40),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.r),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                        12.w.horizontalSpace,
                        Expanded(
                          child: TextField(
                            controller: _diastolicController,
                            keyboardType: TextInputType.number,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              labelText: "Diastolic",
                              labelStyle: GoogleFonts.poppins(
                                color: Colors.white54,
                              ),
                              filled: true,
                              fillColor: const Color(0xFF2A2D40),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.r),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            20.h.verticalSpace,

            // --- Day Picker ---
            Card(
              color: const Color(0xFF1C1F36),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select Time of Day',
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 14.sp,
                      ),
                    ),
                    10.h.verticalSpace,
                    Wrap(
                      spacing: 10.w,
                      runSpacing: 10.h,
                      children:
                          dayOptions.map((day) {
                            final bool isSelected = selectedDay == day;
                            return GestureDetector(
                              onTap: () => setState(() => selectedDay = day),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 10.h,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      isSelected
                                          ? Colors.blue
                                          : const Color(0xFF2A2D40),
                                  borderRadius: BorderRadius.circular(30.r),
                                  border: Border.all(
                                    color: Colors.blue.shade300,
                                  ),
                                ),
                                child: Text(
                                  day,
                                  style: GoogleFonts.poppins(
                                    color:
                                        isSelected
                                            ? Colors.white
                                            : Colors.white70,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                    ),
                  ],
                ),
              ),
            ),

            20.h.verticalSpace,

            // --- Date Picker ---
            Card(
              color: const Color(0xFF1C1F36),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              elevation: 4,
              child: ListTile(
                onTap: () => _pickDate(context),
                title: Text(
                  'Selected Date',
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                    fontSize: 13.sp,
                  ),
                ),
                subtitle: Text(
                  selectedDate.toLocal().toString().split(' ')[0],
                  style: GoogleFonts.poppins(color: Colors.white, fontSize: 15),
                ),
                trailing: const Icon(Icons.calendar_today, color: Colors.white),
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
