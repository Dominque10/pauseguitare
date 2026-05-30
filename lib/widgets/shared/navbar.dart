import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:pauseguitare/theme/app_colors.dart';

class Navbar extends StatelessWidget implements PreferredSizeWidget {
  // propriétés
  final bool isHome;
  final TabBar? bottom;

  // constructeur
  const Navbar({super.key, this.isHome = false, this.bottom});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: isHome
          ? null
          : SvgPicture.asset("assets/images/logo_navbar.svg", width: 100),
      centerTitle: true,
      backgroundColor: isHome ? Colors.transparent : AppColors.tertiary,
      bottom: bottom,
      actions: [
        Container(
          width: 40,
          height: 40,
          margin: EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            onPressed: () {
              context.pushNamed('user');
            },
            icon: Icon(Icons.person, color: Colors.white),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
        56 + (bottom?.preferredSize.height ?? 0),
      );
}