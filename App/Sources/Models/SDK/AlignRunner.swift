import Align
import Foundation

final class AlignRunner: ModelRunner {
    private let align = Align()
    private let serial = Serial()

    func isDownloaded() -> Bool { align.isDownloaded() }

    func prepare(progress: @escaping @Sendable (Double) -> Void) async throws {
        try await align.download(progress: progress)
    }

    /// The same words, with their times moved onto the 16 kHz mono audio, and
    /// how many moved. A language Align does not know keeps the times it came with.
    func refine(_ words: [Transcript.Word], audio: [Float], language: String) async throws -> (words: [Transcript.Word], refined: Int) {
        let align = align
        return try await serial.run {
            let fixed = try await align.refine(words.map { WordTiming(text: $0.text, start: $0.start, end: $0.end) },
                                               audio: audio, sampleRate: 16_000, languageCode: language)
            return (fixed.map { Transcript.Word(text: $0.text, start: $0.start, end: $0.end) }, fixed.count { $0.refined })
        }
    }
}
