import SwiftUI

struct MoodButton: View {
    let label: String
    let icon: String
    let color: Color
    var isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                // Cambiamos Text(icon) por Image(systemName: icon)
                Image(systemName: icon)
                    .font(.system(size: 30))
                
                Text(label)
                    .font(.system(size: 14, weight: .bold, design: .rounded))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(isSelected ? color.opacity(0.15) : Color.white.opacity(0.48))
            .foregroundColor(isSelected ? color : .secondary)
            .cornerRadius(20)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct EnergyButton: View {
    let label: String
    let icon: String
    let color: Color
    var isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: icon).font(.title3)
                Text(label).font(.system(size: 14, weight: .bold, design: .rounded))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(isSelected ? color.opacity(0.15) : Color.white.opacity(0.48))
            .foregroundColor(isSelected ? color : .secondary)
            .cornerRadius(20)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
