import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:flutter/material.dart';

class FilterBottomSheetContentWidget extends StatefulWidget {
  const FilterBottomSheetContentWidget({super.key});

  @override
  State<FilterBottomSheetContentWidget> createState() =>
      _FilterBottomSheetContentState();
}

class _FilterBottomSheetContentState extends State<FilterBottomSheetContentWidget> {
  double _currentValue = 20;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            child: Container(
              decoration: BoxDecoration(
                color: PrimaryColors.whiteColor,
                borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                border: Border.all(color: PrimaryColors.lightGray),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Distance",
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: PrimaryColors.darkBlack,
                                  )),
                          Text("Clear",
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: PrimaryColors.darkGreenColor,
                                  )),
                        ],
                      ),
                    ),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: PrimaryColors.darkGreenColor,
                        inactiveTrackColor: Colors.grey[300],
                        thumbColor: PrimaryColors.darkGreenColor,
                        overlayColor: Colors.transparent,
                        trackHeight: 4.0,
                        showValueIndicator: ShowValueIndicator.always,
                        valueIndicatorColor: PrimaryColors.darkGreenColor,
                        valueIndicatorTextStyle: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                      child: Slider(
                        value: _currentValue,
                        min: 0,
                        max: 100,
                        divisions: 100,
                        label: _currentValue.toInt().toString(),
                        onChanged: (value) {
                          setState(() {
                            _currentValue = value;
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("min",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: PrimaryColors.darkBlack)),
                          Text("max",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: PrimaryColors.darkBlack)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            child: Container(
              decoration: BoxDecoration(
                color: PrimaryColors.whiteColor,
                borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                border: Border.all(color: PrimaryColors.lightGray),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 10.0, right: 10.0, top: 10.0, bottom: 10.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Ratings",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    color: PrimaryColors.darkBlack,
                                    fontWeight: FontWeight.w600)),
                        Text("Clear",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: PrimaryColors.darkGreenColor)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Radio(
                          value: 1,
                          groupValue: 1,
                          activeColor: PrimaryColors.darkGreenColor,
                          visualDensity: const VisualDensity(horizontal: -4.0),
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          onChanged: (value) {},
                        ),
                        const SizedBox(width: 5),
                        Icon(Icons.star, size: 15, color: PrimaryColors.starColor),
                        const SizedBox(width: 2),
                        Text("4.6",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: PrimaryColors.darkBlack)),
                        const SizedBox(width: 3),
                        Text("(201)",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: PrimaryColors.darkBlack)),
                      ],
                    ),
                    Row(
                      children: [
                        Radio(
                          value: 2,
                          groupValue: 2,
                          activeColor: PrimaryColors.darkGreenColor,
                          visualDensity: const VisualDensity(horizontal: -4.0),
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          onChanged: (value) {},
                        ),
                        const SizedBox(width: 5),
                        Icon(Icons.star, size: 15, color: PrimaryColors.starColor),
                        const SizedBox(width: 2),
                        Text("4",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: PrimaryColors.darkBlack)),
                        const SizedBox(width: 3),
                        Text("(20)",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: PrimaryColors.darkBlack)),
                      ],
                    ),
                    Row(
                      children: [
                        Radio(
                          value: 3,
                          groupValue: 3,
                          activeColor: PrimaryColors.darkGreenColor,
                          visualDensity: const VisualDensity(horizontal: -4.0),
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          onChanged: (value) {},
                        ),
                        const SizedBox(width: 5),
                        Icon(Icons.star, size: 15, color: PrimaryColors.starColor),
                        const SizedBox(width: 2),
                        Text("All rating",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: PrimaryColors.darkBlack)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
