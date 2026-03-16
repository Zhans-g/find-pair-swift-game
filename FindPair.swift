//
//  FindPair.swift
//  XO game
//
//  Created by Zhanserik Aldibay on 03.10.2025.
//
import Foundation

struct Cell {
    var emoji: String
    var isOpen: Bool
}

class FindPair {
    var cells: [Cell] = []
    var firstChoiceIndex: Int? = nil
    
    init() {
        restart()
    }
    
    func restart() {
        let allEmojis = ["🐶","🐱","🐵","🐸","🐯","🐷","🐼","🐹","🐰","🐨"]
        let chosen = allEmojis.shuffled().prefix(4) // выбираем 4 случайных
        var pairs = Array(chosen + chosen)          // делаем пары
        pairs.append("❓")                          // 9-й лишний
        pairs.shuffle()
        
        cells = pairs.map { Cell(emoji: $0, isOpen: false) }
        firstChoiceIndex = nil
    }
    
    func choose(at index: Int) {
        if cells[index].isOpen { return }
        
        if let first = firstChoiceIndex {
            if cells[first].emoji == cells[index].emoji {
                // Совпали
                cells[first].isOpen = true
                cells[index].isOpen = true
                firstChoiceIndex = nil
            } else {
                // Не совпали → сбрасываем
                cells[first].isOpen = false
                firstChoiceIndex = index
                cells[index].isOpen = true
            }
        } else {
            firstChoiceIndex = index
            cells[index].isOpen = true
        }
    }
    
    func checkWin() -> Bool {
        return cells.filter { $0.emoji != "❓" }.allSatisfy { $0.isOpen }
    }
}

