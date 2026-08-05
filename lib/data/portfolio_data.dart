import '../models/project.dart';

class Profile {
  const Profile._();

  static const name = 'Luo Yuan Fu';
  static const alias = 'Log';
  static const location = 'Taiwan';
  static const email = 'yuanfuluo@outlook.com';
  static const avatarAsset = 'assets/avatar.png';

  static const github = 'https://github.com/yuanfuluo';
  static const linkedIn = 'https://www.linkedin.com/in/yuanfuluo/';
  static const cake =
      'https://www.cake.me/s--MdbrdgQCindmG2ayASx8EQ--/yuanfuluo';
}

/// Summaries are condensed to a single sentence from each product's own
/// App Store listing or landing page.
const projects = <Project>[
  Project(
    name: 'Wink Dating',
    stack: ['Flutter'],
    iconAsset: 'assets/icons/wink-dating.jpg',
    screenshotAsset: 'assets/shots/wink-dating.jpg',
    summary:
        'An AI-powered dating app where Wink AI learns your interests and '
        'energy, then introduces you to people who want the same things you do.',
    links: [
      ProjectLink(
        LinkKind.appStore,
        'https://apps.apple.com/us/app/wink-dating-meet-chat-date/id1482681335',
      ),
      ProjectLink(
        LinkKind.playStore,
        'https://play.google.com/store/apps/details?id=co.ninecount.wink',
      ),
    ],
  ),
  Project(
    name: 'Wink Social',
    stack: ['Flutter'],
    iconAsset: 'assets/icons/wink-social.jpg',
    screenshotAsset: 'assets/shots/wink-social.jpg',
    summary:
        'A friend-making app built for intention over attention — its AI learns '
        'your vibe and makes a warm introduction only when interest is mutual.',
    links: [
      ProjectLink(
        LinkKind.appStore,
        'https://apps.apple.com/us/app/wink-social-make-new-friends/id6465895427',
      ),
      ProjectLink(
        LinkKind.playStore,
        'https://play.google.com/store/apps/details?id=co.ninecount.soda',
      ),
    ],
  ),
  Project(
    name: 'KKTIX',
    stack: ['Flutter'],
    iconAsset: 'assets/icons/kktix.jpg',
    screenshotAsset: 'assets/shots/kktix.jpg',
    summary:
        'An event registration and ticketing app that helps you discover events '
        'around you, buy tickets in a tap, and manage your e-tickets in one place.',
    links: [
      ProjectLink(
        LinkKind.appStore,
        'https://apps.apple.com/us/app/kktix/id780240742',
      ),
      ProjectLink(
        LinkKind.playStore,
        'https://play.google.com/store/apps/details?id=com.kkbox.kktix',
      ),
    ],
  ),
  Project(
    name: 'KKBOX Desktop / Web Player',
    stack: ['Vue', 'Electron'],
    iconAsset: 'assets/icons/kkbox.jpg',
    accent: 0xFF0AA0A0,
    summary:
        'KKBOX on the desktop and straight in the browser, turning any computer '
        'into a library of over a hundred million songs and curated playlists.',
    links: [
      ProjectLink(
        LinkKind.web,
        'https://www.kkbox.com/tw/tc/download',
        label: 'Desktop App',
      ),
      ProjectLink(
        LinkKind.web,
        'https://play.kkbox.com/',
        label: 'Web Player',
      ),
    ],
  ),
];
