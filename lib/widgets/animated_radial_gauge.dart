import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class AnimatedRadialGauge extends StatelessWidget {
  final double value;
  final double maxValue;
  final String label;
  final String subtitle;
  final IconData icon;
  final List<Color> gradientColors;

  const AnimatedRadialGauge({
    super.key,
    required this.value,
    this.maxValue = 100,
    required this.label,
    required this.subtitle,
    required this.icon,
    this.gradientColors = const [Colors.cyanAccent, Colors.greenAccent],
  });

  @override
  Widget build(BuildContext context) {
    return SfRadialGauge(
      axes: <RadialAxis>[
        RadialAxis(
          startAngle: 180,
          endAngle: 0,
          minimum: 0,
          maximum: maxValue,
          showLabels: true,
          showTicks: true,
          radiusFactor: 0.9,
          canScaleToFit: true,
          axisLineStyle: AxisLineStyle(
            thickness: 0.15,
            thicknessUnit: GaugeSizeUnit.factor,
            color: Colors.grey.shade900,
            cornerStyle: CornerStyle.bothFlat,
          ),
          majorTickStyle: const MajorTickStyle(
            color: Colors.white,
            length: 8,
            thickness: 1.2,
          ),
          minorTickStyle: const MinorTickStyle(color: Colors.white70),
          axisLabelStyle: GaugeTextStyle(color: Colors.white, fontSize: 11.sp),
          pointers: <GaugePointer>[
            // Base arc
            RangePointer(
              value: maxValue,
              width: 0.15,
              sizeUnit: GaugeSizeUnit.factor,
              color: Colors.grey.shade800,
              enableAnimation: false,
            ),
            // Progress arc
            RangePointer(
              value: value,
              width: 0.15,
              sizeUnit: GaugeSizeUnit.factor,
              gradient: SweepGradient(
                colors: gradientColors,
                stops: const [0.4, 1],
              ),
              cornerStyle: CornerStyle.bothCurve,
              enableAnimation: true,
              animationType: AnimationType.ease,
              animationDuration: 1500,
            ),
            // Marker
            MarkerPointer(
              value: value,
              markerType: MarkerType.circle,
              color: Colors.white,
              markerHeight: 14,
              markerWidth: 14,
              borderWidth: 2,
              borderColor: gradientColors.last,
              enableAnimation: true,
              animationDuration: 1500,
            ),
          ],
          annotations: <GaugeAnnotation>[
            GaugeAnnotation(
              angle: 90,
              positionFactor: 0.1,
              widget: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 26.sp, color: gradientColors.last),
                  SizedBox(height: 6.h),
                  Text(
                    '${value.toInt()}%',
                    style: TextStyle(
                      fontSize: 26.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: const [
                        Shadow(
                          offset: Offset(0, 2),
                          blurRadius: 4,
                          color: Colors.black45,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
