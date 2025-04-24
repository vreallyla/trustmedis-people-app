package com.trusmedis.careezy

import android.os.Build
import android.provider.Settings
import java.io.File
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "developer_mode_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "isDeveloperMode" -> result.success(isDeveloperModeEnabled())
                "isDeviceRooted" -> result.success(isDeviceRooted())
                else -> result.notImplemented()
            }
        }
    }

    // Fungsi untuk mendeteksi Developer Mode aktif atau tidak
    private fun isDeveloperModeEnabled(): Boolean {
        return try {
            Settings.Secure.getInt(contentResolver, Settings.Secure.DEVELOPMENT_SETTINGS_ENABLED, 0) != 0
        } catch (e: Exception) {
            false
        }
    }

    // Fungsi untuk mendeteksi apakah perangkat dalam keadaan Root
    private fun isDeviceRooted(): Boolean {
        return try {
            val paths = arrayOf(
            "/system/app/Superuser.apk",
            "/system/xbin/su",
            "/system/bin/su",
            "/system/sbin/su",
            "/sbin/su",
            "/vendor/bin/su"
        )

        for (path in paths) {
            if (File(path).exists()) {
                return true
            }
        }

        return false
        } catch (e: Exception) {
            false
        }
        
    }
}
