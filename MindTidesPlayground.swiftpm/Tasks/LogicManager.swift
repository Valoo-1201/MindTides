
import Foundation
import NaturalLanguage

struct LogicManager {
   
    static func getSentimentScore(text: String) -> Double {
        let tagger = NLTagger(tagSchemes: [.sentimentScore])
        tagger.string = text
        let (sentiment, _) = tagger.tag(at: text.startIndex, unit: .paragraph, scheme: .sentimentScore)
        return Double(sentiment?.rawValue ?? "0") ?? 0
    }

    static func split(taskTitle: String, moodScore: Double = 0) -> [String] {
        let title = taskTitle.lowercased()
        var steps: [String] = []
        
       
        let timeLabel = moodScore < -0.2 ? "5 min" : "7 min"
        
        if title.contains("read") || title.contains("study") {
            steps = ["Scan headings", "Deep read section 1", "Summarize"]
        } else if title.contains("solve") || title.contains("math") || title.contains("physics") {
            steps = ["List variables", "Apply formula", "Verify units"]
        } else {
            steps = ["Setup", "Execution", "Review"]
        }
        
        return steps.map { "\($0) (\(timeLabel))" }
    }
}
