//
//  LoginViewModel.swift
//  learnSwiftApp
//
//  Created by Ringme on 3/10/25.
//

import Foundation
import Combine

class LoginViewModel: ObservableObject {
    @Published var count: Int = 0
    
    func increment() {
        count += 1
    }
    
    func decrement() {
        count -= 1
    }
    
    
}
