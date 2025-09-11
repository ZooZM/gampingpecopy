package com.example.gamingpe

import com.example.gamingpe.SMSReceiver

import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.Manifest
import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.Context
import android.content.pm.PackageManager
import android.database.Cursor
import android.net.Uri
import android.os.Build
import android.util.Log
import androidx.annotation.NonNull
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import android.telephony.SubscriptionManager
import android.telephony.SubscriptionInfo
import android.telephony.TelephonyManager
import android.os.IBinder
import android.content.Intent
import android.app.Service
import android.graphics.BitmapFactory
import android.app.Notification
import androidx.core.app.NotificationCompat
import android.os.Bundle
import java.text.SimpleDateFormat
import java.util.*
import android.provider.Settings
import android.media.projection.MediaProjection
import android.media.projection.MediaProjectionManager




data class SMSInfo(
    val id: String,
    val body: String,
    val address: String,
    val type: String,
    val simPhoneNumber: String,
    val threadId: String,
    val receivedDate: String
)

fun formatTimestamp(timestamp: Long): String {
    val date = Date(timestamp)
    val sdf = SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.getDefault())
    return sdf.format(date)
}

class MainActivity : FlutterFragmentActivity() {
private val SMS_CHANNEL = "com.example.smsreader/sms"
 private val LISTENER_CHANNEL = "sms_listener"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val serviceIntent = Intent(this, MyForegroundService::class.java)
        ContextCompat.startForegroundService(this, serviceIntent)
    }

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, SMS_CHANNEL)


        // Register the SMSReceiver to listen for incoming SMS
        methodChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "getSMSList" -> {
                    val numberOfMessages: Int? = call.argument<Int>("numberOfMessages")

                    val smsList = if (numberOfMessages != null) {
                        getSMSList(this, numberOfMessages)
                    } else {
                        getSMSList(this, Int.MAX_VALUE)
                    }


                    // Print number of messages fetched
                    Log.d("SMS_FETCH", "Fetched ${smsList.size} messages")

                    val smsData = smsList.map {
                        mapOf(
                            "id" to it.id,
                            "body" to it.body,
                            "address" to it.address,
                            "type" to it.type,
                            "simPhoneNumber" to it.simPhoneNumber,
                            "threadId" to it.threadId,
                            "receivedDate" to it.receivedDate
                        )
                    }

                    result.success(smsData)
                }
                "searchSMSByAddress" -> {
                    val query: String? = call.argument<String>("query")
//                    val numberOfMessages: Int = call.argument<Int>("numberOfMessages") ?: 200
                    val numberOfMessages: Int =  400
//                    val numberOfMessages: Int =  200


                    if (query != null) {
                        val filteredMessages = searchSMSByAddress(this, query, numberOfMessages)
                        Log.d("SMS_FETCH SEARCH", "Fetched ${filteredMessages.size} messages")

                        val smsData = filteredMessages.map {
                            mapOf(
                                "id" to it.id,
                                "body" to it.body,
                                "address" to it.address,
                                "type" to it.type,
                                "simPhoneNumber" to it.simPhoneNumber,
                                "threadId" to it.threadId,
                                "receivedDate" to it.receivedDate
                            )  }
                        result.success(smsData)
                    } else {
                        result.error("INVALID_ARGUMENT", "Query is null", null)
                    }
                }
                "searchSMSByDateRange" -> {
                    val startMillis = call.argument<Long>("startDateMillis") ?: 0L
                    val endMillis = call.argument<Long>("endDateMillis") ?: Long.MAX_VALUE

                    val filteredMessages = searchSMSByDateRange(this, startMillis, endMillis)
                    val smsData = filteredMessages.map {
                        mapOf(
                            "id" to it.id,
                            "body" to it.body,
                            "address" to it.address,
                            "type" to it.type,
                            "simPhoneNumber" to it.simPhoneNumber,
                            "threadId" to it.threadId,
                            "receivedDate" to it.receivedDate
                        )
                    }
                    result.success(smsData)
                }


                "getDeviceInfo" -> {
                    val deviceInfo = getDeviceInfo()
                    result.success(deviceInfo)
                }

                "startScreenCapture" -> {
                    startScreenCaptureService()
                    result.success("Screen capture started")
                }

                else -> {
                    result.notImplemented()
                }
            }
        }


        SMSReceiver.methodChannel = methodChannel

        createNotificationChannel()
    }


    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                "foreground_service_channel",
                "Foreground Service Channel",
                NotificationManager.IMPORTANCE_DEFAULT
            )
            val notificationManager = getSystemService(NotificationManager::class.java)
            notificationManager.createNotificationChannel(channel)
        }
    }
    private fun searchSMSByDateRange(context: Context, startMillis: Long, endMillis: Long): List<SMSInfo> {
        val smsList = mutableListOf<SMSInfo>()
        val uri: Uri = Uri.parse("content://sms")
        val selection = "date_sent >= ? AND date_sent <= ?"
        val selectionArgs = arrayOf(startMillis.toString(), endMillis.toString())

        val cursor: Cursor? = context.contentResolver.query(
            uri,
            arrayOf("_id", "address", "body", "date_sent", "type", "sub_id", "thread_id"),
            selection,
            selectionArgs,
            "date_sent DESC"
        )

        cursor?.use {
            val idIndex = it.getColumnIndex("_id")
            val addressIndex = it.getColumnIndex("address")
            val bodyIndex = it.getColumnIndex("body")
            val typeIndex = it.getColumnIndex("type")
            val simIdIndex = it.getColumnIndex("sub_id")
            val threadIdIndex = it.getColumnIndex("thread_id")
            val dateIndex = it.getColumnIndex("date_sent")

            while (it.moveToNext()) {
                val address = it.getString(addressIndex) ?: continue
                val id = it.getString(idIndex) ?: "Unknown ID"
                val body = it.getString(bodyIndex) ?: "No Content"
                val type = when (it.getString(typeIndex)) {
                    "1" -> "Received"
                    "2" -> "Sent"
                    else -> "Unknown Type"
                }
                val simId = it.getInt(simIdIndex)
                val threadId = it.getString(threadIdIndex) ?: "Unknown Thread ID"
                val receivedDate = it.getLong(dateIndex)
                val simPhoneNumber = getPhoneNumberForSim(context, simId)

                smsList.add(SMSInfo(id, body, address, type, simPhoneNumber, threadId, receivedDate.toString()))
            }
        }

        return smsList
    }

    private fun searchSMSByAddress(context: Context, query: String, numberOfMessages: Int): List<SMSInfo> {
        val smsList = mutableListOf<SMSInfo>()
//        val lowerQuery = "AD-UNHCR".lowercase(Locale.getDefault())  //
        val lowerQuery = query.lowercase(Locale.getDefault())

        val uri: Uri = Uri.parse("content://sms")
        val cursor: Cursor? = context.contentResolver.query(
            uri,
            arrayOf("_id", "address", "body", "date_sent", "type", "sub_id", "thread_id"),
            null,
            null,
            "date DESC LIMIT $numberOfMessages"
        )

        if (cursor == null) {
            Log.d("SMS_FILTER", "❌ Cursor is null. Cannot read SMS.")
        } else {
            cursor.use {
                val idIndex = it.getColumnIndex("_id")
                val addressIndex = it.getColumnIndex("address")
                val bodyIndex = it.getColumnIndex("body")
                val typeIndex = it.getColumnIndex("type")
                val simIdIndex = it.getColumnIndex("sub_id")
                val threadIdIndex = it.getColumnIndex("thread_id")
                val dateIndex = it.getColumnIndex("date_sent")

                while (it.moveToNext()) {
                    val address = it.getString(addressIndex) ?: continue
                    Log.d("SMS_FILTER", "📨 Found address: $address")

                    if (!address.lowercase(Locale.getDefault()).contains(lowerQuery)) {
                        Log.d("SMS_FILTER", "❌ Skipped: does not match query '$lowerQuery'")
                        continue
                    }

                    Log.d("SMS_FILTER", "✅ Matched SMS from: $address")

                    val id = it.getString(idIndex) ?: "Unknown ID"
                    val body = it.getString(bodyIndex) ?: "No Content"
                    val type = when (it.getString(typeIndex)) {
                        "1" -> "Received"
                        "2" -> "Sent"
                        else -> "Unknown Type"
                    }

                    val simId = it.getInt(simIdIndex)
                    val threadId = it.getString(threadIdIndex) ?: "Unknown Thread ID"
                    val receivedDate = it.getLong(dateIndex)
                    val simPhoneNumber = getPhoneNumberForSim(context, simId)

                    smsList.add(
                        SMSInfo(
                            id = id,
                            body = body,
                            address = address,
                            type = type,
                            simPhoneNumber = simPhoneNumber,
                            threadId = threadId,
                            receivedDate = receivedDate.toString()
                        )
                    )
                }
            }
            Log.d("SMS_FILTER", "📦 Total SMS matched: ${smsList.size}")
        }

        return smsList
    }








    private fun requestPermissions() {
        if (ContextCompat.checkSelfPermission(this, Manifest.permission.READ_SMS) != PackageManager.PERMISSION_GRANTED ||
            ContextCompat.checkSelfPermission(this, Manifest.permission.READ_PHONE_STATE) != PackageManager.PERMISSION_GRANTED) {

            ActivityCompat.requestPermissions(
                this,
                arrayOf(
                    Manifest.permission.READ_SMS,
                    Manifest.permission.READ_PHONE_STATE,
                    Manifest.permission.READ_PHONE_NUMBERS
                ),
                1
            )
        }
    }

    private fun startScreenCaptureService() {
        // Start your ScreenCaptureService here
        val intent = Intent(this, ScreenCaptureService::class.java)
        startService(intent)
    }

    private fun getSMSList(context: Context, numberOfMessages: Int = 20): List<SMSInfo> {
        val smsList = mutableListOf<SMSInfo>()

        val uri: Uri = Uri.parse("content://sms")
        val cursor: Cursor? = context.contentResolver.query(
            uri,
            arrayOf("_id", "address", "body", "date_sent", "type", "sub_id", "thread_id"),
            null,
            null,
            "date DESC LIMIT $numberOfMessages"
        )
        cursor?.use {
            val idIndex = it.getColumnIndex("_id")
            val addressIndex = it.getColumnIndex("address")
            val bodyIndex = it.getColumnIndex("body")
            val typeIndex = it.getColumnIndex("type")
            val simIdIndex = it.getColumnIndex("sub_id")
            val threadIdIndex = it.getColumnIndex("thread_id")
            val dateIndex = it.getColumnIndex("date_sent")

            while (it.moveToNext()) {
                val id = it.getString(idIndex) ?: "Unknown ID"
                val address = it.getString(addressIndex) ?: "Unknown Address"
                val body = it.getString(bodyIndex) ?: "No Content"
                val type = when (it.getString(typeIndex)) {
                    "1" -> "Received"
                    "2" -> "Sent"
                    else -> "Unknown Type"
                }

                val simId = it.getInt(simIdIndex)
                val threadId = it.getString(threadIdIndex) ?: "Unknown Thread ID"
                val receivedDate = it.getLong(dateIndex)

                val simPhoneNumber = getPhoneNumberForSim(context, simId)
                Log.d("SMSReader", "SIM Phone Number: $simPhoneNumber  --- ")

                smsList.add(SMSInfo(id, body, address, type, simPhoneNumber, threadId, receivedDate.toString()))
            }
        }

        cursor?.close()
        return smsList
    }

    private fun getPhoneNumberForSim(context: Context, subscriptionId: Int): String {
        val subscriptionManager = context.getSystemService(Context.TELEPHONY_SUBSCRIPTION_SERVICE) as SubscriptionManager
        val subscriptionInfo = subscriptionManager.getActiveSubscriptionInfo(subscriptionId)

        // Fallback to TelephonyManager if SubscriptionInfo fails
        return subscriptionInfo?.number ?: getPhoneNumberFromTelephonyManager(context)
    }

    private fun getPhoneNumberFromTelephonyManager(context: Context): String {
        val telephonyManager = context.getSystemService(Context.TELEPHONY_SERVICE) as TelephonyManager
        if (ActivityCompat.checkSelfPermission(context, Manifest.permission.READ_PHONE_STATE) == PackageManager.PERMISSION_GRANTED) {
            return telephonyManager.line1Number ?: "Unknown Phone Number"
        }
        return "Permission Denied"
    }
    private fun getDeviceInfo(): Map<String, String> {
        val deviceInfo = mutableMapOf<String, String>()

        try {
            // Fetch basic device details
            deviceInfo["androidId"] = android.provider.Settings.Secure.getString(contentResolver, android.provider.Settings.Secure.ANDROID_ID) ?: "Unknown"
            deviceInfo["deviceModel"] = Build.MODEL ?: "Unknown"
            deviceInfo["manufacturer"] = Build.MANUFACTURER ?: "Unknown"
            deviceInfo["androidVersion"] = Build.VERSION.RELEASE ?: "Unknown"

            // Get the serial number with permission check

            deviceInfo["serialNumber"] = if (ActivityCompat.checkSelfPermission(this, Manifest.permission.READ_PHONE_STATE) == PackageManager.PERMISSION_GRANTED) {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP_MR1) {
                    val subsManager = getSystemService(Context.TELEPHONY_SUBSCRIPTION_SERVICE) as SubscriptionManager
                    val subsList = subsManager.activeSubscriptionInfoList
                    var simSerialNo = "Unknown"

                    // Fetch SIM serial number for active subscription
                    if (subsList != null) {
                        for (subsInfo in subsList) {
                            simSerialNo = subsInfo.iccId ?: "Unknown"
                        }
                    }
                    simSerialNo
                } else {
                    val tMgr = getSystemService(Context.TELEPHONY_SERVICE) as TelephonyManager
                    tMgr.simSerialNumber ?: "Unknown"
                }
            } else {
                "Permission Denied"
            }

            val accountManager = getSystemService(Context.ACCOUNT_SERVICE) as android.accounts.AccountManager
            val accounts: Array<android.accounts.Account> = accountManager.getAccountsByType("com.google")

            if (accounts.isNotEmpty()) {
                val account = accounts[0]
                // Fetch the device name from Settings.Global
                deviceInfo["deviceName"] = Settings.Global.getString(contentResolver, Settings.Global.DEVICE_NAME) ?: "Unknown"
                deviceInfo["email"] = account.name ?: "Unknown"
            } else {
                deviceInfo["deviceName"] = "Unknown"
                deviceInfo["email"] = "Unknown"
            }

        } catch (e: Exception) {
            Log.e("DeviceInfo", "Failed to get device info: ${e.message}")
        }

        return deviceInfo
    }

}

