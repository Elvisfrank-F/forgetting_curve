import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'package:path_provider/path_provider.dart';

class MateriasRepo{

  static Future<String> get _localPathT async {

    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  //para os topicos

  static Future<File> get _localFileT async {
    final path = await _localPathT;
    final customDB = Directory("$path/curve_repos");

    if(!await customDB.exists()){
      await customDB.create(recursive: true);
    }

    return File('${customDB.path}/topics.json');
  }

  static Future<void> salvarTopicos(List<Map<String, dynamic>> materias) async {

    final file = await _localFileT;

    String jsonString = jsonEncode(materias);

    await file.writeAsString(jsonString);

  }

  static Future<List<Map<String, dynamic>>> lerTopics() async {

    try{

      final file = await _localFileT;

      String contents = await file.readAsString();

      List<dynamic> jsonData = jsonDecode(contents);

      return jsonData.cast<Map<String, dynamic>>();
    } catch (e) {
      return [];
    }

  }


  //para as materias

  static Future<String> get _localPath async {

    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }


  static Future<File> get _localFile async {
    final path = await _localPath;
    final customDB = Directory("$path/curve_repos");

    if(!await customDB.exists()){
      await customDB.create(recursive: true);
    }

    return File('${customDB.path}/materias.json');
  }

  static Future<void> salvarMaterias(List<String> materias) async {

    final file = await _localFile;

    String jsonString = jsonEncode(materias);

    await file.writeAsString(jsonString);

  }

  static Future<List<String>> lerMaterias() async {

    try{

      final file = await _localFile;

      String contents = await file.readAsString();

      List<dynamic> jsonData = jsonDecode(contents);

      return jsonData.cast<String>();
    } catch (e) {
      return [];
    }

}

}