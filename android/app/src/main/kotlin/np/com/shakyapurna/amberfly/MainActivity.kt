package np.com.shakyapurna.amberfly

import android.content.Context
import android.content.Intent
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.media.AudioAttributes
import android.net.Uri
import android.os.Build
import android.os.SystemClock
import android.os.VibrationAttributes
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import com.google.android.play.core.appupdate.AppUpdateManagerFactory
import com.google.android.play.core.appupdate.AppUpdateOptions
import com.google.android.play.core.install.model.AppUpdateType
import com.google.android.play.core.install.model.UpdateAvailability
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import kotlin.math.sqrt

class MainActivity : FlutterActivity(), SensorEventListener {
    private var sensorManager: SensorManager? = null
    private var accelerometer: Sensor? = null
    private var eventSink: EventChannel.EventSink? = null
    private var isResumed = false
    private var isListening = false
    private var lastShakeMs = 0L

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        sensorManager = getSystemService(Context.SENSOR_SERVICE) as? SensorManager
        accelerometer = sensorManager?.getDefaultSensor(Sensor.TYPE_ACCELEROMETER)

        EventChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            SHAKE_CHANNEL,
        ).setStreamHandler(object : EventChannel.StreamHandler {
            override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                eventSink = events
                updateListenerState()
            }

            override fun onCancel(arguments: Any?) {
                eventSink = null
                updateListenerState()
            }
        })

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            HAPTICS_CHANNEL,
        ).setMethodCallHandler { call, result ->
            if (call.method == "tick") {
                vibrateQuick()
                result.success(null)
            } else {
                result.notImplemented()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            SYSTEM_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "openUrl" -> {
                    val url = call.argument<String>("url")
                    if (url.isNullOrBlank() || !url.startsWith("https://")) {
                        result.error("INVALID_URL", "Only https URLs are supported", null)
                        return@setMethodCallHandler
                    }
                    runCatching {
                        val intent = Intent(Intent.ACTION_VIEW, Uri.parse(url)).apply {
                            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                        }
                        startActivity(intent)
                        result.success(true)
                    }.onFailure { err ->
                        result.error("OPEN_FAILED", err.message, null)
                    }
                }
                "getAppVersion" -> {
                    runCatching {
                        val info = packageManager.getPackageInfo(packageName, 0)
                        result.success(info.versionName ?: "")
                    }.onFailure { err ->
                        result.error("VERSION_ERROR", err.message, null)
                    }
                }
                "getDistributionChannel" -> {
                    runCatching {
                        result.success(getString(R.string.distribution_channel))
                    }.onFailure {
                        result.success("github")
                    }
                }
                "openPlayStore" -> {
                    openPlayStore(result)
                }
                "checkPlayStoreUpdate" -> {
                    checkPlayStoreUpdate(result)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun vibrateQuick() {
        runCatching {
            val vibrator = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                (getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as? VibratorManager)
                    ?.defaultVibrator
            } else {
                @Suppress("DEPRECATION")
                getSystemService(Context.VIBRATOR_SERVICE) as? Vibrator
            } ?: return
            if (!vibrator.hasVibrator()) return
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                vibrator.vibrate(
                    VibrationEffect.createOneShot(SHAKE_VIBRATE_MS, 255),
                    VibrationAttributes.createForUsage(VibrationAttributes.USAGE_NOTIFICATION),
                )
            } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                vibrator.vibrate(
                    VibrationEffect.createOneShot(SHAKE_VIBRATE_MS, 255),
                    AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_NOTIFICATION)
                        .build(),
                )
            } else {
                @Suppress("DEPRECATION")
                vibrator.vibrate(SHAKE_VIBRATE_MS)
            }
        }
    }

    private fun openPlayStore(result: MethodChannel.Result) {
        val marketIntent = Intent(
            Intent.ACTION_VIEW,
            Uri.parse("market://details?id=$packageName"),
        ).apply {
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        }
        val webIntent = Intent(
            Intent.ACTION_VIEW,
            Uri.parse("https://play.google.com/store/apps/details?id=$packageName"),
        ).apply {
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        }
        runCatching {
            startActivity(marketIntent)
            result.success(true)
        }.onFailure {
            runCatching {
                startActivity(webIntent)
                result.success(true)
            }.onFailure { err ->
                result.error("OPEN_FAILED", err.message, null)
            }
        }
    }

    private fun checkPlayStoreUpdate(result: MethodChannel.Result) {
        val appUpdateManager = AppUpdateManagerFactory.create(this)
        appUpdateManager.appUpdateInfo
            .addOnSuccessListener { info ->
                when {
                    info.updateAvailability() == UpdateAvailability.UPDATE_AVAILABLE &&
                        info.isUpdateTypeAllowed(AppUpdateType.FLEXIBLE) -> {
                        runCatching {
                            appUpdateManager.startUpdateFlowForResult(
                                info,
                                this,
                                AppUpdateOptions.defaultOptions(AppUpdateType.FLEXIBLE),
                                PLAY_UPDATE_REQUEST_CODE,
                            )
                            result.success("update_started")
                        }.onFailure {
                            result.success("update_available")
                        }
                    }
                    info.updateAvailability() == UpdateAvailability.UPDATE_AVAILABLE -> {
                        result.success("update_available")
                    }
                    else -> {
                        result.success("up_to_date")
                    }
                }
            }
            .addOnFailureListener {
                result.success("unavailable")
            }
    }

    override fun onResume() {
        super.onResume()
        isResumed = true
        updateListenerState()
    }

    override fun onPause() {
        isResumed = false
        updateListenerState()
        super.onPause()
    }

    private fun updateListenerState() {
        val manager = sensorManager ?: return
        val sensor = accelerometer ?: return
        val shouldListen = isResumed && eventSink != null
        if (shouldListen && !isListening) {
            manager.registerListener(this, sensor, SensorManager.SENSOR_DELAY_UI)
            isListening = true
        } else if (!shouldListen && isListening) {
            manager.unregisterListener(this)
            isListening = false
        }
    }

    override fun onSensorChanged(event: SensorEvent?) {
        if (event?.sensor?.type != Sensor.TYPE_ACCELEROMETER) return
        val g = SensorManager.GRAVITY_EARTH
        val x = event.values[0] / g
        val y = event.values[1] / g
        val z = event.values[2] / g
        val gForce = sqrt(x * x + y * y + z * z)
        if (gForce < SHAKE_G_THRESHOLD) return

        val now = SystemClock.elapsedRealtime()
        if (now - lastShakeMs < SHAKE_COOLDOWN_MS) return
        lastShakeMs = now
        eventSink?.success(null)
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) = Unit

    companion object {
        private const val SHAKE_CHANNEL = "np.com.shakyapurna.amberfly/shake"
        private const val HAPTICS_CHANNEL = "np.com.shakyapurna.amberfly/haptics"
        private const val SYSTEM_CHANNEL = "np.com.shakyapurna.amberfly/system"
        // shortcut: fixed 2.4g / 900ms threshold; make tunable in Settings if false-positives occur.
        private const val SHAKE_G_THRESHOLD = 2.4f
        private const val SHAKE_COOLDOWN_MS = 900L
        private const val SHAKE_VIBRATE_MS = 70L
        private const val PLAY_UPDATE_REQUEST_CODE = 4001
    }
}
