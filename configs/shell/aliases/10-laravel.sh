#!/bin/zsh
# Laravel Development Aliases

# Laravel Mode Toggle System
LARAVEL_MODE_FILE="$HOME/.laravel_mode"

# Initialize mode if file doesn't exist (default to sail)
if [[ ! -f "$LARAVEL_MODE_FILE" ]]; then
    echo "sail" > "$LARAVEL_MODE_FILE"
fi

# Read current mode
LARAVEL_MODE=$(<"$LARAVEL_MODE_FILE")

# Function to get the current Laravel command prefix
get_laravel_cmd() {
    if [[ "$LARAVEL_MODE" == "php" ]]; then
        echo "php artisan"
    else
        echo "sh \$([ -f sail ] && echo sail || echo vendor/bin/sail) artisan"
    fi
}

# Function to toggle Laravel mode
toggle_sail() {
    local current_mode=$(<"$LARAVEL_MODE_FILE")
    if [[ "$current_mode" == "sail" ]]; then
        echo "php" > "$LARAVEL_MODE_FILE"
        echo "🔄 Laravel mode switched to: php artisan"
        LARAVEL_MODE="php"
    else
        echo "sail" > "$LARAVEL_MODE_FILE"
        echo "🔄 Laravel mode switched to: sail artisan"
        LARAVEL_MODE="sail"
    fi
    # Update the variable and re-define aliases
    _reload_laravel_aliases
}

# Function to show current Laravel mode
laravel_mode_status() {
    local current_mode=$(<"$LARAVEL_MODE_FILE")
    echo "📋 Current Laravel mode: $current_mode artisan"
}

# Function to reload all Laravel aliases
_reload_laravel_aliases() {
    local cmd duster
    cmd="$(get_laravel_cmd)"
    if [[ "$LARAVEL_MODE" == "php" ]]; then
        duster="vendor/bin/duster fix"
    else
        duster="${cmd% artisan} bin duster fix"
    fi

    # Aliases using dynamic command
alias sail='sh $([ -f sail ] && echo sail || echo vendor/bin/sail)'
alias artisan="${cmd}"
alias tinker="${cmd} tinker"
alias duster="${duster}"

# Development
alias pas="${cmd} serve"
alias pats="${cmd} test"
alias pascw="${cmd} schedule:work"

# Database
alias pam="${cmd} migrate"
alias pamf="${cmd} migrate:fresh"
alias pamfs="${cmd} migrate:fresh --seed"
alias pamr="${cmd} migrate:rollback"
alias pads="${cmd} db:seed"
alias padw="${cmd} db:wipe"
alias pamte="${cmd} migrate --env=testing"
alias pamtef="${cmd} migrate:fresh --env=testing"

# Makers
alias pamm="${cmd} make:model"
alias pammi="${cmd} make:migration"
alias pamc="${cmd} make:controller"
alias pams="${cmd} make:seeder"
alias pamt="${cmd} make:test"
alias pamfa="${cmd} make:factory"
alias pamp="${cmd} make:policy"
alias pame="${cmd} make:event"
alias pamj="${cmd} make:job"
alias paml="${cmd} make:listener"
alias pamn="${cmd} make:notification"
alias pampp="${cmd} make:provider"
alias pamcl="${cmd} make:class"
alias pamen="${cmd} make:enum"
alias pami="${cmd} make:interface"
alias pamtr="${cmd} make:trait"

# Clears
alias pacac="${cmd} cache:clear"
alias pacoc="${cmd} config:clear"
alias pavic="${cmd} view:clear"
alias paroc="${cmd} route:clear"
alias paopc="${cmd} optimize:clear"

# Queues
alias paqf="${cmd} queue:failed"
alias paqft="${cmd} queue:failed-table"
alias paql="${cmd} queue:listen"
alias paqr="${cmd} queue:retry"
alias paqt="${cmd} queue:table"
alias paqw="${cmd} queue:work"
}

# Load aliases initially
_reload_laravel_aliases 