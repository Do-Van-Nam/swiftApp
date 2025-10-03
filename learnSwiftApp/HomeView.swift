//
//  ContentView.swift
//  learnSwiftApp
//
//  Created by Ringme on 3/10/25.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var router: Router
    @State private var name = ""
    @State private var isOn = false
    @State private var value: Double = 0.5
    @State private var count = 0
    let fruits = ["Táo", "Chuối", "Cam"]
    
    var body: some View {
       

            
            ScrollView {
                VStack {
                    Image(systemName: "globe")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                        .foregroundColor(Color.red)
                    Text("Hello, khoii!")
                        .font(.title)
                        .background(Color.secondary)
                        .foregroundColor(.white)
                        .padding()
                    
                    Button(action: {router.goTo(.content)}){
                        Text("go to detail")
                            .font(.title)
                            .background(Color.secondary)
                            .foregroundColor(.white)
                            .padding()
                        
                    }
                    TextField("Nhập tên...", text: $name)
                        .textFieldStyle(.roundedBorder)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(8)
                    Toggle("Bật/Tắt chế độ", isOn: $isOn)
                        .toggleStyle(.switch)
                        .padding()
                    Slider(value: $value, in: 0...1)
                        .padding()
                        .accentColor(.red)
                    
                    
                    ForEach(fruits, id: \.self) { fruit in
                        Text(fruit)
                            .foregroundColor(Color.black)
                            .padding()
                    }
                    Stepper("Giá trị: \(count)", value: $count, in: 0...10)
                        .padding()
                }
                .padding()
                .background(Color.green)
            }
        
            
            HStack(){
                
            }.padding()
                .background(Color.blue)
        
    }
}
    

#Preview {
     
    HomeView()
}
