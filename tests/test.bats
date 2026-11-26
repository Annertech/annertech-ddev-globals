setup() {
  set -eu -o pipefail
  export DIR="$( cd "$( dirname "$BATS_TEST_FILENAME" )" >/dev/null 2>&1 && pwd )/.."
  export TESTDIR=~/tmp/test-annertech-globals
  mkdir -p $TESTDIR
  export PROJNAME=test-annertech-globals
  export DDEV_NON_INTERACTIVE=true
  ddev delete -Oy ${PROJNAME} >/dev/null 2>&1 || true
  cd "${TESTDIR}"
  ddev config --project-name=${PROJNAME}
  ddev start -y >/dev/null
}

health_checks() {
  # Installed globally, nothing in the project.
  grep -q '#ddev-generated' ~/.ddev/commands/host/sa-response
  [ ! -e "${TESTDIR}/.ddev/commands/host/sa-response" ]
  # Runs outside any project too.
  (cd / && ddev sa-response --help) | grep -q 'Usage: sa-response'
  # Arg validation runs before any network or Docker access.
  run bash -c "cd / && TEAMWORK_API_KEY=x TEAMWORK_DOMAIN=x ddev sa-response -j 0 1"
  [ "$status" -ne 0 ]
}

teardown() {
  set -eu -o pipefail
  cd ${TESTDIR} || ( printf "unable to cd to ${TESTDIR}\n" && exit 1 )
  ddev add-on remove annertech-ddev-globals >/dev/null 2>&1 || true
  ddev delete -Oy ${PROJNAME} >/dev/null 2>&1
  [ "${TESTDIR}" != "" ] && rm -rf ${TESTDIR}
}

@test "install from directory" {
  set -eu -o pipefail
  cd ${TESTDIR}
  echo "# ddev add-on get ${DIR} with project ${PROJNAME} in ${TESTDIR} ($(pwd))" >&3
  ddev add-on get ${DIR}
  health_checks
}

@test "removal cleans up global files" {
  set -eu -o pipefail
  cd ${TESTDIR}
  ddev add-on get ${DIR}
  ddev add-on remove annertech-ddev-globals
  [ ! -e ~/.ddev/commands/host/sa-response ]
}
