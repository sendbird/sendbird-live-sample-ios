//
//  LiveEventListCell.swift
//  VideoLive
//
//  Created by Minhyuk Kim on 2023/09/04.
//

import UIKit
import SendbirdLiveSDK
import SendbirdUIKit

class LiveEventListCell: UITableViewCell {

    @IBOutlet var coverImage: UIImageView!

    @IBOutlet var liveEventLabel: UILabel!

    @IBOutlet var statusLabel: PaddingLabel!

    @IBOutlet var hostListLabel: UILabel!

    @IBOutlet var liveActiveIndicator: UIView!
    @IBOutlet var participantCountLabel: UILabel!
    
    public func configure(liveEvent: LiveEvent) {
        if let coverURL = liveEvent.coverURL, !coverURL.isEmpty {
            self.coverImage.loadImage(urlString: coverURL) { success in
                DispatchQueue.main.async {
                    if !success {
                        self.coverImage.image = UIImage(named: "icon-user")?.resize(with: .init(width: 32, height: 32)).sbu_with(tintColor: SBUColorSet.background50)
                        self.coverImage.contentMode = .center
                    }
                }
            }
            self.coverImage.contentMode = .scaleAspectFill
            self.coverImage.backgroundColor = .black
        } else {
            self.coverImage.image = UIImage(named: "iconLive")?.resize(with: .init(width: 32, height: 32)).sbu_with(tintColor: .white)
            self.coverImage.backgroundColor = liveEvent.getRandomCoverColor()
            self.coverImage.contentMode = .center
        }

        // Title
        let title = liveEvent.title?.trimmed.collapsed ?? "Live Event"
        self.liveEventLabel.text = "\(title) (\(liveEvent.type == .video ? "Video" : "Audio"))"

        let isLive = [LiveEvent.State.ready, .ongoing].contains(liveEvent.state)
        var hostListString = liveEvent.hosts.map { $0.userId }.prefix(3).joined(separator: ", ")
        if liveEvent.hosts.count > 3 {
            hostListString.append(contentsOf: " + \(liveEvent.hosts.count - 3)")
        }
        
        self.hostListLabel.text = liveEvent.hosts.isEmpty ? "—" : "Host: \(hostListString)"

        self.liveActiveIndicator.backgroundColor = liveEvent.state == .ongoing ? .red : .gray
        self.participantCountLabel.text = isLive ? "\(liveEvent.participantCount)" : "0"
        
        switch liveEvent.state {
        case .created:
            statusLabel.backgroundColor = StatusColor.upcomingBackground
            statusLabel.textColor = StatusColor.upcomingText
            self.statusLabel.text = "UPCOMING"
        case .ready:
            statusLabel.backgroundColor = StatusColor.openBackground
            statusLabel.textColor = StatusColor.openText
            self.statusLabel.text = "OPEN"
        case .ongoing:
            statusLabel.backgroundColor = SBUColorSet.error300
            statusLabel.textColor = SBUColorSet.background50
            self.statusLabel.text = "LIVE"
        case .ended:
            statusLabel.backgroundColor = StatusColor.endedBackground
            statusLabel.textColor = StatusColor.endedText
            self.statusLabel.text = "ENDED"
        @unknown default: break
        }
    }
}

/// Colors of the status badge. The pale badges are swapped for darker ones in dark appearance.
private enum StatusColor {
    static let upcomingBackground = UIColor(light: SBUColorSet.primaryExtraLight, dark: SBUColorSet.primaryExtraDark)
    static let upcomingText = UIColor(light: SBUColorSet.primaryDark, dark: SBUColorSet.primaryExtraLight)

    private static let paleBlue = UIColor(red: 200/255, green: 217/255, blue: 250/255, alpha: 1.0)
    private static let navy = UIColor(red: 48/255, green: 48/255, blue: 143/255, alpha: 1.0)
    static let openBackground = UIColor(light: paleBlue, dark: navy)
    static let openText = UIColor(light: navy, dark: paleBlue)

    static let endedBackground = UIColor(light: SBUColorSet.background200, dark: SBUColorSet.background400)
    static let endedText = UIColor(light: SBUColorSet.onLightTextMidEmphasis, dark: SBUColorSet.onDarkTextMidEmphasis)
}
