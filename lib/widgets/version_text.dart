import 'package:dice_roller/services/app_info_service.dart';
import 'package:flutter/material.dart';

class VersionText extends StatefulWidget {
  const VersionText({super.key});

  @override
  State<VersionText> createState() => _VersionTextState();
}

class _VersionTextState extends State<VersionText> {
  String version = "Loading...";

  @override
  void initState() {
    super.initState();
    loadVersion();
  }

  Future<void> loadVersion() async {
    final info = await AppInfoService.getPackageInfo();

    setState(() {
      version = "v${info.version} • Build ${info.buildNumber}";
    });
  }

 @override
  Widget build(BuildContext context) {
    return Text(
      version,
      style: TextStyle(color: Colors.grey.shade600, fontSize: 15),
    );
  }
}
