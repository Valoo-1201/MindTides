import SwiftUI

struct SplashScreenView: View {
    @State private var isActive = false
    
    // Estados para la animación de la medusa
    @State private var tentacleMovement: CGFloat = 0
    @State private var jellyfishOffset: CGFloat = 20
    
    // Estados para el "Splash" de colores
    @State private var splashScale: CGFloat = 0
    @State private var splashOpacity: Double = 0.5
    
    var body: some View {
        if isActive {
            ContentView()
        } else {
            ZStack {
                // 1. Fondo de colores temáticos (Splash)
                ZStack {
                    Circle() // Splash Púrpura
                        .fill(Color.purple.opacity(0.3))
                        .scaleEffect(splashScale * 1.2)
                    
                    Circle() // Splash Azul
                        .fill(Color.blue.opacity(0.2))
                        .scaleEffect(splashScale * 1.5)
                    
                    Circle() // Splash Índigo
                        .fill(Color.indigo.opacity(0.1))
                        .scaleEffect(splashScale * 2.0)
                }
                .opacity(splashOpacity)
                
                VStack(spacing: 40) {
                    // 2. La Medusa (Extraída de OceanProgressView)
                    ZStack {
                        // Tentáculos
                        HStack(spacing: 8) {
                            ForEach(0..<5) { _ in
                                Capsule()
                                    .fill(Color.purple.opacity(0.5))
                                    .frame(width: 4, height: 50)
                                    .offset(y: 35)
                            }
                        }
                        
                        // Cuerpo exterior
                        Capsule()
                            .fill(LinearGradient(colors: [.purple.opacity(0.4), .indigo.opacity(0.4)],
                                                 startPoint: .top, endPoint: .bottom))
                            .frame(width: 85, height: 75)
                            .scaleEffect(x: 1 + (tentacleMovement * 0.05), y: 1 - (tentacleMovement * 0.05))
                        
                        // Cuerpo interior
                        Capsule()
                            .fill(LinearGradient(colors: [.purple.opacity(0.8), .indigo],
                                                 startPoint: .top, endPoint: .bottom))
                            .frame(width: 65, height: 55)
                            .scaleEffect(x: 1 + (tentacleMovement * 0.05), y: 1 - (tentacleMovement * 0.05))
                            .offset(y: -10)
                    }
                    .shadow(color: .purple.opacity(0.4), radius: 15)
                    .offset(y: jellyfishOffset)
                    
                    // 3. Título
                    Text("MindTides")
                        .font(.system(size: 45, weight: .bold, design: .rounded))
                        .foregroundColor(Color(red: 0.1, green: 0.2, blue: 0.4))
                        .tracking(2)
                }
            }
            .onAppear {
                // Animación del Splash de colores
                withAnimation(.easeOut(duration: 1.5)) {
                    splashScale = 1.0
                    splashOpacity = 0
                }
                
                // Animación de flotación de la medusa
                withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
                    jellyfishOffset = -20
                    tentacleMovement = 1.0
                }
                
                // Transición a la pantalla principal
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        self.isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    SplashScreenView()
}

