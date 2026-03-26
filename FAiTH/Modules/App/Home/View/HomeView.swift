//
//  HomeView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/26/25.
//

import SwiftUI

struct HomeView: View {
    
    @State private var selectedTab: FaithTab = .simplyPut
    @State private var strVerse: String = ""
    @State private var strVerseDescription: String = ""
    @State private var strTitle: String = ""
    @State private var strSubtitle: String = ""
    
    @State private var tiles: [FaithTile] = [
        FaithTile(title: "Explain a Biblical concept",
                  description: "What does the Bible teach about salvation by grace through faith?"),
        FaithTile(title: "Seek spiritual guidance",
                  description: "How can I grow in my relationship with God through prayer and Scripture?"),
        FaithTile(title: "Explore theology",
                  description: "Explain the doctrine of the Trinity from a conservative Christian perspective"),
        FaithTile(title: "Get wisdom",
                  description: "What does Scripture say about finding purpose and meaning in life?")
    ]
    
    @State private var businessCard: [FaithTile] = [
        FaithTile(title: "Ethical Dilemmas",
                  description: "Navigate business ethics with Biblical integrity"),
        FaithTile(title: "Biblical Stewardship",
                  description: "Understand God's perspective on wealth and giving"),
        FaithTile(title: "Taxes & Compliance",
                  description: "\"Render unto Caesar\" - Biblical tax guidance"),
        FaithTile(title: "Strategic Planning",
                  description: "Build a game plan for God-honoring growth")
    ]
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
             VStack(spacing: 0) {
                
                // MARK: Header
                AppHeaderView()
                
                // MARK: Tabs
                TopTabMenu(selectedTab: $selectedTab)
                    .padding(.top, 20)
                    .padding(.leading, -10)
                
                // MARK: Scroll Content
                ScrollView(showsIndicators: false) {
                    LazyVStack(spacing: 16) {
                        switch selectedTab {
                        case .simplyPut:
                            ForEach(tiles) { tile in
                                FaithHomeTile (
                                    title: tile.title,
                                    description: tile.description
                                )
                            }
                            
                            verseCard
                        case .theologian:
                            ForEach(tiles) { tile in
                                FaithHomeTile (
                                    title: tile.title,
                                    description: tile.description
                                )
                            }
                            verseCard
                        case .angelCounselor:
                            angelCounserCard
                        case .business:
                            businessCounsellingCard
                        }
                    }
                    .padding(.top, 16)
                    .padding(.bottom, 20)  // small spacing before bottom search bar
                }
                .padding(.top, 20)
                
                // MARK: Bottom Search
                switch selectedTab {
                case .simplyPut, .theologian, .business:
                    BottomSearchView()
                    
                default:
                    EmptyView()
                }
            }
            .padding(.horizontal, 16)
            .ignoresSafeArea(.keyboard) // avoids layout jumping when keyboard opens
            .onChange(of: selectedTab) { newTab in
                updateVerse(for: newTab)
            }
            .onAppear {
                updateVerse(for: selectedTab)
            }
        }
    }
}

private extension HomeView {
    
    func updateVerse(for tab: FaithTab) {
        switch tab {
        case .simplyPut:
            strVerse = "Psalm 27:1"
            strVerseDescription = "The LORD is my light and my salvation; whom shall I fear?"
        case .theologian:
            strVerse = "2 Timothy 2:15"
            strVerseDescription = "Do your best to present yourself to God as one approved, a worker who has no need to be ashamed, rightly handling the word of truth."
        case .angelCounselor:
            strVerse = "Psalm 91:11"
            strVerseDescription = "For he will command his angels concerning you to guard you in all your ways."
        case .business:
            strVerse = "Proverbs 16:3"
            strVerseDescription = "Commit your work to the LORD, and your plans will be established."
        }
    }
    
