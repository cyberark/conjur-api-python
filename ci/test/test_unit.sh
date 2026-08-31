#!/bin/bash -ex

CURRENT_DIR=$(pwd)

rm -rf coverage.xml

if [[ "$1" == "-l" ]]; then
  shift
  pytest -v -m "not integration" $@
  exit 0
fi

$CURRENT_DIR/ci/test/build_test_container.sh

rm -rf $CURRENT_DIR/output/*

# Container has no USER, so output lands root-owned in the bind mount;
# a later stage's `unstash` into this workspace would fail overwriting it.
# EXIT trap so this still runs if pytest itself fails.
trap 'sudo chown -R "$(id -u):$(id -g)" ci/test/output coverage.xml 2>/dev/null || true' EXIT

docker run --rm \
  -t \
  -e TEST_ENV=true \
  -v "$(pwd):/opt/conjur-api-python" \
  conjur-api-python-test \
  bash -c "pytest -v -m 'not integration' $@"
