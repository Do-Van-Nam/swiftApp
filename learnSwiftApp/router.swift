import Foundation
import SwiftUI
// 1. Định nghĩa enum màn hình
enum Screen: Hashable {
    case home
    case content
    case second
    case login
}

// 2. Tạo Router quản lý navigation
class Router: ObservableObject {
    @Published var path = NavigationPath()
    
    func goTo(_ screen: Screen) {
        path.append(screen)
    }
    
    func goBack() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
    
    func goRoot() {
        path.removeLast(path.count)
    }
}

struct AppNavigationView: View {
    @StateObject private var router = Router()
    
    var body: some View {
        NavigationStack(path: $router.path) {
            LoginView() 
                .navigationDestination(for: Screen.self) { screen in
                    switch screen {
                    case .home:
                          HomeView()
                    case .content:
                        ContentView()
                    case .second:
                        SecondView()
                    case .login:
                        LoginView()
                        
                    }
                }
        }.environmentObject(router)
    }
}
