#!/usr/bin/env bash
set -euo pipefail

CI=false
UPDATE_GOLDENS=false
COVERAGE=false
THRESHOLD=100

for arg in "$@"; do
  case "$arg" in
    --ci) CI=true ;;
    --update-goldens) UPDATE_GOLDENS=true ;;
    --coverage) COVERAGE=true ;;
    *) echo "Unknown argument: $arg" && exit 1 ;;
  esac
done

FLUTTER_CMD="flutter test --no-pub --test-randomize-ordering-seed random"
if [ "$UPDATE_GOLDENS" = true ]; then
  FLUTTER_CMD="$FLUTTER_CMD --update-goldens"
fi
if [ "$COVERAGE" = true ]; then
  FLUTTER_CMD="$FLUTTER_CMD --coverage"
fi

set +e  # temporarily disable "exit on error"

echo ""
echo "🚀 Running: $FLUTTER_CMD"
echo ""

$FLUTTER_CMD
EXIT_CODE=$?

set -e  # re-enable

if [ "$COVERAGE" = true ]; then
  echo "📊 Generating coverage report..."
  echo ""
  lcov --ignore-errors unused,unused,empty,empty \
    --remove coverage/lcov.info '*.g.dart' '*.gen.dart' '*.gicons.dart' '*.glocalizations.dart' \
    -o coverage/lcov.info

  if [ "$CI" = false ]; then
    genhtml coverage/lcov.info -q -o coverage
  fi

  echo ""
  echo "📉 Checking coverage threshold..."
  echo ""
  COVERAGE_VALUE=$(lcov --summary coverage/lcov.info 2>/dev/null \
    | grep "lines" \
    | sed "s/.*: \([0-9.]*\)%.*/\1/")

  echo "Coverage: ${COVERAGE_VALUE:-0}% (minimum required: $THRESHOLD%)"
  COVERAGE_INT=${COVERAGE_VALUE%.*}
  if [ "$COVERAGE_INT" -lt "$THRESHOLD" ]; then
    echo "❌ Coverage below threshold!"
    EXIT_CODE=1
  else
    echo "✅ Coverage OK"
  fi
fi

exit $EXIT_CODE
