import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

/// Loads JSON data files bundled from assets/data/*.json.
/// Mirrors the website's data schema exactly.
class DataService {
  static Future<dynamic> load(String name) async {
    final raw = await rootBundle.loadString('assets/data/$name.json');
    return json.decode(raw);
  }

  static Future<Map<String, dynamic>> profile() async =>
      (await load('profile')) as Map<String, dynamic>;
  static Future<List<dynamic>> experience() async =>
      (await load('experience')) as List<dynamic>;
  static Future<List<dynamic>> projects() async =>
      (await load('projects')) as List<dynamic>;
  static Future<List<dynamic>> additional() async =>
      (await load('additional-projects')) as List<dynamic>;
  static Future<List<dynamic>> skills() async =>
      (await load('skills')) as List<dynamic>;
  static Future<List<dynamic>> services() async =>
      (await load('services')) as List<dynamic>;
  static Future<List<dynamic>> process() async =>
      (await load('process')) as List<dynamic>;
}
