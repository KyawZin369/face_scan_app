// Stub file for web platform when dart:io is not available
// This file provides File and Directory-like interfaces that won't be used on web

/// Stub File class for web compatibility
/// This is never actually used - the code checks kIsWeb before using File
class File {
  final String path;
  File(this.path);
  
  bool existsSync() => false;
  Future<bool> exists() async => false;
  Future<File> copy(String newPath) async => File(newPath);
  Future<void> delete() async {}
}

/// Stub Directory class for web compatibility
/// This is never actually used - the code checks kIsWeb before using Directory
class Directory {
  final String path;
  Directory(this.path);
  
  bool existsSync() => false;
  Future<bool> exists() async => false;
  Future<Directory> create({bool recursive = false}) async => Directory(path);
  List<dynamic> listSync() => [];
}

