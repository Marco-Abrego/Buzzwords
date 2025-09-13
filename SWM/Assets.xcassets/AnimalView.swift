//
//  AnimalView.swift
//  SWM
//
//  Created by Marco Abrego on 8/16/25.
//

import SwiftUI

struct AnimalView: View {
    var body: some View {
        ZStack{
            Color(.blue)
                .ignoresSafeArea()
            RoundedRectangle(cornerRadius: 20)
                .frame(width: 120, height: 80)
                .foregroundColor(.yellow)
                .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.black, lineWidth: 3))
                .offset(y: -150)
            Text("BUZZWORDS")
                .font(.system(size: 60, weight: .bold))
                .foregroundColor(.yellow)
                .offset(y: -300)
            Text("Spin")
                .font(.system(size: 30, weight: .bold))
                .padding()
                .offset(y: -150)
            Circle()
                .frame(width: 350)
                .foregroundColor(.white)
                .overlay(Circle().stroke(Color.black, lineWidth: 3))
                .offset(y: 120)
            Image("bee")
                .resizable()
                .frame(width: 80, height: 80)
                .offset(x: 100, y: 180)
            Image("cat")
                .resizable()
                .frame(width: 100, height: 75)
            Image("pig")
                .resizable()
                .frame(width: 65, height: 65)
                .offset(x: 120, y: 75)
            Image("cow")
                .resizable()
                .frame(width: 100, height: 100)
                .offset(x: -115, y: 80)
            Image("fox")
                .resizable()
                .frame(width: 70, height: 70)
                .offset(y: 250)
            Image("Dog")
                .resizable()
                .frame(width: 100, height: 75)
                .offset(x: -110, y: 190)
            Image("arrow")
               .resizable()
                .frame(width: 100, height: 100)
                .offset(x: 30,y: 100)
        }//end of ZStack
    }//end of body
}//end of struct

#Preview {
    AnimalView()
}
