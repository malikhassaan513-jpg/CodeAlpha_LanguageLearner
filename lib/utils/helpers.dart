String capitalize(String s) {
  if (s.isEmpty) return s;
  return s[0].toUpperCase() + s.substring(1);
}

String getDifficultyLabel(int level) {
  if (level <= 3) return 'Beginner';
  if (level <= 6) return 'Intermediate';
  return 'Advanced';
}

String getCategoryIcon(String cat) {
  switch (cat) {
    case 'vocabulary': return '📖';
    case 'phrases': return '💬';
    case 'grammar': return '📝';
    case 'numbers': return '🔢';
    case 'greetings': return '👋';
    case 'conversations': return '🗣️';
    default: return '📚';
  }
}

List<String> getAwards() {
  return ['🥉 Bronze', '🥈 Silver', '🥇 Gold', '💎 Diamond', '👑 Champion'];
}
