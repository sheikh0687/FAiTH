//
//  MusicLibraryModel.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/2/25.
//

import Foundation

struct MusicTrack: Identifiable {
    let id = UUID()
    let title: String
    let artist: String
    let subtitle: String
}
