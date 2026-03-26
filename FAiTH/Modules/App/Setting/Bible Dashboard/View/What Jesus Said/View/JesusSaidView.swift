//
//  JesusSaidView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/6/25.
//

import SwiftUI

struct JesusSaidView: View {
    
    @State private var query: String = ""
    @State private var tapOnSearch: Bool = false
    
    @State private var selectedSaying: Saying?
    
    private let gridColumns: [GridItem] = Array (
        repeating: GridItem(.flexible(), spacing: 16),
        count: 2
    )
    
    private let featureColumn: [GridItem] = Array (
        repeating: GridItem(.flexible(), spacing: 16),
        count: 2
    )
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                headerSection
                categorySection
                featuredSection
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("What Jesus Said")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                IBBackButton()
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                IBLabel(text: "95 Sayings",
                        font: .regular(.footNote),
                        color: .font )
            }
        }
        .background(Color.bg.ignoresSafeArea())
        .sheet(item: $selectedSaying) { saying in
            JesusSayingDtView(saying: saying)
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
    }
    
    // MARK: HEADER VIEW
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            // TOP SEARCH FILTER
            HStack(spacing: 12) {
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    
                    TextField("Search", text: $query)
                        .font(.regular(.caption))
                        .foregroundColor(.font)
                        .disableAutocorrection(true)
                }
                .padding(.horizontal, 12)
                .frame(height: 38)
                .background(Color.secondaryBg)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.border, lineWidth: 1)
                )
                .cornerRadius(10)
                
                Menu {
                    Button("All Categories") {}
                } label: {
                    HStack(spacing: 6) {
                        IBLabel (
                            text: "All Categories",
                            font: .regular(.description),
                            color: .font)
                        
                        Image(systemName: "chevron.down")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.font)
                    }
                    .padding(.horizontal, 12)
                    .frame(height: 38)
                    .background(Color.secondaryBg)
                    .overlay (
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.border, lineWidth: 1)
                    )
                    .cornerRadius(10)
                }
            }
            
            // Card
            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .top, spacing: 8) {
                    ZStack {
                        Circle()
                            .fill(Color.secondaryBg)
                            .frame(width: 34, height: 34)
                        Image(systemName: "quote.opening")
                            .font(.system(size: 16, weight: .regular))
                            .foregroundColor(.accentColor)
                    }
                    
                    VStack(alignment: .leading,spacing: 2) {
                        IBLabel (
                            text: "Ask About Jesus's Words",
                            font: .semibold(.subtitle)
                        )
                        
                        IBLabel (
                            text: "Anwser drived only from subscription",
                            font: .regular(.caption),
                            color: .font
                        )
                    }
                    Spacer()
                }
                
                HStack(spacing: 10) {
                    
                    TextField (
                        "What did Jesus say about...",
                        text: $query,
                        axis: .vertical
                    )
                    .font(.regular(.caption))
                    .foregroundColor(.font)
                    .padding(.horizontal, 12)
                    .frame(height: 44)
                    .background(Color.bg)
                    .overlay (
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.border, lineWidth: 1)
                    )
                    .onTapGesture {
                        tapOnSearch = true
                    }
                    .cornerRadius(10)
                    
                    Button {
                        print("Search")
                    } label: {
                        Image(systemName: "paperplane.fill")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 44, height: 44)
                            .background(tapOnSearch ? .black : Color(.lightGray))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
            }
            .padding(16)
            .background (
                RoundedRectangle(cornerRadius: 18).fill(Color.secondaryBg)
            )
            .overlay (
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.border, lineWidth: 1)
            )
            Spacer()
        }
    }
    
    // MARK: CATEGORY VIEW
    private var categorySection: some View {
        VStack(alignment: .leading, spacing: 8) {
            IBLabel(text: "Browse by Category", font: .semibold(.subtitle))
            
            LazyVGrid(columns: gridColumns, alignment: .leading, spacing: 16) {
                ForEach(jesusCategories) { category in
                    JesusCategoryCard(category: category)
                        .onTapGesture {
                            if let saying = firstSaying(for: category) {
                                selectedSaying = saying
                            }
                        }
                }
            }
        }
    }
    
    // MARK: FEATURED VIEW
    private var featuredSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            IBLabel (
                text: "Featured",
                font: .semibold(.subtitle)
            )
            
            LazyVGrid(columns: featureColumn, alignment: .leading, spacing: 16) {
                ForEach(featuredSayings) { features in
                    FeaturedSayingCard(saying: features)
                        .frame(height: 150)
                        .onTapGesture {
                            selectedSaying = features
                        }
                }
            }
        }
    }
    
    private func firstSaying(for category: JesusCategory) -> Saying? {
        featuredSayings.first { $0.category == category.title }
    }
}

struct JesusCategoryCard: View {
    let category: JesusCategory
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: category.icon)
                .font(.system(size: 20))
                .foregroundColor(.accentColor)
            
            Text(category.title)
                .font(.semibold(.caption))
                .foregroundColor(.font)
            
            Text("\(category.count) sayings")
                .font(.regular(.footNote))
                .foregroundColor(.secondary)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background (
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.secondaryBg)
        )
        .overlay (
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.border, lineWidth: 1)
        )
    }
}

struct FeaturedSayingCard: View {
    let saying: Saying
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.secondaryBg)
                .overlay (
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.border, lineWidth: 1)
                )
            
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 8) {
                    Image(systemName: "bookmark")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.accentColor)
                    
                    IBLabel(
                        text: saying.category.uppercased(),
                        font: .regular(.description),
                        color: .font)
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.secondary)
                }
                
                IBLabel(text: saying.title,
                        font: .semibold(.subtitle),
                        color: .font
                )
                
                IBLabel(text: saying.excerpt,
                        font: .regular(.caption),
                        color: .font
                )
                .lineLimit(2)
                
                IBLabel(text: saying.reference,
                        font: .regular(.note),
                        color: .font
                )
            }
            .padding()
        }
    }
}

#Preview {
    JesusSaidView()
}
