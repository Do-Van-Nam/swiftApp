//
//  ContentView.swift
//  learnSwiftApp
//
//  Created by Ringme on 3/10/25.
//

import SwiftUI

struct ContentView: View {
    @State private var name = ""
    @State private var isOn = false
    @State private var value: Double = 0.5
    @State private var count = 0
    let fruits = ["Táo", "Chuối", "Cam"]
    @EnvironmentObject var router: Router
    
    var body: some View {
        TabView{
            SecondView()
                .tabItem{
                    Label( "Second",systemImage:"house.fill")}
            ThirdView()
                .tabItem{
                    Label( "Third",systemImage:"gearshape.fill")}
        }
    }
}


#Preview {
    ContentView()
}