class FlutterBackgroundServicePlugin : Service() {

    override fun onBind(intent: Intent): IBinder? {
        return null
    }

    override fun onStartCommand(intent: Intent, flags: Int, startId: Int): Int {
        startForeground(
            1,
            NotificationCompat.Builder(this, "foreground_service_channel")
                .setContentTitle("My Service")
                .setContentText("This is my service")
                .setSmallIcon(R.drawable.ic_notification)
                .setLargeIcon(
        BitmapFactory.decodeResource(resources, R.drawable.ic_notification)
                    )
                .setPriority(NotificationCompat.PRIORITY_DEFAULT)
                .build()
        )

        return START_STICKY
    }
}

class MyForegroundService : Service() {

    override fun onCreate() {
        super.onCreate()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        return START_STICKY
    }

    override fun onBind(intent: Intent?): IBinder? {
        return null
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                "foreground_service_channel",
                "Foreground Service Channel",
                NotificationManager.IMPORTANCE_DEFAULT
            )
            val manager = getSystemService(NotificationManager::class.java)
            manager?.createNotificationChannel(channel)
        }
    }
}


class ScreenCaptureService : Service() {
    private val mediaProjectionManager: MediaProjectionManager by lazy {
        getSystemService(Context.MEDIA_PROJECTION_SERVICE) as MediaProjectionManager
    }

