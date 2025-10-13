//
//  loginView.swift
//  learnSwiftApp
//
//  Created by Ringme on 3/10/25.
//

import Foundation
import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel = LoginViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            Button("Đăng nhập") { }
                .primaryButton()
            Text("Giá trị: \(viewModel.count)")
                .font(.largeTitle)
            
            HStack {
                Button("-") {
                    viewModel.decrement()
                }
                .padding()
                .background(Color.red.opacity(0.2))
                .cornerRadius(8)
                
                Button("+") {
                    viewModel.increment()
                }
                .padding()
                .background(Color.green.opacity(0.2))
                .cornerRadius(8)
            }
        }
        .padding()
    }
}

#Preview {
    LoginView()

}
