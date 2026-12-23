#!/bin/sh
mkdir -p test-results
fail=0
cases=""
check() {
  name="$1"; shift
  if "$@" >/dev/null 2>&1; then
    cases="$cases<testcase classname=\"html\" name=\"$name\"/>"
  else
    cases="$cases<testcase classname=\"html\" name=\"$name\"><failure message=\"check failed\"/></testcase>"
    fail=$((fail+1))
  fi
}
check "index.html exists" test -f index.html
check "style.css exists" test -f style.css
check "page has title" grep -q "<title>" index.html
check "page has h1 heading" grep -q "<h1>" index.html
check "page links style.css" grep -q 'href="style.css"' index.html
echo "<testsuite name=\"html-tests\" tests=\"5\" failures=\"$fail\">$cases</testsuite>" > test-results/junit.xml
echo "Tests run: 5, Failures: $fail"
[ "$fail" -eq 0 ]
