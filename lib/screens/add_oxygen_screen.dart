import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myhealthlog/widgets/custom_save_button.dart';

class AddOxygenScreen extends StatefulWidget {
  const AddOxygenScreen({super.key});

  @override
  State<AddOxygenScreen> createState() => _AddOxygenScreenState();
}

class _AddOxygenScreenState extends State<AddOxygenScreen> {
  final TextEditingController _oxygenController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  String? selectedDay;

  final List<String> dayOptions = ['Morning', 'Afternoon', 'Evening', 'Night'];
  final List<int> oxygenChips = [92, 94, 96, 97, 98, 99, 100];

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
          'Add Oxygen Level',
          style: GoogleFonts.poppins(color: Colors.white, fontSize: 22.sp),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Oxygen Input
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1D2F),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Oxygen Level (%)",
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: 14.sp,
                    ),
                  ),
                  8.h.verticalSpace,
                  TextField(
                    controller: _oxygenController,
                    keyboardType: TextInputType.number,
                    style: GoogleFonts.poppins(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "e.g. 97",
                      hintStyle: GoogleFonts.poppins(color: Colors.grey),
                      border: InputBorder.none,
                    ),
                  ),
                ],
              ),
            ),

            14.h.verticalSpace,

            // Quick Oxygen Chips
            Wrap(
              spacing: 10.w,
              children:
                  oxygenChips.map((value) {
                    return ChoiceChip(
                      label: Text('$value%'),
                      labelStyle: GoogleFonts.poppins(
                        color:
                            _oxygenController.text == '$value'
                                ? Colors.white
                                : Colors.white70,
                      ),
                      selected: _oxygenController.text == '$value',
                      selectedColor: Colors.blue,
                      onSelected: (_) {
                        setState(
                          () => _oxygenController.text = value.toString(),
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

            // Day Selection
            Text(
              "Select Day",
              style: GoogleFonts.poppins(
                color: Colors.white70,
                fontSize: 14.sp,
              ),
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

            // Date Picker
            Text(
              "Select Date",
              style: GoogleFonts.poppins(
                color: Colors.white70,
                fontSize: 14.sp,
              ),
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

            CustomSaveButton(onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
