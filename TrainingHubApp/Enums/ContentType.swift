//
//  ContentType.swift
//  TrainingHubApp
//
//  Created by test on 20/07/2026.
//

enum ContentType: CaseIterable, FilterRepresentable {
    case pdf
    case video
    case link

    var label: String {
        switch self {
        case .pdf: return "PDF"
        case .video: return "Video"
        case .link: return "Link"
        }
    }

    var key: String {
        switch self {
        case .pdf: return "PDF"
        case .video: return "vid"
        case .link: return "lnk"
        }
    }
}
