import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScoreCard extends StatefulWidget {
  final double score;
  const ScoreCard({Key? key, required this.score}) : super(key: key);

  @override
  State<ScoreCard> createState() => _ScoreCardState();
}

class _ScoreCardState extends State<ScoreCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double previousScore = 0.0;

  @override
  void initState() {
    super.initState();
    final progress = (widget.score / 100).clamp(0.0, 1.0);
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2550),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.0, end: progress).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant ScoreCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.score != oldWidget.score) {
      final progress = (widget.score / 100).clamp(0.0, 1.0);
      _animation = Tween<double>(begin: _animation.value, end: progress).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOut),
      );
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xffE9E9EA), width: 1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Reliability Score",
                style: TextStyle(
                  fontSize: 16.sp,
                  color: const Color(0xff070707),
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(width: 8.w),
              Icon(Icons.info_outline, size: 18.sp, color: Colors.grey),
              Spacer(),
              Text(
                "${widget.score.toInt()}/100",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xff070707),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return LinearProgressIndicator(
                  value: _animation.value,
                  backgroundColor: Colors.grey.shade200,
                  color: const Color(0xff2D9CDB),
                  minHeight: 8.h,
                );
              },
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Text(
                "Current",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff777980),
                ),
              ),
              Spacer(),
              Image.asset(
                "assets/icons/clock.png",
                height: 18.sp,
                color: const Color(0xff299C46),
              ),
              SizedBox(width: 4.w),
              Text(
                "Top Lemur",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff777980),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
