import 'package:flutter/material.dart';
import 'package:permission_kit/permission_kit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Permission Kit Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _manager = PermissionManager();
  final Map<Permission, PermissionStatusInfo?> _permissionStatuses = {};

  final List<Permission> _commonPermissions = [
    Permission.camera,
    Permission.photos,
    Permission.microphone,
    Permission.location,
    Permission.notification,
    Permission.contacts,
    Permission.calendarFullAccess,
    Permission.storage,
  ];

  @override
  void initState() {
    super.initState();
    _checkAllPermissions();
  }

  Future<void> _checkAllPermissions() async {
    for (final permission in _commonPermissions) {
      final status = await _manager.checkPermission(permission);
      setState(() {
        _permissionStatuses[permission] = status;
      });
    }
  }

  Future<void> _requestPermission(Permission permission) async {
    final status = _permissionStatuses[permission];

    if (status?.isPermanentlyDenied == true) {
      final shouldOpen = await PermissionDialog.showPermanentlyDeniedDialog(
        context,
        title: '权限被永久拒绝',
        message: '${status!.name}权限已被永久拒绝，请在设置中手动开启',
      );

      if (shouldOpen == true) {
        await _manager.openAppSettings();
      }
      return;
    }

    final result = await _manager.requestPermission(permission);

    setState(() {
      _permissionStatuses[permission] = result;
    });

    if (mounted) {
      if (result.isGranted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${result.name}权限已授权'),
            backgroundColor: Colors.green,
          ),
        );
      } else if (result.isPermanentlyDenied) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${result.name}权限被永久拒绝'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _requestMultiplePermissions() async {
    final permissions = [
      Permission.camera,
      Permission.microphone,
      Permission.photos,
    ];

    final shouldRequest = await PermissionDialog.showMultiplePermissionsDialog(
      context,
      title: '需要多个权限',
      permissions: ['相机', '麦克风', '相册'],
      message: '应用需要以下权限以提供完整功能：',
    );

    if (shouldRequest != true) return;

    final result = await _manager.requestPermissions(permissions);

    if (mounted) {
      await PermissionDialog.showResultDialog(
        context,
        result: result,
      );
    }

    await _checkAllPermissions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Permission Kit Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _checkAllPermissions,
            tooltip: '刷新',
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _manager.openAppSettings,
            tooltip: '打开设置',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _checkAllPermissions,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '批量权限请求',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    const Text('一次性请求多个权限'),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _requestMultiplePermissions,
                      icon: const Icon(Icons.security),
                      label: const Text('请求相机、麦克风、相册'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 48),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '常用权限',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            ..._commonPermissions.map((permission) {
              final status = _permissionStatuses[permission];
              return _buildPermissionCard(permission, status);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildPermissionCard(
      Permission permission, PermissionStatusInfo? status) {
    if (status == null) {
      return Card(
        margin: const EdgeInsets.only(bottom: 8),
        child: ListTile(
          leading: const CircularProgressIndicator(),
          title: Text(_getPermissionTitle(permission)),
          subtitle: const Text('检查中...'),
        ),
      );
    }

    Color statusColor;
    IconData statusIcon;
    String statusText;

    if (status.isGranted) {
      statusColor = Colors.green;
      statusIcon = Icons.check_circle;
      statusText = '已授权';
    } else if (status.isPermanentlyDenied) {
      statusColor = Colors.red;
      statusIcon = Icons.block;
      statusText = '永久拒绝';
    } else if (status.isDenied) {
      statusColor = Colors.orange;
      statusIcon = Icons.warning;
      statusText = '已拒绝';
    } else if (status.isRestricted) {
      statusColor = Colors.grey;
      statusIcon = Icons.lock;
      statusText = '受限';
    } else if (status.isLimited) {
      statusColor = Colors.blue;
      statusIcon = Icons.info;
      statusText = '有限授权';
    } else {
      statusColor = Colors.grey;
      statusIcon = Icons.help;
      statusText = '未知';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(statusIcon, color: statusColor, size: 32),
        title: Text(status.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(statusText, style: TextStyle(color: statusColor)),
            if (status.description != null)
              Text(
                status.description!,
                style: const TextStyle(fontSize: 12),
              ),
          ],
        ),
        trailing: status.isGranted
            ? null
            : ElevatedButton(
                onPressed: () => _requestPermission(permission),
                style: ElevatedButton.styleFrom(
                  backgroundColor: statusColor,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  status.isPermanentlyDenied ? '去设置' : '请求',
                ),
              ),
      ),
    );
  }

  String _getPermissionTitle(Permission permission) {
    final titles = {
      Permission.camera: '相机',
      Permission.photos: '相册',
      Permission.microphone: '麦克风',
      Permission.location: '位置',
      Permission.notification: '通知',
      Permission.contacts: '联系人',
      Permission.calendarFullAccess: '日历',
      Permission.storage: '存储',
    };
    return titles[permission] ?? permission.toString();
  }
}
