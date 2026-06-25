//
//  PriceChange.swift
//  Real-time Markets Watchlist
//
//  Created by ruben.poveda on 24/06/2026.
//

import Foundation

func percentChange(from old: Double, to new: Double) -> Double? {
    guard old != 0 else { return nil }
    return ((new - old) / old) * 100
}
