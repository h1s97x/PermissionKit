package dev.fluttercommunity.permission_kit

import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build

/**
 * PermissionKitPlugin
 * 
 * Provides Android platform-specific implementations for permission management.
 * 
 * Main features:
 * - Check app permission status
 * - Open app settings
 * - Check if permissions are permanently denied
 * - Check if permission rationale should be shown
 * - Get permission group information
 */
class PermissionKitPlugin : FlutterPlugin, MethodCallHandler {
    private lateinit var channel: MethodChannel
    private lateinit var context: Context

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "permission_kit")
        channel.setMethodCallHandler(this)
        context = flutterPluginBinding.applicationContext
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "getPlatformVersion" -> {
                result.success("Android ${android.os.Build.VERSION.RELEASE}")
            }
            "checkSelfPermission" -> {
                val permissionName = call.argument<String>("permission")
                if (permissionName != null) {
                    val status = checkSelfPermission(permissionName)
                    result.success(status)
                } else {
                    result.error("INVALID_ARGUMENT", "Permission name is required", null)
                }
            }
            "openAppSettings" -> {
                val opened = openAppSettings()
                result.success(opened)
            }
            "isPermissionPermanentlyDenied" -> {
                val permissionName = call.argument<String>("permission")
                if (permissionName != null) {
                    val isPermanentlyDenied = isPermissionPermanentlyDenied(permissionName)
                    result.success(isPermanentlyDenied)
                } else {
                    result.error("INVALID_ARGUMENT", "Permission name is required", null)
                }
            }
            "shouldShowRequestPermissionRationale" -> {
                val permissionName = call.argument<String>("permission")
                if (permissionName != null) {
                    val shouldShow = shouldShowRequestPermissionRationale(permissionName)
                    result.success(shouldShow)
                } else {
                    result.error("INVALID_ARGUMENT", "Permission name is required", null)
                }
            }
            "getPermissionGroupInfo" -> {
                val groupName = call.argument<String>("group")
                if (groupName != null) {
                    val info = getPermissionGroupInfo(groupName)
                    result.success(info)
                } else {
                    result.error("INVALID_ARGUMENT", "Group name is required", null)
                }
            }
            "getSystemInfo" -> {
                val info = getSystemInfo()
                result.success(info)
            }
            else -> {
                result.notImplemented()
            }
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }

    /**
     * Check the status of a specific permission
     * 
     * @param permissionName The Android permission string (e.g., "android.permission.CAMERA")
     * @return The permission status: "granted", "denied", or "unknown"
     */
    private fun checkSelfPermission(permissionName: String): String {
        return try {
            val isGranted = context.checkSelfPermission(permissionName) == PackageManager.PERMISSION_GRANTED
            if (isGranted) "granted" else "denied"
        } catch (e: Exception) {
            "unknown"
        }
    }

    /**
     * Open the app's settings page
     * 
     * @return true if the settings page was opened successfully, false otherwise
     */
    private fun openAppSettings(): Boolean {
        return try {
            val intent = android.content.Intent(
                android.provider.Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                android.net.Uri.fromParts("package", context.packageName, null)
            )
            intent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK)
            context.startActivity(intent)
            true
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Check if a permission is permanently denied
     * Note: This is a best-effort check. Actual permanent denial state
     * requires tracking user's previous responses, which is handled by permission_handler.
     * 
     * @param permissionName The Android permission string
     * @return true if the permission might be permanently denied, false otherwise
     */
    private fun isPermissionPermanentlyDenied(permissionName: String): Boolean {
        return try {
            val isDenied = context.checkSelfPermission(permissionName) != PackageManager.PERMISSION_GRANTED
            // On Android, we can't reliably check if permanently denied without Activity context
            // This is a simplified check
            isDenied && Build.VERSION.SDK_INT >= Build.VERSION_CODES.M
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Check if the app should show a rationale for requesting a permission
     * Note: This requires Activity context, so we return a default value
     * 
     * @param permissionName The Android permission string
     * @return false (default value as this requires Activity context)
     */
    private fun shouldShowRequestPermissionRationale(permissionName: String): Boolean {
        // This method requires Activity context, which we don't have in a FlutterPlugin
        // The permission_handler plugin handles this properly
        return false
    }

    /**
     * Get information about a permission group
     * 
     * @param groupName The permission group name (e.g., "camera", "location")
     * @return A map containing permission group information
     */
    private fun getPermissionGroupInfo(groupName: String): Map<String, Any?> {
        val permissions = when (groupName.lowercase()) {
            "camera" -> listOf("android.permission.CAMERA")
            "location" -> listOf(
                "android.permission.ACCESS_FINE_LOCATION",
                "android.permission.ACCESS_COARSE_LOCATION",
                "android.permission.ACCESS_BACKGROUND_LOCATION"
            )
            "storage" -> listOf(
                "android.permission.READ_EXTERNAL_STORAGE",
                "android.permission.WRITE_EXTERNAL_STORAGE"
            )
            "microphone" -> listOf("android.permission.RECORD_AUDIO")
            "contacts" -> listOf(
                "android.permission.READ_CONTACTS",
                "android.permission.WRITE_CONTACTS",
                "android.permission.GET_ACCOUNTS"
            )
            "phone" -> listOf(
                "android.permission.READ_PHONE_STATE",
                "android.permission.CALL_PHONE",
                "android.permission.READ_CALL_LOG",
                "android.permission.WRITE_CALL_LOG"
            )
            "sms" -> listOf(
                "android.permission.SEND_SMS",
                "android.permission.RECEIVE_SMS",
                "android.permission.READ_SMS"
            )
            "calendar" -> listOf(
                "android.permission.READ_CALENDAR",
                "android.permission.WRITE_CALENDAR"
            )
            "sensors" -> listOf(
                "android.permission.BODY_SENSORS",
                "android.permission.ACTIVITY_RECOGNITION"
            )
            else -> emptyList()
        }

        return mapOf(
            "group" to groupName,
            "permissions" to permissions,
            "apiLevel" to Build.VERSION.SDK_INT
        )
    }

    /**
     * Get system information
     * 
     * @return A map containing system information
     */
    private fun getSystemInfo(): Map<String, Any?> {
        return mapOf(
            "platform" to "Android",
            "version" to Build.VERSION.RELEASE,
            "sdkVersion" to Build.VERSION.SDK_INT,
            "manufacturer" to Build.MANUFACTURER,
            "model" to Build.MODEL,
            "product" to Build.PRODUCT,
            "device" to Build.DEVICE,
            "board" to Build.BOARD,
            "hardware" to Build.HARDWARE
        )
    }
}
