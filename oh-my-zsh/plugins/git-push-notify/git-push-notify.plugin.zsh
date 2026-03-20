# git-push-notify: Push with timing, iTerm notification, and auto-open PR page
# Works with GitHub, Bitbucket, and GitLab

# gp — smart git push with notification and PR link
unalias gp 2>/dev/null
gp() {
  local branch=$(git branch --show-current)
  local start=$SECONDS

  echo "🚀 Pushing ${branch} to origin..."
  echo "⏳ Pre-push hooks running (lint, typecheck, tests, build)..."
  echo ""

  if [ $# -eq 0 ]; then
    git push origin "$branch"
  else
    git push "$@"
  fi

  local exit_code=$?
  local duration=$(( SECONDS - start ))

  if [ $exit_code -eq 0 ]; then
    local repo_url=$(git remote get-url origin | sed 's/\.git$//' | sed 's|git@\(.*\):\(.*\)|https://\1/\2|')
    local pr_create_url="${repo_url}/pull-requests/new?source=${branch}"
    local last_commit=$(git log -1 --pretty=format:'%s')

    echo ""
    echo "✅ Push complete — ${branch} in ${duration}s"
    echo "🔗 Opening PR creation page..."
    echo ""

    # Open PR creation page in default browser
    open "$pr_create_url"

    # iTerm2 notification with branch and commit context
    printf '\e]9;✅ %s pushed (%ds)\n%s\a' "$branch" "$duration" "$last_commit"
  else
    printf '\e]9;❌ Push failed — %s\a' "$branch"
    echo ""
    echo "❌ Push failed — ${branch} (exit $exit_code, ${duration}s)"
  fi

  return $exit_code
}
