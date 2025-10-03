//
//  ContentView.swift
//  learnSwiftApp
//
//  Created by Ringme on 3/10/25.
//

import SwiftUI

struct ThirdView: View {
    @State private var expr = ""
    @State private var isOn = false
    @State private var value: Double = 0.5
    @State private var count = 0
    let numbers = [["7","8","9","+"],
                   ["4","5","6","-"],
                   ["1","2","3","x"],
                   ["0","/","C","="], ]
    func click(_ item:String){
        if item == "C"
        {
            expr = ""
        }
        else if item == "="
        {
            let mathExpr = expr.replacingOccurrences(of: "x", with: "*")
                
                let exp = NSExpression(format: mathExpr)
                if let result = exp.expressionValue(with: nil, context: nil) as? NSNumber {
                    expr = result.stringValue
                } else {
                    expr = "Error"
                }
        }
        else
        {
            expr.append(item)
        }
    }
    var body: some View {
        VStack{
            TextField("Nhap...",text:$expr)
                .textFieldStyle(.roundedBorder)
                .padding()
                
                .cornerRadius(8)
                .frame(width: 285,height: 60)
            ForEach(numbers, id: \.self) { row in
                HStack{
                    ForEach(row,id:\.self){ item in
                        Button(action:{click(item)}){
                            Text(item)
                                .frame(width: 60, height: 60)
                                .background(Color.blue.opacity(0.2))
                                .cornerRadius(10)
                                .font(.title)
                                .foregroundColor(.black)
                        } 
                    }
                }
            }
        }
    }
}




#Preview {
    ThirdView()
}
