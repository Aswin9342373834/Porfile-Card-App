/// Immutable model holding developer profile information shown on the card.
class ProfileData {
  const ProfileData({
    required this.avatarAssetPath,
    required this.name,
    required this.role,
    required this.bio,
    required this.skills,
    required this.email,
    required this.emailSubject,
    required this.linkedInUrl,
  });

  final String avatarAssetPath;
  final String name;
  final String role;
  final String bio;
  final List<String> skills;
  final String email;
  final String emailSubject;
  final String linkedInUrl;

  /// Default profile data. Replace [avatarAssetPath], [email], and
  /// [linkedInUrl] with your personal details as needed.
  static const ProfileData current = ProfileData(
    avatarAssetPath: 'assets/avatars/avatar_1.png',
    name: 'M. Aswin Muthaiya',
    role: 'B.Tech Information Technology Student',
    bio: 'Passionate about Full Stack Development, Mobile Application Development and Artificial Intelligence.',
    skills: <String>[
      'Python',
      'Java',
      'JavaScript',
      'Flutter',
      'React',
      'Node.js',
      'SQL',
      'MongoDB',
    ],
    // Placeholder contact values — replace with your actual email & LinkedIn URL.
    email: 'aswinmuthaiya43@gmail.com',
    emailSubject: 'Hello M. Aswin Muthaiya',
    linkedInUrl: 'https://www.linkedin.com/in/m-aswin-muthaiya-50491b350?utm_source=share_via&utm_content=profile&utm_medium=member_android',
  );
}
