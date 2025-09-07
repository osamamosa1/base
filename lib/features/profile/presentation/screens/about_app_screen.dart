import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/locale/app_localizations.dart';
import '/core/utils/values/text_styles.dart';
import '/injection_container.dart';
import '../../../../core/utils/values/assets.dart';
import '../../../../core/widgets/gaps.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.backGround,
      appBar: AppBar(title: Text('about_app'.tr)),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Gaps.vGap25,
                Image.asset(ImgAssets.aboutAppImage),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: colors.main,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: colors.textColor, width: 1.2.r),
                  ),
                  child: Text(
                    """
              تطبيق يجمع جميع حساباتك في مكان واحد، ويتيح لك مشاركة محتواك بشكل عصري ومنظم. هدفنا هو تسهيل تجربتك الرقمية وزيادة تواصلك مع جمهورك دون الحاجة للتنقل بين التطبيقات.
              
              نحن هنا لمساعدتك في أي وقت
              
              للتواصل والدعم الفني
              البريد الإلكتروني:
              support@ramzcood.com
              WhatsApp:
              +955570101207
              """,
                    style: TextStyles.regular16(
                      color: colors.textColor,
                    ).copyWith(height: 2.3),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
