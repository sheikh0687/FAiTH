//
//  MusicLibraryView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/2/25.
//

import SwiftUI

struct MusicLibraryView: View {
    
    private let tracks: [MusicTrack] = [
        .init(title: "Christmas Love",
              artist: "In Wintertime",
              subtitle: "Warm holiday romance"),
        .init(title: "All I Want for Christmas Is an Angel",
              artist: "par",
              subtitle: "Retro synth holiday fun"),
        .init(title: "Deck the Halls",
              artist: "Jordin Sparks",
              subtitle: "Classic carol reimagined"),
        .init(title: "Bumpy Sleigh Ride",
              artist: "OTE",
              subtitle: "Fun winter adventure"),
        .init(title: "Christmas Day",
              artist: "Snow Dept.",
              subtitle: "Joyful holiday celebration"),
        .init(title: "Christmas Miracle",
              artist: "Malena Stark",
              subtitle: "Magical winter wonder"),
        .init(title: "Everyone Wants Home For Christmas",
              artist: "The Snowy Hill Singers",
              subtitle: "Heartwarming homecoming"),
        .init(title: "It's Christmas Day",
              artist: "Made Of Snow",
              subtitle: "Festive Christmas celebration"),
        .init(title: "It Was On A Christmas Night",
              artist: "The Snowy Hill Singers",
              subtitle: "Classic nativity carol"),
        .init(title: "Silver and Gold",
              artist: "April Moon",
              subtitle: "Precious holiday melody")
    ]
    
    @State private var currentTrack: MusicTrack? = nil
    @State private var isPlaying = false
    @State private var progress: Double = 0.0
    @State private var volume: Double = 0.7
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // MARK: HEADER VIEW
            header
            // MARK: CATEGORY VIEW
            HStack(spacing: 8) {
                IBLabel (
                    text: "🎄 Holiday",
                    font: .semibold(.note),
                    color: .white
                )
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background (
                    Capsule().fill(Color.red.opacity(0.9))
                )
                
                IBLabel (
                    text: "\(tracks.count) tracks",
                    font: .regular(.caption),
                    color: .font
                )
            }
            .padding(.horizontal, 16)

            // MARK: TRACK VIEW
            ScrollView(showsIndicators: false) {
                LazyVStack(spacing: 12) {
                    ForEach(tracks) { track in
                        MusicTrackRow(track: track) {
                            currentTrack = track
                            isPlaying = true
                            progress = 0
                        }
                        .padding(.horizontal, 16)
                    }
                }
                .padding(.vertical, 8)
            }
            
            if let track = currentTrack {
                NowPlayingBar (
                    track: track,
                    progress: $progress,
                    volume: $volume,
                    isPlaying: $isPlaying
                )
            }
        }
        .background(Color.bg)
        .toolbar(.hidden, for: .tabBar)
        .navigationBarBackButtonHidden(true)
    }
    
    private var header: some View {
        HStack(spacing: 12) {
            IBBackButton()
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill (
                        LinearGradient (
                            colors: [.purple, .pink],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                Image(systemName: "music.note")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.white)
            }
            .frame(width: 40, height: 40)

            VStack(alignment: .leading, spacing: 2) {
                IBLabel(text: "Music Library", font: .semibold(.title))
                IBLabel(text: "Faith-inspired music for Bible Blast",
                        font: .regular(.description),
                        color: .font)
            }

            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }

}

struct MusicTrackRow: View {
    
    let track: MusicTrack
    let onTap: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(
                        LinearGradient(
                            colors: [.purple, .pink],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                Image(systemName: "snowflake")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
            }
            .frame(width: 44, height: 44)
            
            VStack(alignment: .leading, spacing: 2) {
                IBLabel(text: track.title,
                        font: .semibold(.subtitle),
                        color: .white)
                IBLabel(text: track.artist,
                        font: .medium(.note),
                        color: .white.opacity(0.9))
                IBLabel(text: track.subtitle,
                        font: .regular(.caption),
                        color: .white.opacity(0.9))
            }
            
            Spacer()
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(
                    LinearGradient(
                        colors: [.purple, .blue],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .onTapGesture {
            onTap()
        }
    }
}

struct NowPlayingBar: View {
    let track: MusicTrack
    @Binding var progress: Double
    @Binding var volume: Double
    @Binding var isPlaying: Bool

    var body: some View {
        VStack(spacing: 8) {
            // progress slider row
            HStack {
                IBLabel(text: "0:00",
                        font: .regular(.caption),
                        color: .white.opacity(0.9))

                Slider(value: $progress, in: 0...1)

                IBLabel(text: "0:00",
                        font: .regular(.caption),
                        color: .white.opacity(0.9))
            }
            .padding(.horizontal, 16)

            HStack(spacing: 12) {
                // artwork + title
                HStack(spacing: 10) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(
                                LinearGradient(
                                    colors: [.purple, .pink],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                        Image(systemName: "snowflake")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                    }
                    .frame(width: 32, height: 32)

                    VStack(alignment: .leading, spacing: 2) {
                        IBLabel(text: track.title,
                                font: .semibold(.note),
                                color: .white)
                            .lineLimit(1)

                        IBLabel(text: track.artist,
                                font: .regular(.caption),
                                color: .white.opacity(0.9))
                            .lineLimit(1)
                    }
                }

                Spacer()

                // volume + play
                HStack(spacing: 8) {
                    Image(systemName: "speaker.wave.2.fill")
                        .foregroundColor(.white)

                    Slider(value: $volume, in: 0...1)
                        .frame(width: 90)

                    Button {
                        isPlaying.toggle()
                    } label: {
                        Circle()
                            .fill(Color.white.opacity(0.25))
                            .frame(width: 32, height: 32)
                            .overlay(
                                Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                                    .foregroundColor(.white)
                            )
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 6)
        }
        .background(
            LinearGradient(
                colors: [.purple, .pink, .orange],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
    }
}

#Preview {
    MusicLibraryView()
}
