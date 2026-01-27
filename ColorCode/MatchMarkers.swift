//
//  MatchMarkers.swift
//  ColorCode
//
//  Created by Maria Rachel on 12/29/25.
//

import SwiftUI

enum Match {
    case nomatch    // No match
    case exact      // Exact match
    case inexact    // Inexact match
}

struct MatchMarkers: View {
    // MARK: Data In
    var matches: [Match]
    
    // MARK: - Body
    
    var body: some View {
        if !matches.isEmpty {
            HStack {
                VStack {
                    matchMarker(peg: 0)
                    matchMarker(peg: 1)
                }
                VStack {
                    matchMarker(peg: 2)
                    matchMarker(peg: 3)
                }
            }
        }
    }
    
    func matchMarker(peg: Int) -> some View {
        let exactCount = matches.count { $0 == .exact }
        let foundCount = matches.count { $0 != .nomatch }
        return Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear)
            .strokeBorder(foundCount > peg ? Color.primary : Color.clear, lineWidth: 2)
            .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    MatchMarkers(matches: [.exact, .exact, .nomatch, .inexact])
}
