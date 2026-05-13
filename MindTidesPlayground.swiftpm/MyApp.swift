import SwiftUI
import SwiftData

@available(iOS 17.0, *)
@main
struct MindTidesApp: App {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    
    // Accedemos al contenedor de SwiftData
    let container: ModelContainer

    init() {
        do {
            container = try ModelContainer(for: TaskItem.self, JournalEntry.self, UserProfile.self)
        } catch {
            fatalError("No se pudo inicializar el ModelContainer")
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView() // Tu vista principal
                .onAppear {
                    if !hasCompletedOnboarding {
                        // Insertar datos automáticamente para el juez
                        DataSeed.setupInitialData(modelContext: container.mainContext)
                        hasCompletedOnboarding = true
                    }
                }
        }
        .modelContainer(container)
    }
}

