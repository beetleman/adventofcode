;;; aoc-2026.asd
;;;
;;; SPDX-License-Identifier: MIT
;;;
;;; Copyright (C) 2026 Mateusz Jeżowski

(asdf:defsystem #:aoc-2026
                :description "A basic application."
                :author      "Mateusz Jeżowski"
                :license     "MIT"
                :version     "0.1.0"
                :depends-on  (:str
                              :cl-ppcre
                              :fset
                              :fset/iterate
                              :trivia
                              :transducers
                              :transducers/fset
                              :alexandria
                              :serapeum
                              :trivia
                              :trivia.fset
                              :parachute
                              :iterate)
                :serial t
                :components (;; Common tools and libs
                             (:file "src/package")
                             ;; Days
                             (:file "src/day-01")

                             ;; Test runner
                             (:file "src/main")))
