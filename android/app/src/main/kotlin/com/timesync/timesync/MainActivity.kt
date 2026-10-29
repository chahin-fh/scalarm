package com.timesync.timesync

import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.TimeZone

class MainActivity : FlutterActivity() {
    private val pendingSharedTexts = mutableListOf<Map<String, String>>()
    private var shareChannel: MethodChannel? = null
    private var dartReady = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        shareChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.timesync.timesync/shared_text",
        ).also { channel ->
            channel.setMethodCallHandler { call, result ->
                if (call.method != "markReady") {
                    result.notImplemented()
                } else {
                    dartReady = true
                    result.success(
                        mapOf(
                            "timeZone" to TimeZone.getDefault().id,
                            "sharedTexts" to pendingSharedTexts.toList(),
                        ),
                    )
                    pendingSharedTexts.clear()
                }
            }
        }
        enqueueSharedText(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        enqueueSharedText(intent)
    }

    private fun enqueueSharedText(intent: Intent?) {
        if (intent?.action != Intent.ACTION_SEND || intent.type != "text/plain") {
            return
        }
        val text = intent.getCharSequenceExtra(Intent.EXTRA_TEXT)
            ?.toString()
            ?.trim()
            ?.takeIf { it.isNotEmpty() } ?: return
        val sharedText = mapOf(
            "text" to text,
            "timeZone" to TimeZone.getDefault().id,
        )
        if (dartReady) {
            shareChannel?.invokeMethod("sharedText", sharedText)
        } else {
            pendingSharedTexts.add(sharedText)
        }
    }
}
