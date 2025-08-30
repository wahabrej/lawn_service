import 'package:flutter/cupertino.dart';

class ProfileViewmodel extends ChangeNotifier {
  final List<Map<String, dynamic>> _userInfo = [
    {
      'image': "assets/icons/profile.png",
      "title": "Personal information",
      "route": "/editProfileScreenLemur",
    },
    {
      'image': "assets/icons/bank.png",
      "title": "Wallet",
      "route": "/walletScreen",
    },
    // {
    //   'image': "assets/icons/invite.png",
    //   "title": "Reliability Score",
    //   "route": "/reliabilityScoreScreen",
    // },
    {
      'image': "assets/icons/support.png",
      "title": "Review",
      "route": "/reviewScreenLemure",
    },
    {
      'image': "assets/icons/support.png",
      "title": "Customer Support",
      "route": "/customerSupportScreenForLemur",
    },
    {
      'image': "assets/icons/phone.png",
      "title": "About This App",
      "route": "/lemurAboutTheApp",
    },
  ];

  List<Map<String, dynamic>> get userInfo => _userInfo;
}
