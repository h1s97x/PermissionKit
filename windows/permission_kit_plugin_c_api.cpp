#include "include/permission_kit/permission_kit_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "permission_kit_plugin.h"

void PermissionKitPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  permission_kit::PermissionKitPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
