import Foundation
import Title

/// Title, downloaded through the SDK's catalog and loaded on first use.
final class TitleRunner: ModelRunner, @unchecked Sendable {
    private let lock = NSLock()
    private var loading: Task<Titles, Error>?

    func isDownloaded() -> Bool { TitleModel.isAvailable() }

    func prepare(progress: @escaping @Sendable (Double) -> Void) async throws {
        _ = try await model(progress: progress)
    }

    private func model(progress: @escaping @Sendable (Double) -> Void = { _ in }) async throws -> Titles {
        let task = lock.withLock {
            if let loading { return loading }
            let task = Task {
                let stored = try await TitleModel.resolve { progress($0.fraction) }
                return try await Titles(directory: URL(filePath: stored.rootPath))
            }
            loading = task
            return task
        }
        do { return try await task.value } catch {
            lock.withLock { if loading == task { loading = nil } }
            throw error
        }
    }

    func describe(_ text: String) async throws -> (title: String, description: String) {
        let card = try await model().describe(text)
        return (card.title, card.description)
    }
}
