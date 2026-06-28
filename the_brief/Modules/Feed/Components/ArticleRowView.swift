//
//  ArticleRowView.swift
//  the_brief
//
//  Created by tushar on 25/06/26.
//

import SwiftUI
import Kingfisher
import Kingfisher_Kingfisher

struct ArticleRowView: View {
    let article: Article
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sm, ) {
                // Section label — "TECHNOLOGY", "WORLD"
            Text(article.sectionName)
                .sectionLabelStyle()
                // Headline
            Text(article.webTitle)
                .font(.headlineSmall)
                .foregroundStyle(Color.adaptiveText)
                .lineLimit(3)
            
                // StandardFirst - only if exists
            if let trailText = article.fields.trailText{
                Text(trailText)
                    .font(.standfirst)
                    .foregroundStyle(Color.adaptiveTextSecondary)
                    .lineLimit(2)
            }
            
            
                //Thumbnail Image
            if let url = article.thumbnailURL{
                KFImage(url)
                    .placeholder{
                        Rectangle()
                            .fill(Color.adaptiveSurface)
                            .frame(height:200)
                    }
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(height:200)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.img, ))
            }
            
            
                //Metadata row
            HStack{
                Text(article.timeAgo)
                Spacer()
                Text(article.estimatedReadTime)
                    .font(.metadata)
                    .foregroundStyle(Color.adaptiveTextSecondary)
            }
            Divider()
                .background(Color.adaptiveDivider)
            
        }
        .padding(.horizontal, Spacing.screenMargin)
        .padding(.vertical, Spacing.md)
    }
}
