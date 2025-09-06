//
//  ContentView.swift
//  Adkar
//
//  Created by Bakr Bouhaya on 1/5/25.
//

import SwiftUI

struct AdkarAppView: View {
    var body: some View {
        ZStack {
            // Background color
            Color("BackgroundColor")
                .edgesIgnoringSafeArea(.all)
            
            // Decorative shapes
            VStack {
                Spacer()
                Image("TopDesign")
                    .frame(width: 50, height: 50)
                    .position(x: 52, y: 193)
                
                Image("TopDesign")
                    .frame(width: 50, height: 50)
                    .scaleEffect(x: -1, y: 1) // Flip horizontally
                    .position(x: UIScreen.main.bounds.width - 52, y: -196) // Opposite side
            }
            VStack {
                Image("BottomDesign1")
                    .frame(width: 50, height: 50)
                    .position(x: 80, y: 570)
                    .rotationEffect(.degrees(-3))
                
                Image("BottomDesign1")
                    .frame(width: 50, height: 50)
                    .scaleEffect(x: -1, y: 1) // Flip horizontally
                    .position(x: UIScreen.main.bounds.width - 100, y: 175) // Opposite side
                    .rotationEffect(.degrees(3))
                
            }
            VStack {
                Image("BottomDesign2")
                    .frame(width: 50, height: 50)
                    .position(x: 19, y: 655)
                    .rotationEffect(.degrees(-11))
                
                Image("BottomDesign2")
                    .frame(width: 50, height: 50)
                    .scaleEffect(x: -1, y: 1) // Flip horizontally
                    .position(x: UIScreen.main.bounds.width - 92, y: 266) // Opposite side
                    .rotationEffect(.degrees(11))
                    
            }
            
            VStack {
                Spacer(minLength: 50)
                
                // Book Icon
                Image(systemName: "book")
                    .font(.system(size: 70))
                    .foregroundColor(.black.opacity(0.8))
                    .padding(.top, 30)
                
                // App Description
                Text("""
                The Adkar app helps you stay consistent in daily Adhkar, build a stronger connection with Allah, and make dhikr a part of your routine.
                """)
                    .font(.body)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(10)
                    .frame(width: 250, height: 150)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color("TextBox").opacity(0.9))
                            .shadow(color: Color.black.opacity(0.2), radius: 10, x: 0, y: 5)
                    )
                    .padding(.horizontal, 40)
                
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top) // Align the VStack to the top
                    .padding(.top, 80) // Add padding from the top if needed
                
                Spacer()
                
                // Enter Button
                Button(action: {
                    print("Enter button tapped")
                }) {
                    Text("ENTER")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.brown)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 50)
                                .fill(Color(.white))
                                .shadow(color: Color.brown.opacity(1), radius: 20, x: 0, y: 4)
                        )
                }
                .frame(width: 150)
                .padding(.bottom, 220)
            }
        }
    }
}

struct AdkarAppView_Previews: PreviewProvider {
    static var previews: some View {
        AdkarAppView()
            .preferredColorScheme(.light) // Switch between light and dark mode for testing
    }
}


