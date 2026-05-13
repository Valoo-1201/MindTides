import Foundation
import SwiftUI

struct WaveShape: Shape {
    var offset: Angle
    var percent: Double
    
    // Esto permite que SwiftUI anime la ola suavemente
    var animatableData: Double {
        get { offset.degrees }
        set { offset = Angle(degrees: newValue) }
    }
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        // Calculamos la altura basada en el progreso (0.0 a 1.0)
        let lowHeight = (1.0 - percent) * rect.height
        
        path.move(to: CGPoint(x: 0, y: lowHeight))
        
        // Dibujamos la onda usando una función Seno
        for x in stride(from: 0, to: rect.width, by: 1) {
            let relativeX = x / rect.width
            let sine = sin(relativeX * 2 * .pi + offset.radians)
            let y = lowHeight + (sine * 10) // 10 es la altura de la cresta
            path.addLine(to: CGPoint(x: x, y: y))
        }
        
        path.addLine(to: CGPoint(x: rect.width, y: rect.height))
        path.addLine(to: CGPoint(x: 0, y: rect.height))
        path.closeSubpath()
        
        return path
    }
}
