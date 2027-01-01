package com.antoniosousadev.flutter_clipboard_bg

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodChannel

class FlutterClipboardBgPlugin : FlutterPlugin {
    private var channel: MethodChannel? = null

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        val context = binding.applicationContext
        channel = MethodChannel(binding.binaryMessenger, "clipboard_bg").apply {
            setMethodCallHandler { call, result ->
                if (call.method == "copy") {
                    val manager = context.getSystemService(Context.CLIPBOARD_SERVICE)
                        as ClipboardManager
                    manager.setPrimaryClip(
                        ClipData.newPlainText("text", call.arguments as String)
                    )
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel?.setMethodCallHandler(null)
        channel = null
    }
}