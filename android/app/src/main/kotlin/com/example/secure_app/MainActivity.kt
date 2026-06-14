package com.example.secure_app // Ensure this matches your actual package name

import android.os.Build
import android.os.Bundle
import android.view.MotionEvent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.example.app/overlay_detection"
    private var eventSink: EventChannel.EventSink? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Android 12+ (API 31+) provides a setting to block non-system overlays 
        // entirely from rendering on top of your app windows.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            window.setHideOverlayWindows(true)
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    eventSink = events
                }

                override fun onCancel(arguments: Any?) {
                    eventSink = null
                }
            }
        )
    }

    // Capture window touches and check for obscured flags (occurs when an active overlay is on top)
    override fun dispatchTouchEvent(event: MotionEvent?): Boolean {
        event?.let {
            val isObscured = (it.flags and MotionEvent.FLAG_WINDOW_IS_OBSCURED) != 0
            val isPartiallyObscured = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                (it.flags and MotionEvent.FLAG_WINDOW_IS_PARTIALLY_OBSCURED) != 0
            } else {
                false
            }

            if (isObscured || isPartiallyObscured) {
                eventSink?.success(true) // Overlay detected
            } else {
                eventSink?.success(false) // Safe touch
            }
        }
        return super.dispatchTouchEvent(event)
    }
}