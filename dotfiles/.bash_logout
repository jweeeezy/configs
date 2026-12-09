WORKING_DIRS="$HOME/work $HOME/private $HOME/configs"

if [[ -z "${SKIP_CHECK_GIT_STATUSES:-}" ]]; then
    echo "Git Repositories Status Report:"
    eval check_git_statuses -ct "$WORKING_DIRS" | column -t
    echo ""
    read -n 1 -s -r -p "Press any key to exit..."
    echo
fi

if [ "$SHLVL" = 1 ]; then
    [ -x /usr/bin/clear_console ] && /usr/bin/clear_console -q
    exit 0
fi