    var verseCard: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 4) {
                IBLabel(text: strVerse,
                        font: .semibold(.subtitle)
                )
                IBLabel(text: strVerseDescription,
                        font: .medium(.description),
                        color: .font)
            }
            
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "square.and.arrow.up")
                    .foregroundColor(.gray)
                    .imageScale(.medium)
            }
        }
        .padding()
        .background (
            RoundedRectangle(cornerRadius: 10).fill(Color.secondaryBg)
        )
        .overlay (
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.border, lineWidth: 1)
        )
    }
    
    var angelCounserCard: some View {
        VStack {
            VStack(alignment: .center, spacing: 6) {
                IBLabel(text: "Welcome to Angel Counselor", font: .semibold(.largeHeadLine))
                IBLabel(text: "Your private space for biblical counseling and spiritual guidance", font: .medium(.subtitle), color: .font)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .multilineTextAlignment(.center)
            
            HStack(alignment: .top) {
                VStack(alignment: .center, spacing: 4) {
                    HStack {
                        Image("note")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 18, height: 18)
                        IBLabel(text: "Important Note",
                                font: .semibold(.subtitle),
                                color: .colorButton)
                    }

                    IBLabel(text: "Angel provides biblical counsel but is not a substitute for professional mental health care. If you're in crisis, call 988 or text HOME to 741741.",
                            font: .medium(.description),
                            color: .font)
                }
            }
            .padding()
            .background (
                RoundedRectangle(cornerRadius: 10).fill(Color.secondaryBg)
            )
            .overlay (
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.border, lineWidth: 1)
            )
            .padding(.top, 20)
            
            IBButtonWithImageAndBackground(imageName: "plus", buttonText: "Start New Journal Session") {
                print("Navigate to another screen")
            }
            
            // Topics grid (UI from screenshot)
            let columns = [
                GridItem(.flexible(), spacing: 12),
                GridItem(.flexible(), spacing: 12)
            ]

            let topics: [(String, String)] = [
                ("Family & Relationships", "Marriage, parenting,\nconflict resolution"),
                ("Mental Health", "Anxiety, depression,\nemotional struggles"),
                ("Spiritual Growth", "Prayer, Bible study,\nfaith questions"),
                ("Life Challenges", "Sin, temptation,\ndifficult decisions")
            ]

            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(0..<topics.count, id: \.self) { index in
                    FaithHomeTile (
                        title: topics[index].0,
                        description: topics[index].1
                    )
                }
            }
            .padding(.top, 20)
        }
    }
    
    var angelTopicCard: some View {
        VStack(alignment: .leading, spacing: 6) {
            IBLabel(text: strTitle,
                    font: .semibold(.subtitle),
                    color: .colorButton)

            IBLabel(text: strSubtitle,
                    font: .medium(.description),
                    color: .font)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background (
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.bg)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.border, lineWidth: 1)
        )
    }
    
    var businessCounsellingCard: some View {
        VStack {
            VStack(alignment: .center, spacing: 6) {
                IBLabel(text: "Welcome to Christian Business Consulting", font: .semibold(.largeHeadLine))
                IBLabel(text: "I'm Boaz - here to provide business guidance rooted in Biblical wisdom for strategic decisions, ethics, finances, and more.", font: .medium(.subtitle), color: .font)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .multilineTextAlignment(.center)
            
            ForEach(businessCard) { tile in
                FaithHomeTile (
                    title: tile.title,
                    description: tile.description
                )
            }
        }
    }
}

struct FaithHomeTile: View {
    
    let title: String
    let description: String

    var body: some View {
        NavigationLink {
            ConceptDetailView()          // destination view
        } label: {
            VStack(alignment: .leading, spacing: 8) {
                IBLabel(text: title,
                        font: .semibold(.subtitle))

                IBLabel(text: description,
                        font: .medium(.description),
                        color: .font)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background (
                RoundedRectangle(cornerRadius: 10).fill(Color.secondaryBg)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.border, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)   // keep custom appearance
    }
}

#Preview {
    HomeView()
}
