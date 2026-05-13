import Foundation
import SwiftUI

struct TimeEfficiencyCard: View {
    let data = getTimeContext()
    let brandColor = Color(red: 0.6549, green: 0.5098, blue: 0.8510)
    
    var body: some View {
        HStack(spacing: 15) {
            ZStack {
                Circle()
                    .fill(brandColor.opacity(0.1))
                    .frame(width: 45, height: 45)
                Image(systemName: data.icon)
                    .foregroundColor(brandColor)
                    .font(.title3)
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text(data.period)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .fontWeight(.medium)
                
                Text(data.message)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(20)
        .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 5)
        .padding(.horizontal)
    }
}
