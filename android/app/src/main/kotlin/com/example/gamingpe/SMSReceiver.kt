package com.example.gamingpe
//package com.example.sms_autofill

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.Bundle
import android.telephony.SmsMessage
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import android.app.NotificationChannel
import android.app.NotificationManager
import io.flutter.plugin.common.MethodChannel
import java.text.DateFormat
import java.util.Date

class SMSReceiver : BroadcastReceiver() {

    companion object {
        var methodChannel: MethodChannel? = null
    }

    override fun onReceive(context: Context, intent: Intent) {
        val bundle: Bundle? = intent.extras
        val pdus = bundle?.get("pdus") as? Array<*>
        if (pdus != null) {
            val messages = pdus.mapNotNull {
                val format = bundle.getString("format")
                SmsMessage.createFromPdu(it as ByteArray, format)
            }

            val sender = messages.firstOrNull()?.originatingAddress ?: "Unknown"
            val message = messages.joinToString("") { it.messageBody }
            val messageId = messages.hashCode().toString() // Generate a unique message ID (fallback to hashCode if real ID isn't available)

            val receiveDate = messages.firstOrNull()?.timestampMillis ?: System.currentTimeMillis()

            // Format the receive date into the desired format
            val formattedDate = DateFormat.getDateTimeInstance().format(Date(receiveDate))

            // Send to Flutter via MethodChannel
            if (methodChannel != null) {


                methodChannel?.invokeMethod(
                    "onSmsReceived",
                    mapOf("sender" to sender, "message" to message,
                        "id" to messageId,
                        "receiveDate" to formattedDate

                    )
                )
            } else {
                showNotification(context, sender, message)
            }
        }
    }

    private fun showNotification(context: Context, sender: String, message: String) {
        val channelId = "sms_channel"
        val notificationManager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                channelId,
                "SMS Notifications",
                NotificationManager.IMPORTANCE_HIGH
            ).apply {
                description = "Channel for SMS Receiver"
            }
            notificationManager.createNotificationChannel(channel)
        }

        val notification = NotificationCompat.Builder(context, channelId)
            .setContentTitle("New SMS from $sender")
            .setContentText(message)
            .setSmallIcon(android.R.drawable.ic_dialog_email)
            .setPriority(NotificationCompat.PRIORITY_HIGH)
            .build()

        NotificationManagerCompat.from(context).notify(1, notification)
    }
}


