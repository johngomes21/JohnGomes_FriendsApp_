//
//  Validators.swift
//  John_FriendsApp
//
//  Created by John Gomes on 2025-11-26.
//

import Foundation

struct Validators {
    static func isValidPhone(_ phone: String) -> Bool {
        let trimmed = phone.trimmingCharacters(in: .whitespacesAndNewlines)
        return (10...12).contains(trimmed.count)
    }

    static func isNotEmpty(_ s: String?) -> Bool {
        guard let s = s else { return false }
        return !s.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
