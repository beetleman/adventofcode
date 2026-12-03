;;; day-01.lisp
;;;
;;; SPDX-License-Identifier: MIT
;;;
;;; Copyright (C) 2026 Mateusz Jeżowski

(in-package #:aoc-2026)


(defun day-01-parse (in)
  (t:transduce (t:map (op (parse-integer _)))
               #'t:cons
               in))

(defvar +day-01-input+ #p "./inputs/day-01.txt")
(defvar +day-01-example-data+
  "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76")

(defun day-01 (numbers predicate)
  (t:transduce (t:comp (t:map #'car)
                       (t:take 3))
               #'*
               (~> numbers
                   frequencies
                   hash-table-alist
                   (sort predicate :key #'cdr))))

(defun day-01-1 (numbers)
  (day-01 numbers #'>))

(defun day-01-2 (numbers)
  (day-01 numbers #'<))

(test:define-test+run day-01-1-example-test
  (test:is =
           186276
           (~> +day-01-example-data+
               str:lines
               day-01-parse
               day-01-1)))

(test:define-test+run day-01-2-example-test
  (test:is =
           193050
           (~> +day-01-example-data+
               str:lines
               day-01-parse
               day-01-2)))

(test:define-test+run day-01-1-test
  (test:is =
           57062816
           (~> +day-01-input+
               day-01-parse
               day-01-1)))

(test:define-test+run day-01-1-test
  (test:is =
           163021374
           (~> +day-01-input+
               day-01-parse
               day-01-2)))
