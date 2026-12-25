package com.nodeta.delta_roblox_client

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.nodeta/delta_inject"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Check if we should inject before launching Roblox
        // In a real scenario, this would be triggered by a "Launch Roblox" button in your UI
        if (intent?.action == "LAUNCH_ROBLOX") {
            injectDeltaLibrary()
        }
    }

    private fun injectDeltaLibrary() {
        try {
            // Find the Roblox Process ID
            val robloxPid = findRobloxPid()
            
            // Load our native injection library
            System.loadLibrary("delta_injector")
            
            // Call the native method to attach and inject
            DeltaInjector.attach(robloxPid)
            
            // Initialize the IPC bridge so Flutter can send Lua code
            DeltaBridge.init(this)
        } catch (e: Exception) {
            e.printStackTrace()
        }
    }

    private fun findRobloxPid(): Int {
        // Logic to scan /proc for com.roblox.client
        return -1 // Placeholder
    }
}
