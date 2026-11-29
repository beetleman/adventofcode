;;; package.lisp
;;;
;;; SPDX-License-Identifier: MIT
;;;
;;; Copyright (C) 2026 Mateusz Jeżowski

(defpackage #:aoc-2026
            (:use #:cl #:alexandria #:serapeum)
            (:import-from #:str)
            (:import-from #:ppcre)
            (:import-from #:trivia #:match #:let-match)
            (:local-nicknames (#:test #:parachute)
                              (#:t #:transducers)
                              (#:i #:iterate))
            (:export #:main))

(in-package #:aoc-2026)
