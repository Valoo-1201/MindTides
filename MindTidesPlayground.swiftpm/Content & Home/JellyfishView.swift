
import Foundation
import SwiftUI

struct JellyfishView: View {
    var body: some View {
        
        if #available(iOS 17.0, *) {
            PhaseAnimator([0, 1]) { phase in
                ZStack {
                    // Jellyfish Head
                    Capsule()
                        .fill(LinearGradient(colors: [.purple.opacity(0.7), .blue.opacity(0.5)], startPoint: .top, endPoint: .bottom))
                        .frame(width: 60, height: 50)
                        .scaleEffect(x: 1 + (phase * 0.1), y: 1 - (phase * 0.1))
                    
                    //Tentacles
                    HStack(spacing: 8) {
                        ForEach(0..<4) { i in
                            Capsule()
                                .fill(Color.blue.opacity(0.4))
                                .frame(width: 3, height: 30 + (CGFloat(i) * 5))
                                .offset(y: 35 + (phase * 10))
                                .animation(.easeInOut(duration: 1).repeatForever().delay(Double(i) * 0.2), value: phase)
                        }
                    }
                }
                .shadow(color: .blue.opacity(0.3), radius: 10)
            }
        } else {
            // Fallback on earlier versions
        }
    }
}
