/// Jobs and portfolio pieces that can be opened at `/projects/<slug>`.
class ProjectLink {
  final String slug;
  final String title;

  const ProjectLink(this.slug, this.title);
}

class ProjectCatalog {
  static const List<ProjectLink> all = [
    ProjectLink('privatejet.com', 'PrivateJet.com'),
    ProjectLink('edgur', 'Edgur'),
    ProjectLink('upwork', 'Upwork'),
    ProjectLink('dev-better', 'Dev-Better'),
    ProjectLink('fresh_station', 'Fresh Station'),
    ProjectLink('bond_film', 'Bond Film'),
    ProjectLink('ai_fresh_station', 'AI Fresh Station'),
    ProjectLink('flatview', 'Flatview'),
    ProjectLink('mankey', 'Mankey'),
    ProjectLink('tailor', 'Tailor'),
    ProjectLink('battleships_ai', 'Battleships AI'),
    ProjectLink('insurance_parser', 'Insurance Parser'),
    ProjectLink('video_transcript', 'Video Transcript'),
    ProjectLink('ai_measurements', 'AI Measurements'),
    ProjectLink('the_gray_area', 'The Gray Area'),
  ];

  /// Same transform the markdown loader uses for `assets/markdown/<slug>.md`.
  static String slugForTitle(String title) =>
      title.toLowerCase().replaceAll(' ', '_');

  static ProjectLink? find(String rawSlug) {
    final slug = rawSlug.trim().toLowerCase().replaceAll(' ', '_');
    for (final project in all) {
      if (project.slug == slug) return project;
    }
    return null;
  }
}
