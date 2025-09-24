import 'package:flutter/material.dart';
import 'package:medilink/utils/generate_bot_images.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await generateBotImages();
  print('Bot images generated successfully!');
}
