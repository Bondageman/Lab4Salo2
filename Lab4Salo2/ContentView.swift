//
//  ContentView.swift
//  Lab4Salo
//
//  Created by ІПЗ-31/1 on 10.10.2025.
//
import SwiftUI
struct ContentView: View {
    @State private var input = ""
    
    var body: some View {
        ZStack {
            LinearGradient(colors:[Color.mint, Color.cyan, Color.indigo], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    Image("Animal-2")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200, alignment: .center)
                        .cornerRadius(30)
                    
                    Text("Chinese Fent BOSS")
                        .bold()
                        .font(.custom("American Typewriter", size: 26))
                    
                    VStack(){
                        Text("Minneapolis")
                        Text("Florida state, USA")
                    }
                    
                    Spacer()
                    
                    VStack(){
                        HStack {
                            Text("Ask Niggachain AI:")
                            Spacer()
                        }
                        
                        TextField("Like: How much cost a fent?", text: $input)
                            .disableAutocorrection(true)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.blue, lineWidth: 2)
                            )
                        
                        
                        Button(action: {
                            print("Іконку натиснуто")
                        }) {
                            HStack {
                                Image(systemName: "bolt")
                                Image(systemName: "bolt")
                                Text("Send")
                                Image(systemName: "bolt")
                                Image(systemName: "bolt")
                            }
                            .padding(EdgeInsets(top: 15, leading: 10, bottom: 15, trailing: 10))
                            .foregroundColor(.white)
                            .background(Color.green)
                            .cornerRadius(8)
                        }
                        .padding(EdgeInsets(top: 75, leading: 10, bottom: 10, trailing: 10))
                    }
                    
                }
                .padding()
                
            }
        }
    }
}
#Preview {
    ContentView()
}