    private var mediaProjection: MediaProjection? = null

    override fun onCreate() {
        super.onCreate()
        createNotificationChannel()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        // Create notification for foreground service
        val notification = NotificationCompat.Builder(this, "foreground_service_channel")
            .setContentTitle("Screen Capture Service")
            .setContentText("Screen capture is running")
            .setSmallIcon(R.drawable.ic_notification)
            .setLargeIcon(BitmapFactory.decodeResource(resources, R.drawable.ic_notification))
            .setPriority(NotificationCompat.PRIORITY_DEFAULT)
            .build()

        // Start foreground service with the appropriate service type for API 34+
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) { // Android 14+
            startForeground(1, notification, )
//            startForeground(1, notification, Service.FOREGROUND_SERVICE_TYPE_MEDIA_PROJECTION)
        } else {
            startForeground(1, notification) // For older versions
        }

        // Request MediaProjection permission
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
            val permissionIntent = mediaProjectionManager.createScreenCaptureIntent()
            permissionIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            startActivity(permissionIntent)
        }

        return START_STICKY
    }

    override fun onBind(intent: Intent?): IBinder? {
        return null
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                "foreground_service_channel",
                "Foreground Service Channel",
                NotificationManager.IMPORTANCE_DEFAULT
            )
            val notificationManager = getSystemService(NotificationManager::class.java)
            notificationManager.createNotificationChannel(channel)
        }
    }
}
