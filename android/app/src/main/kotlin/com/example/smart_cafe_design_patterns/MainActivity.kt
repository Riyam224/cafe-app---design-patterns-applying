package com.example.smart_cafe_design_patterns

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val PRINTER_CHANNEL = "legacy_printer"
    private val AUTH_CHANNEL = "smart_cafe/auth"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // 🖨️ قناة الطابعة القديمة
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, PRINTER_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "print_old") {
                    val text = call.argument<String>("text")
                    println("🖨️ Old Printer Output: $text")
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }

        // 🔐 قناة المصادقة البيومترية
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, AUTH_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "authenticate") {
                    val reason = call.argument<String>("reason")
                    println("🔐 Simulating Biometric auth: $reason")
                    result.success(true) // تُرجع true للمصادقة الناجحة
                } else {
                    result.notImplemented()
                }
            }
    }
}
