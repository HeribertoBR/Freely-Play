package com.freelyplay.freely_play.youtube

import com.metrolist.innertubex.InnerTube
import com.metrolist.innertubex.cipher.PlayerConfigRepository
import com.metrolist.innertubex.cipher.RemotePlayerConfigStore
import com.metrolist.innertubex.cipher.YouTubeCipherService
import com.metrolist.innertubex.extraction.AudioQuality
import com.metrolist.innertubex.extraction.ContentHints
import com.metrolist.innertubex.extraction.InnerTubeExtractor
import com.metrolist.innertubex.extraction.YtConfigParserImpl
import io.ktor.client.HttpClient
import io.ktor.client.engine.okhttp.OkHttp

data class YouTubeAudioResult(
    val url: String,
    val headers: Map<String, String>,
    val mimeType: String?,
    val requireBoundedRange: Boolean,
    val rangeChunkSizeBytes: Long,
    val useRangeChunks: Boolean,
) {
    fun toMap(): Map<String, Any?> {
        return mapOf(
            "url" to url,
            "headers" to headers,
            "mimeType" to mimeType,
            "requireBoundedRange" to requireBoundedRange,
            "rangeChunkSizeBytes" to rangeChunkSizeBytes,
            "useRangeChunks" to useRangeChunks,
        )
    }
}

class YouTubeMusicService {

    private val httpClient = HttpClient(OkHttp)

    private val innerTube = InnerTube(httpClient = httpClient)

    private val configStore =
        RemotePlayerConfigStore(
            httpClient = innerTube.httpClient,
            repository = PlayerConfigRepository.disabled(),
        )

    private val cipherService = YouTubeCipherService(innerTube.httpClient, configStore)

    private val extractor =
        InnerTubeExtractor(
            configParser =
                YtConfigParserImpl(
                    innerTube.httpClient,
                    innerTube,
                    configStore,
                    cipherService = cipherService,
                ),
            cipherService = cipherService,
            innerTube = innerTube,
        )

    suspend fun extractAudio(videoId: String): YouTubeAudioResult {
        require(videoId.isNotBlank()) { "El ID de YouTube no puede estar vacío." }

        val hints =
            ContentHints(wantVideo = false)
                .withStreamCapabilities(
                    allowHls = false,
                    allowSabr = false,
                    allowBoundedRange = false,
                )

        val stream =
            requireNotNull(
                extractor.extract(
                    videoId = videoId,
                    hints = hints,
                    audioQuality = AudioQuality.HIGH,
                )
            ) {
                "InnerTubeX no encontró un stream de audio reproducible."
            }

        check(stream.sabrBootstrap == null) { "El transporte SABR todavía no está soportado." }

        check(!stream.requireBoundedRange && !stream.useRangeChunks) {
            "El stream requiere solicitudes por rangos que todavía no están soportadas."
        }

        check(stream.audioUrl.isNotBlank()) { "InnerTubeX devolvió una URL de audio vacía." }

        return YouTubeAudioResult(
            url = stream.audioUrl,
            headers = stream.headers,
            mimeType = stream.mimeType,
            requireBoundedRange = stream.requireBoundedRange,
            rangeChunkSizeBytes = stream.rangeChunkSizeBytes,
            useRangeChunks = stream.useRangeChunks,
        )
    }

    fun close() {
        innerTube.close()
        httpClient.close()
    }
}
