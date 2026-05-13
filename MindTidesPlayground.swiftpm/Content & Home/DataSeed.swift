
import Foundation
import SwiftData

struct DataSeed {
    @available(iOS 17, *)
    @MainActor
    static func setupInitialData(modelContext: ModelContext) {
        // 1. Crear el Perfil Automático
        let autoProfile = UserProfile(
            name: "Vale",
            university: "UDLAP",
            major: "Physics",
            semester: 2,
            researchInterest: "Rocketry"
        )
        modelContext.insert(autoProfile)
        
        // 2. Crear Tareas con progreso (algunas completadas y otras no)
        let tasks = [
            // TAREAS COMPLETADAS (Para mostrar progreso)
            TaskItem(
                title: "Revisar temario de Calor y Ondas",
                priority: .high,
                subtasks: ["Capítulo 1", "Leyes de la termodinámica"],
                isCompleted: true // <--- Esta ya cuenta para el progreso
            ),
            TaskItem(
                title: "Instalar software de simulación",
                priority: .medium,
                subtasks: ["OpenRocket", "Matlab"],
                isCompleted: true // <--- Esta también
            ),
            
            // TAREAS PENDIENTES
            TaskItem(
                title: "Cálculo de empuje del motor",
                priority: .high,
                subtasks: ["Ecuación de empuje", "Verificar unidades"],
                isCompleted: false
            ),
            TaskItem(
                title: "Ensayo sobre el Tiempo",
                priority: .low,
                subtasks: ["Introducción", "Perspectiva Cuántica"],
                isCompleted: false
            ),
            TaskItem(
                title: "Preparar presentación UDLAP",
                priority: .medium,
                subtasks: ["Diseño de diapositivas"],
                isCompleted: false
            )
        ]
        
        for task in tasks {
            modelContext.insert(task)
        }
    }
}
