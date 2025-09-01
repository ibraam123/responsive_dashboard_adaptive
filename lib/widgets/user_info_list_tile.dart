import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_dashboard_adaptive/utils/app_styles.dart';


class UserInfoListTile extends StatelessWidget {
  const UserInfoListTile({super.key, required this.title, required this.subtitle, required this.icon});
  final String title;
  final String subtitle;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xfffafafa),
      elevation: 0,
      child: ListTile(
        leading: SvgPicture.asset(
          icon,
          width: 24,
          height: 30,
        ),
        title: Text(title , style: AppStyles.semiBold,),
        subtitle: Text(subtitle , style: AppStyles.regular12,),
      ),
    );
  }
}
