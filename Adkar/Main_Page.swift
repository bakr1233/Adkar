//
//  Main_Page.swift
//  Adkar
//
//  Created by Bakr Bouhaya on 1/6/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            // Background
            Color(UIColor(red: 0.85, green: 0.74, blue: 0.56, alpha: 1.0))
                .ignoresSafeArea()

            // Top Brown Shape
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color(UIColor(red: 0.85, green: 0.74, blue: 0.56, alpha: 1.0)))
                .frame(width: 390, height: 100)
                .position(x: 195, y: 60)
            
            // Buttons
            VStack(spacing: 20) {
                Button(action: {
                    // Handle button tap for "أذكار الصباح"
                }) {
                    HStack {
                        Text("أذكار الصباح")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(Color.white)
                        Spacer()
                        Image(systemName: "sun.max.fill")
                            .font(.largeTitle)
                            .foregroundColor(Color.white)
                    }
                    .padding()
                    .frame(width: 300, height: 60)
                    .background(Color(UIColor(red: 0.85, green: 0.74, blue: 0.56, alpha: 1.0)))
                    .cornerRadius(10)
                    .shadow(radius: 5)
                }

                Button(action: {
                    // Handle button tap for "أذكار المساء"
                }) {
                    HStack {
                        Text("أذكار المساء")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(Color.white)
                        Spacer()
                        Image(systemName: "moon.fill")
                            .font(.largeTitle)
                            .foregroundColor(Color.white)
                    }
                    .padding()
                    .frame(width: 300, height: 60)
                    .background(Color(UIColor(red: 0.85 , green: 0.74, blue: 0.56, alpha: 1.0)))
                    .cornerRadius(10)
                    .shadow(radius: 5)
                }
            }
            .padding(.top, 120)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
