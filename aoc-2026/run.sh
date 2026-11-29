#!/usr/bin/env bash
LISP="qlot exec ros -Q run --"

$LISP --eval "(asdf:load-system :aoc-2026)" \
      --eval "(let ((cl-user::*exit-on-test-failures* t)) (aoc-2026:main))" \
      --quit
