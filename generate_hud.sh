#!/usr/bin/env bash
REPOS=$(gh api "/users/santo-git-glitch/repos?per_page=100" --jq "length")
FOLLOWERS=$(gh api "/users/santo-git-glitch" --jq ".followers")
STARS=$(gh api "/users/santo-git-glitch/repos?per_page=100" --jq '[.[].stargazers_count] | add // 0')
TOP_LANGS=$(gh api "/users/santo-git-glitch/repos?per_page=100" --jq '[.[].language | select(. != null)] | group_by(.) | map({lang: .[0], count: length}) | sort_by(-.count) | .[0:4] | map("\(.lang) (\(.count))") | join(" • ")')
[ -z "$TOP_LANGS" ] && TOP_LANGS="Shell • Python • PHP • JavaScript"
TIME=$(date -u "+%Y-%m-%d %H:%M UTC")
P1="ghp""_"; P2="github_pat""_"
LEAKS=$(gh api "/search/code?q=user:santo-git-glitch+${P1}+OR+${P2}" --jq ".total_count" 2>/dev/null || echo 0)
STATUS="SHIELD ACTIVE • 0 LEAKS"; COLOR="#00f2fe"
if [ "$LEAKS" -gt 0 ]; then STATUS="ALERT: $LEAKS TOKEN EXPOSURE"; COLOR="#ff4d4d"; fi

printf '<svg width="680" height="165" viewBox="0 0 680 165" xmlns="http://www.w3.org/2000/svg"><rect width="680" height="165" rx="14" fill="#050810" stroke="%s" stroke-width="1.5"/><path d="M25 82 Q 55 25, 85 82 T 145 82" fill="none" stroke="%s" stroke-width="2.5"><animate attributeName="d" values="M25 82 Q 55 25, 85 82 T 145 82; M25 82 Q 55 140, 85 82 T 145 82; M25 82 Q 55 25, 85 82 T 145 82" dur="3s" repeatCount="indefinite"/></path><text x="170" y="45" fill="%s" font-family="monospace" font-size="16" font-weight="bold">QUANTUM SENTINEL // REV-4.0</text><text x="170" y="74" fill="#e6edf3" font-family="monospace" font-size="13">SECURITY STATUS: [%s]</text><text x="170" y="100" fill="#8b949e" font-family="monospace" font-size="12">ACTIVE NODES: %s REPOS • LAST SCAN: %s</text><rect x="170" y="118" width="470" height="4" rx="2" fill="#161b22"/><rect x="170" y="118" width="470" height="4" rx="2" fill="%s" opacity="0.8"><animate attributeName="opacity" values="0.2;1;0.2" dur="2.5s" repeatCount="indefinite"/></rect></svg>\n' "$COLOR" "$COLOR" "$COLOR" "$STATUS" "$REPOS" "$TIME" "$COLOR" > quantum.svg

printf '<svg width="680" height="175" viewBox="0 0 680 175" xmlns="http://www.w3.org/2000/svg"><rect width="680" height="175" rx="14" fill="#060911" stroke="#388bfd" stroke-width="1.5"/><text x="28" y="40" fill="#58a6ff" font-family="monospace" font-size="16" font-weight="bold">GITHUB TELEMETRY &amp; LANGUAGE MATRIX</text><text x="28" y="72" fill="#e6edf3" font-family="monospace" font-size="13">REPOSITORIES: %s  |  TOTAL STARS: %s  |  FOLLOWERS: %s</text><text x="28" y="102" fill="#00f2fe" font-family="monospace" font-size="13">TOP LANGUAGES: %s</text><text x="28" y="130" fill="#8b949e" font-family="monospace" font-size="12">ACHIEVEMENTS: PULL SHARK • PAIR EXTRAORDINAIRE • QUICKDRAW • YOLO</text><rect x="28" y="148" width="624" height="5" rx="2.5" fill="#161b22"/><rect x="28" y="148" width="624" height="5" rx="2.5" fill="#238636"/></svg>\n' "$REPOS" "$STARS" "$FOLLOWERS" "$TOP_LANGS" > stats.svg
