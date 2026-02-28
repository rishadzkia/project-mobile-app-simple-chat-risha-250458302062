import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_firebase/controller/auth_controller.dart';
import 'package:get_x_firebase/widget/call_widget.dart';
import 'package:get_x_firebase/widget/chat_widget.dart';
import 'package:get_x_firebase/widget/status_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// Digunakan untuk memberikan vsync pada tab controller yang membantu mengelola animasi tab dengan efisien
class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  final authC = Get.find<AuthController>();
  var tabs = const [
    Tab(icon: Icon(Icons.camera_alt_outlined)),
    Tab(text: 'Chats'),
    Tab(text: 'Status'),
    Tab(text: 'Calls'),
  ];

  TabController? tabController;

  IconData fabIcon = Icons.messenger_outline;
  final ImagePicker _imagePicker = ImagePicker();
  XFile? lastCapturedImage;
  bool _cameraLaunced = false;
  bool _openCamera = false;

  Future<void> _openCameraFunction() async {
    if (_openCamera) return;
    _openCamera = true;
    try {
      final XFile? photo = await _imagePicker.pickImage(
        source: ImageSource.camera,
      );
      if (!mounted) return;
      if (photo != null) {
        setState(() {
          lastCapturedImage = photo;
        });
      }
    } finally {
      _openCamera = false;
    }
  }

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: tabs.length, vsync: this);
    tabController?.addListener(() {
      final index = tabController?.index;
      if (index == 0) {
        if (!_cameraLaunced) {
          _cameraLaunced = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _openCameraFunction();
          });
        }
      } else {
        _cameraLaunced = false;
      }
      setState(() {
        switch (index) {
          case 0:
            fabIcon = Icons.camera_alt_outlined;
            break;
          case 1:
            fabIcon = Icons.message;
            break;
          case 2:
            fabIcon = Icons.add;
            break;
          case 3:
            fabIcon = Icons.add_call;
            break;
        }
      });
    });
    tabController?.index = 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "RiChat",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),

        backgroundColor: const Color.fromARGB(255, 222, 131, 210),
        actions: [
          Icon(Icons.search),
          SizedBox(width: 15),
          Icon(Icons.camera_alt_outlined),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () async {
                await authC.logout();
                Get.offAllNamed('/');
              },
              icon: const Icon(Icons.logout),
            ),
          ),
        ],
        bottom: TabBar(
          tabs: tabs,
          controller: tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          Center(
            child: lastCapturedImage == null
                ? Icon(Icons.camera_alt)
                : Image.file(File(lastCapturedImage!.path)),
          ),
          ChatWidgetPage(),
          StatusWidget(),
          TelpWidget(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (tabController?.index == 0) {
            _openCameraFunction();
          }
        },
        backgroundColor: const Color.fromARGB(255, 232, 171, 215),
        child: Icon(fabIcon),
      ),
    );
  }
}
