package com.antigravity.blockingapp.blocking_app

import android.accessibilityservice.AccessibilityService
import android.view.accessibility.AccessibilityEvent
import android.content.Intent
import android.content.Context
import android.util.Log

class BlockingAccessibilityService : AccessibilityService() {

    private val TAG = "BlockingService"
    private val PREFS_NAME = "BlockingAppPrefs"
    private val BLOCKED_APPS_KEY = "blocked_apps"

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        if (event == null) return

        if (event.eventType == AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) {
            val packageName = event.packageName?.toString() ?: return
            
            // Ignore our own app to prevent loops
            if (packageName == this.packageName) return

            if (isAppBlocked(packageName)) {
                Log.d(TAG, "Blocked app detected: $packageName")
                showLockScreen()
            }
        }
    }

    private fun isAppBlocked(packageName: String): Boolean {
        val prefs = getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        val blockedApps = prefs.getStringSet(BLOCKED_APPS_KEY, emptySet()) ?: emptySet()
        return blockedApps.contains(packageName)
    }

    private fun showLockScreen() {
        val intent = Intent(this, MainActivity::class.java)
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        intent.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP)
        intent.addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP)
        // We can pass an extra to tell Flutter to show the lock screen immediately
        intent.putExtra("route", "/lock") 
        startActivity(intent)
    }

    override fun onInterrupt() {
        Log.d(TAG, "Service Interrupted")
    }
}
