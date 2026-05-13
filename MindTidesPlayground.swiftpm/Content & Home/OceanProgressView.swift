import Foundation
import SwiftUI
import SwiftUI

struct OceanProgressView: View {
    var progress: CGFloat
    @State private var waveOffset = Angle(degrees: 0)
    @State private var tentacleMovement: CGFloat = 0
    
    var body: some View {
        
        ZStack {
            RoundedRectangle(cornerRadius: 30)
                .fill(LinearGradient(colors: [.orange.opacity(0.15), .blue.opacity(0.3)],
                                     startPoint: .top, endPoint: .bottom))
            
            //Tide
            WaveShape(offset: waveOffset, percent: progress)
                .fill(LinearGradient(colors: [.purple.opacity(0.4), .blue.opacity(0.7)],
                                     startPoint: .top, endPoint: .bottom))
                .clipShape(RoundedRectangle(cornerRadius: 30))
            
            //Central content
            VStack(spacing: 60) {
              
                ZStack {
                    Capsule()
                        .fill(LinearGradient(colors: [.purple.opacity(0.4), .indigo.opacity(0.4)],
                                             startPoint: .top, endPoint: .bottom))
                        .frame(width: 75, height: 65)
                        .scaleEffect(x: 1 + (tentacleMovement * 0.05), y: 1 - (tentacleMovement * 0.05)) // Expansión lateral
                    Capsule()
                        .fill(LinearGradient(colors: [.purple.opacity(0.8), .indigo],
                                             startPoint: .top, endPoint: .bottom))
                        .frame(width: 55, height: 45)
                        .scaleEffect(x: 1 + (tentacleMovement * 0.05), y: 1 - (tentacleMovement * 0.05)) // Expansión lateral
                        .offset(y: -10)
                    
                    
                    HStack(spacing: 8) {
                        ForEach(0..<5) { _ in
                            Capsule()
                                .fill(Color.purple.opacity(0.5))
                                .frame(width: 4, height: 50)
                            
                                .offset(y: 50)
                        }
                    }
                }
                .shadow(color: .purple.opacity(0.3), radius: 10)
                
                VStack {
                    Text("\(Int(progress * 300)) / 300 min")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundColor(Color(red: 0.2, green: 0.2, blue: 0.6))
                    
                    Text("This week • \(Int(progress * 100))% completed")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
        }
        .frame(height: 350)
        .onAppear {
            withAnimation(.linear(duration: 3).repeatForever(autoreverses: false)) {
                waveOffset = Angle(degrees: 360)
                tentacleMovement = 1.0
            }
        }
    }
}

#Preview {
    OceanProgressView(progress: 0.42)
        .padding()
}

