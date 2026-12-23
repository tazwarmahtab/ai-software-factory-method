#!/bin/bash
# Usage: ./loop.sh [plan] [max_iterations]
# Examples:
#   ./loop.sh              # Build mode, 3 iterations (throttle default)
#   ./loop.sh 20           # Build mode, max 20 iterations
#   ./loop.sh plan         # Plan mode, 3 iterations
#   ./loop.sh plan 5       # Plan mode, max 5 iterations
#
# Throttle (factory.md §3): an unattended loop runs a few tries and stops for a
# human. Raising the cap is a deliberate act; an unbounded loop is refused.

DEFAULT_MAX_ITERATIONS=3

# Parse arguments
if [ "$1" = "plan" ]; then
    # Plan mode
    MODE="plan"
    PROMPT_FILE="PROMPT_plan.md"
    MAX_ITERATIONS=${2:-$DEFAULT_MAX_ITERATIONS}
elif [[ "$1" =~ ^[0-9]+$ ]]; then
    # Build mode with max iterations
    MODE="build"
    PROMPT_FILE="PROMPT_build.md"
    MAX_ITERATIONS=$1
else
    # Build mode, throttle default
    MODE="build"
    PROMPT_FILE="PROMPT_build.md"
    MAX_ITERATIONS=$DEFAULT_MAX_ITERATIONS
fi

if ! [[ "$MAX_ITERATIONS" =~ ^[0-9]+$ ]]; then
    echo "Error: max_iterations must be a number, got '$MAX_ITERATIONS'"
    exit 1
fi

if [ "$MAX_ITERATIONS" -eq 0 ]; then
    echo "Error: an unbounded loop is refused. Cap every loop and hand off to a human."
    echo "Pass a positive iteration count if you mean it."
    exit 1
fi

ITERATION=0
CURRENT_BRANCH=$(git branch --show-current)

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Mode:   $MODE"
echo "Prompt: $PROMPT_FILE"
echo "Branch: ${CURRENT_BRANCH:-detached}"
echo "Max:    $MAX_ITERATIONS iterations"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# LOOP_DRY_RUN=1 prints the parsed configuration and exits, for the declared
# check in scripts/check-kit.sh to assert the throttle without running an agent.
if [ "${LOOP_DRY_RUN:-0}" = "1" ]; then
    exit 0
fi

# The loop pushes its branch after every iteration, so a detached HEAD has
# nowhere to push: refuse before running an agent, not after.
if [ -z "$CURRENT_BRANCH" ]; then
    echo "Error: detached HEAD — the loop pushes to a branch after each iteration."
    echo "Check out a branch first."
    exit 1
fi

# Verify prompt file exists
if [ ! -f "$PROMPT_FILE" ]; then
    echo "Error: $PROMPT_FILE not found"
    exit 1
fi

while true; do
    if [ $ITERATION -ge $MAX_ITERATIONS ]; then
        echo "Reached max iterations: $MAX_ITERATIONS — stop and hand off to a human."
        break
    fi

    # Run Ralph iteration with selected prompt
    # -p: Headless mode (non-interactive, reads from stdin)
    # --dangerously-skip-permissions: Auto-approve all tool calls (YOLO mode)
    # --output-format=stream-json: Structured output for logging/monitoring
    # --model opus: Primary agent uses Opus for complex reasoning (task selection, prioritization)
    #               Can use 'sonnet' in build mode for speed if plan is clear and tasks well-defined
    # --verbose: Detailed execution logging
    cat "$PROMPT_FILE" | claude -p \
        --dangerously-skip-permissions \
        --output-format=stream-json \
        --model opus \
        --verbose

    # Push changes after each iteration
    git push origin "$CURRENT_BRANCH" || {
        echo "Failed to push. Creating remote branch..."
        git push -u origin "$CURRENT_BRANCH"
    }

    ITERATION=$((ITERATION + 1))
    echo -e "\n\n======================== LOOP $ITERATION ========================\n"
done
