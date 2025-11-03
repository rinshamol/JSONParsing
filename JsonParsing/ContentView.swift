//
//  ContentView.swift
//  JsonParsing
//
//  Created by Zakkariya K.A on 03/11/25.
//

import SwiftUI


struct ContentView: View {
    let file = """
    [
        {
            "name" : "Rinsha",
            "age" : 22,
            "grade" : "A"
        },
        {
            "name" : "Aadhil",
            "age" : 22,
            "grade" : "A"
        }
    ]
    """.data(using: .utf8)
    @State var result : [Students] = []
    var body: some View {
        VStack {
            ForEach(result, id: \.name){ res in
                HStack{
                    Text(res.name)
                    Text("\(res.age)")
                    Text(res.grade)
                }
                
            }
            
            
            }
            Button("Encode data") {
                if let encoded = try? JSONEncoder().encode(result), let jsonString = String(data : encoded, encoding: .utf8) {
                    print(jsonString)
                }
                
            }
            .onAppear(){
                if let decoded =  try? JSONDecoder().decode([Students].self, from: file!){
                    result = decoded
                }
            
        }
            .padding()
    }
}



#Preview {
    ContentView()
}
