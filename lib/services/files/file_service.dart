import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// A file the user picked: its display name and a local path.
typedef PickedFile = ({String name, String path});

/// Files on the device: where backups live, sharing, and picking.
abstract interface class FileService {
  /// Folder for backups. On iOS it shows in the Files app; on Android it
  /// is private to the app (see [backupsVisible]).
  Future<Directory> backupDir();

  /// Whether [backupDir] shows in the device's Files app.
  bool get backupsVisible;

  /// Asks the user where to save a copy of [path] (Android: Downloads,
  /// Drive…). False if they cancelled.
  Future<bool> saveCopy(String path);

  /// Folder for throwaway files (CSV before sharing).
  Future<Directory> tempDir();

  /// Opens the share sheet for [path]. False if the user dismissed it.
  Future<bool> share(String path, {String? subject});

  /// Lets the user pick one file. Null when cancelled. Files that only
  /// have a content URI (Android Downloads, Drive) are copied to
  /// [tempDir] first, so `path` is always a local file.
  Future<PickedFile?> pickFile();
}

/// [FileService] backed by path_provider, share_plus and file_picker.
class DeviceFileService implements FileService {
  @override
  Future<Directory> backupDir() async {
    final Directory docs = await getApplicationDocumentsDirectory();
    return Directory('${docs.path}/Backups').create(recursive: true);
  }

  @override
  bool get backupsVisible => !Platform.isAndroid;

  @override
  Future<bool> saveCopy(String path) async {
    final File file = File(path);
    final Uri? saved = await FilePicker.saveFile(
      fileName: file.uri.pathSegments.last,
      bytes: await file.readAsBytes(),
      dialogTitle: 'Save backup',
    );
    return saved != null;
  }

  @override
  Future<Directory> tempDir() => getTemporaryDirectory();

  @override
  Future<bool> share(String path, {String? subject}) async {
    final ShareResult r = await SharePlus.instance.share(
      ShareParams(files: <XFile>[XFile(path)], subject: subject),
    );
    return r.status != ShareResultStatus.dismissed;
  }

  @override
  Future<PickedFile?> pickFile() async {
    final List<PlatformFile> files = await FilePicker.pickFiles();
    if (files.isEmpty) return null;
    final PlatformFile file = files.first;
    final String? local = file.path;
    if (local != null) return (name: file.name, path: local);
    final Directory tmp = await tempDir();
    final File copy = File(
      '${tmp.path}/picked_${DateTime.now().microsecondsSinceEpoch}',
    );
    final IOSink sink = copy.openWrite();
    try {
      await sink.addStream(file.readAsByteStream());
    } finally {
      await sink.close();
    }
    return (name: file.name, path: copy.path);
  }
}
