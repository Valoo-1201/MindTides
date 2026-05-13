import SwiftUI


struct ContentView: View {
    @State private var selectedTab = 0
    
    
    
    var body: some View {
            TabView(selection: $selectedTab) {
                NavigationStack {
                    if #available(iOS 17.0, *) {
                        HomeView(selectedTab: $selectedTab)
                    } else {
                        // Fallback on earlier versions
                    }
                        
                }
                .tag(0)
                .tabItem { Label("Home", systemImage: "house") }
            NavigationStack {
                if #available(iOS 17.0, *) {
                    TasksView()
                } else {
                    // Fallback on earlier versions
                }
                    
            }
            .tag(1)
            .tabItem {
                Label("Tasks", systemImage: "list.bullet")
            }
            
            NavigationStack {
                TimerView()
            }
            .tag(2)
            .tabItem {
                Label("Timer", systemImage: "timer")
            }
            
            NavigationStack {
                if #available(iOS 17.0, *) {
                    JournalView()
                } else {
                    // Fallback on earlier versions
                }
                    
            }
            .tag(3)
            .tabItem {
                Label("Journal", systemImage: "book")
            }
            
            NavigationStack {
                if #available(iOS 17.0, *) {
                    ProgressView()
                } else {
                    // Fallback on earlier versions
                }
                    
            }
            .tag(4)
            .tabItem {
                Label("Progress", systemImage: "chart.bar")
            }
        
        }
        .tint(.black)
        .preferredColorScheme(.light)
    }
    }
    
#Preview {
        ContentView()
    }
