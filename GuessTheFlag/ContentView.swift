//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by ARNAV SINGH on 10/08/26.
//

import SwiftUI

struct ContentView: View {
    @State private var countries = ["Estonia" ,"France" , "Germany" ,"Ireland" , "Italy" , "Nigeria" , "Poland","Spain" , "UK" , "Ukraine" , "US"].shuffled()
    @State private var CorrectAns = Int.random(in: 0...2)
    @State private var ScoreTitle  = ""
    @State private var ShowingScore  = false
    @State private var Score = 0
    @State private var Count  = 0;
    @State private var ShowEndAlert = false
    
    let TotalQues = 8
    var body: some View {
        ZStack{
            LinearGradient(colors: [.mint, .teal], startPoint: .top, endPoint: .bottom).ignoresSafeArea()
            
            VStack(spacing: 20){
                VStack{
                    Text("TAP THE FLAG OF: ").foregroundStyle(.white)
                    Text(countries[CorrectAns]).foregroundStyle(.black).font(.largeTitle.weight(.semibold)).shadow(radius: 10)
                }
                ForEach(0..<3){number in
                    Button(){
                        flagTapped(number)
                    } label: {
                        Image(countries[number])
                            .resizable()
                            .scaledToFit()
                            .frame(width: 200, height: 130)
                    }
                    
                    
                }
                
            }
            
            
        }.alert(ScoreTitle , isPresented: $ShowingScore){
            Button("CONTINUE" , action: AskQues)
        } message: {
            Text("YOUR SCORE IS \(Score)/\(Count)")
        }
        .alert("ROUND OVER", isPresented: $ShowEndAlert) {
                    Button("RESET", action: ResetGame)
        } message: {
                    Text("FINAL SCORE: \(Score)/\(TotalQues)")
        }
    }
        func flagTapped(_ num : Int){
            if num == CorrectAns {
                ScoreTitle = "CORRECT"
                Count += 1
                IncScore()
            }
            else {ScoreTitle = "FALSE"
            Count += 1}
            
            if(Count == TotalQues){ShowEndAlert = true}
            else{ShowingScore = true}
        }
    func AskQues(){
        countries = countries.shuffled()
        CorrectAns = Int.random(in: 0...2)
    }
    func IncScore(){
        Score = Score + 1
    }
    func ResetGame(){
        Count = 0;
        ShowEndAlert = false
        Score = 0
        AskQues()
    }
    
    
    
}

#Preview {
    ContentView()
}
