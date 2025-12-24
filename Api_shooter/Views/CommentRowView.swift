import SwiftUI

struct CommentRowView: View {
    let comment: Comment

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(comment.email)
                .font(.headline)
                .foregroundStyle(.white.opacity(0.95))
            Text(comment.body)
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.65))
                .lineLimit(3)
        }
        .padding(.vertical, 8)
    }
}


