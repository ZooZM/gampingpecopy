//import android.app.*
//import android.content.Context
//import android.content.Intent
//import android.graphics.BitmapFactory
//import android.media.projection.MediaProjection
//import android.media.projection.MediaProjectionManager
//import android.os.Build
//import android.os.IBinder
//import android.util.Log
//import androidx.core.app.NotificationCompat
////import com.example.sms_autofill.ScreenCaptureService

//class ScreenCaptureService : Service() {
//    private val mediaProjectionManager: MediaProjectionManager by lazy {
//        getSystemService(Context.MEDIA_PROJECTION_SERVICE) as MediaProjectionManager
//    }
//
//    private var mediaProjection: MediaProjection? = null
//
//    override fun onCreate() {
//        super.onCreate()
//        createNotificationChannel()
//    }
//
//    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
//        // Create notification for foreground service
//        val notification = NotificationCompat.Builder(this, "foreground_service_channel")
//            .setContentTitle("Screen Capture Service")
//            .setContentText("Screen capture is running")
//            .setSmallIcon(R.drawable.ic_notification)
//            .setLargeIcon(BitmapFactory.decodeResource(resources, R.drawable.ic_notification))
//            .setPriority(NotificationCompat.PRIORITY_DEFAULT)
//            .build()
//
//        // Start foreground service with the appropriate service type for API 34+
//        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) { // Android 14+
//            startForeground(1, notification, Service.FOREGROUND_SERVICE_TYPE_MEDIA_PROJECTION)
//        } else {
//            startForeground(1, notification) // For older versions
//        }
//
//        // Request MediaProjection permission
//        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
//            val permissionIntent = mediaProjectionManager.createScreenCaptureIntent()
//            permissionIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
//            startActivity(permissionIntent)
//        }
//
//        return START_STICKY
//    }
//
//    override fun onBind(intent: Intent?): IBinder? {
//        return null
//    }
//
//    private fun createNotificationChannel() {
//        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
//            val channel = NotificationChannel(
//                "foreground_service_channel",
//                "Foreground Service Channel",
//                NotificationManager.IMPORTANCE_DEFAULT
//            )
//            val notificationManager = getSystemService(NotificationManager::class.java)
//            notificationManager.createNotificationChannel(channel)
//        }
//    }
//}
