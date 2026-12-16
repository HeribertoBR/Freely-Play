
package com.freelyplay.freely_play

import com.freelyplay.freely_play.youtube.YouTubeMusicService
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

class MainActivity : FlutterActivity() {

    companion object {
        private const val CHANNEL =
            "com.freelyplay.freely_play/youtube_music"
    }

    private val activityScope =
        CoroutineScope(SupervisorJob() + Dispatchers.Main)

    private lateinit var youtubeService: YouTubeMusicService

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        youtubeService = YouTubeMusicService()

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->

            when (call.method) {
                "resolveAudio" -> {
                    val videoId = call.argument<String>("videoId")

                    if (videoId.isNullOrBlank()) {
                        result.error(
                            "INVALID_VIDEO_ID",
                            "El ID de YouTube es obligatorio.",
                            null
                        )
                        return@setMethodCallHandler
                    }

                    activityScope.launch {
                        try {
                            val audioResult = withContext(Dispatchers.IO) {
                                youtubeService.extractAudio(videoId)
                            }

                            result.success(audioResult.toMap())

                        } catch (exception: CancellationException) {
                            throw exception

                        } catch (exception: Exception) {
                            result.error(
                                "YOUTUBE_RESOLUTION_ERROR",
                                exception.message ?: "No se pudo resolver el audio.",
                                null
                            )
                        }
                    }
                }

                else -> result.notImplemented()
            }
        }
    }

    override fun onDestroy() {
        activityScope.cancel()

        if (::youtubeService.isInitialized) {
            youtubeService.close()
        }

        super.onDestroy()
    }
}
