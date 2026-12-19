import Foundation

/// The models, with the copy from their brand cards.
enum ModelID: String, CaseIterable, Identifiable, Sendable {
    case voz, align, clear, ear, redact, gist, title, emo, tongue, toxic, shapes, moderator, eye, face, who, uhm, clips, groove

    var id: String { rawValue }

    struct Info: Sendable {
        let name: String
        /// The brand category, on the card's pill.
        let kind: String
        /// What it does, in a few words.
        let task: String
        let about: String
        /// The brand color, by its token name.
        let color: String
        /// How much the first run downloads.
        let mb: Double
    }

    var info: Info {
        switch self {
        case .voz: Info(name: "Voz", kind: "Speech recognition", task: "Speech to text", about: "Transcribes speech, with a timing for every word.", color: "dark-teal", mb: 466)
        case .align: Info(name: "Align", kind: "Word timestamps", task: "Word timings", about: "Moves each word's start and end onto the audio, so captions and cuts land on the word.", color: "faun", mb: 1.1)
        case .clear: Info(name: "Clear", kind: "Speech enhancement", task: "Clean up speech", about: "Takes background noise and echo out of a recording.", color: "teal", mb: 47)
        case .ear: Info(name: "Ear", kind: "Language identification", task: "Spoken language", about: "Names the language someone is speaking.", color: "light-peach", mb: 10)
        case .redact: Info(name: "Redact", kind: "PII redaction", task: "Remove personal data", about: "Finds and masks names, emails, phone numbers, and addresses.", color: "forest", mb: 24)
        case .gist: Info(name: "Gist", kind: "Content topic tagging", task: "Topics", about: "Names the topic of a text.", color: "stone", mb: 74)
        case .title: Info(name: "Title", kind: "Titles and descriptions", task: "Title and description", about: "Writes a short factual title and a one- or two-sentence description for a text.", color: "cool-grey", mb: 247)
        case .emo: Info(name: "Emo", kind: "Emoji suggestions", task: "Emoji", about: "Picks the emoji that fit a text.", color: "terracotta", mb: 11)
        case .tongue: Info(name: "Tongue", kind: "Language identification", task: "Text language", about: "Names the language a text is written in.", color: "ink", mb: 2)
        case .toxic: Info(name: "Toxic", kind: "Hate speech triage", task: "Hate speech", about: "Flags hateful, abusive, and threatening text, in 35 languages.", color: "clay-red", mb: 103)
        case .shapes: Info(name: "Shapes", kind: "Shape recognition", task: "Sketch to shape", about: "Turns a rough stroke into the clean shape it was meant to be.", color: "sand", mb: 1.2)
        case .moderator: Info(name: "Moderator", kind: "Content moderation", task: "Image safety", about: "Checks whether a photo is safe to show.", color: "warm-grey", mb: 9)
        case .eye: Info(name: "Eye", kind: "Image scoring", task: "Photo understanding", about: "Reads a photo: what it shows, the people and faces in it, and whether it is worth keeping.", color: "slate", mb: 63)
        case .face: Info(name: "Face", kind: "Face matching", task: "People in photos", about: "Finds the same person across your photos.", color: "forest", mb: 26)
        case .who: Info(name: "Who", kind: "Who said what", task: "Speaker labels", about: "Tells the voices in a recording apart, with when each one speaks.", color: "rosewood", mb: 84)
        case .uhm: Info(name: "Uhm", kind: "Filler-word detection", task: "Filler words", about: "Finds every uh, um, and hmm in a recording, with its time.", color: "sage", mb: 45)
        case .clips: Info(name: "Clips", kind: "Clip selection", task: "Highlight clips", about: "Picks the moments worth sharing from a talk, a podcast, or a meeting.", color: "dusty-pink", mb: 284)
        case .groove: Info(name: "Groove", kind: "Music analysis", task: "Beats and sections", about: "Finds the beats, bars, tempo, drum hits, and sections of a song.", color: "chocolate", mb: 4)
        }
    }

    var page: URL { URL(string: "https://desertant.com/models/\(rawValue)/")! }
}
