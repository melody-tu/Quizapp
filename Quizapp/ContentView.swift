import SwiftUI

//
//  ContentView.swift
//  Quizapp
//
//  Created by 114-2Workshop16 on 2026/5/16.
//

struct ContentView: View {
    @State private var questions = Array(allQuestions.shuffled().prefix(10))
    @State private var currentQuestionIndex = 0
    @State private var score = 0
    @State private var showResult = false
    @State private var navigateToScore = false

    var currentQuestion: Question {
        questions[currentQuestionIndex]
    }
    var body: some View {
        NavigationStack {
            ZStack {
                Image("taiwan")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                    .blur(radius: 3)

                LinearGradient(
                    colors: [
                        Color.black.opacity(0.25),
                        Color.clear,
                        Color.black.opacity(0.25)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 45) {
                    Text("台灣知多少")
                        .font(.system(size: 42, weight: .black))
                        .bold()
                        .foregroundColor(.white)
                        .shadow(radius: 5)
                        .padding(.top, 40)

                    VStack(spacing: 10) {
                        Text("第 \(currentQuestionIndex + 1) 題 / 10")
                            .bold()
                            .font(.headline)
                            .foregroundColor(.white)

                        ProgressView(value: Double(currentQuestionIndex + 1), total: 10)
                            .padding(.horizontal)
                            .scaleEffect(y: 2)
                    }

                    VStack(spacing: 20) {
                        Text(currentQuestion.question)
                            .font(.title2)
                            .bold()
                            .multilineTextAlignment(.center)
                            .padding()
                            .frame(height: 90)

                        ForEach(currentQuestion.options.shuffled(), id: \.self) { option in
                            Button {
                                answerQuestion(option)
                            } label: {
                                Text(option)
                                    .font(.headline)
                                    .foregroundColor(.black)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(20)
                                    .shadow(radius: 3)
                            }
                            .disabled(showResult)
                        }
                    }
                    .padding()
                    .background(Color.white.opacity(0.7))
                    .cornerRadius(30)
                    .padding()

                    Text("目前分數：\(score)")
                        .font(.title3)
                        .bold()
                        .foregroundColor(.white)
                }
                .padding()
            }
            .navigationDestination(isPresented: $navigateToScore) {
                ScoreView(score: score)
                    .onDisappear { resetGame() }
            }
        }
    }

    func resetGame() {
        questions = Array(allQuestions.shuffled().prefix(10))
        currentQuestionIndex = 0
        score = 0
    }

    func answerQuestion(_ option: String) {
        showResult = true
        if option == currentQuestion.answer {
            score += 10
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            showResult = false
            if currentQuestionIndex < 9 {
                currentQuestionIndex += 1
            } else {
                navigateToScore = true
            }
        }
    }
}

#Preview {
    ContentView()
}

