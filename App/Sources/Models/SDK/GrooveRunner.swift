import Foundation
import Groove

final class GrooveRunner: ModelRunner {
    private let groove = Groove()
    private let serial = Serial()

    func isDownloaded() -> Bool { groove.isDownloaded() }

    func prepare(progress: @escaping @Sendable (Double) -> Void) async throws {
        try await groove.download(progress: progress)
    }

    /// Mono samples at any rate.
    func analyze(_ samples: [Float], sampleRate: Double) async throws -> Music {
        let groove = groove
        return try await serial.run {
            let song = try await groove.analyze(samples: samples, sampleRate: sampleRate)
            return Music(
                tempo: song.tempo, beatsPerBar: song.beatsPerBar,
                beats: song.beats.map { .init(time: $0.time, bar: $0.bar, beat: $0.beat) },
                hits: song.hits.map { .init(time: $0.time, kind: $0.kind.rawValue, strength: $0.strength) },
                sections: song.sections.map { .init(start: $0.start, end: $0.end, group: $0.group, energy: $0.energy) })
        }
    }
}
