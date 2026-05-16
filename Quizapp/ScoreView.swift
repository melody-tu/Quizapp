//
//  ScoreView.swift
//  Quizapp
//
//  Created by 114-2Workshop16 on 2026/5/16.
//

import SwiftUI

struct ScoreView: View {
    @Environment(\.dismiss) private var dismiss

    let score: Int

    var body: some View {

        ZStack {
            
            Image("score")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .blur(radius: 3)
            
            VStack(spacing: 30) {
                
                Text("測驗完成 ")
                    .font(.largeTitle)
                    .bold()
                Text("你的總分")
                    .font(.title2)
                
                Text("\(score) 分")
                    .font(.system(size: 60, weight: .bold))
                    .foregroundColor(.blue)
                
                Text("答對 \(score / 10) 題")
                    .font(.title3)
                
                if score == 100 {
                    Text("太厲害了！你根本台灣觀光大使")
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                } else if score >= 70 {
                    Text("很不錯！你對台灣很熟悉")
                        .multilineTextAlignment(.center)
                } else {
                    Text("可以再多去台灣各地旅行看看喔")
                        .multilineTextAlignment(.center)
                }
                Button {

                    dismiss()

                } label: {

                    Text("重新測驗")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(20)
                }
                .padding(.horizontal)
            }
            .padding()
        }
    }
}

#Preview {
       ScoreView(score: 80)
        }

