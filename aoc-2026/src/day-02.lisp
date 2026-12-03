;;; day-01.lisp
;;;
;;; SPDX-License-Identifier: MIT
;;;
;;; Copyright (C) 2026 Mateusz Jeżowski

(in-package #:aoc-2026)

(defun day-02-parse (program-string)
  (~> program-string
      str:trim
      (coerce 'list)))

(defvar +day-02-input+ #p "./inputs/day-02.txt")
(defparameter +day-02-waypoints+ '(#\o #\y #\g #\b #\v #\r))

(defun day-02-1 (robot-program)
  (1+ (i:iter
        (i:generate item in robot-program)
        (i:for waypoint in +day-02-waypoints+
               by (op (or (cdr _) +day-02-waypoints+)))
        (i:if-first-time (i:next item))
        (when (equal item waypoint)
          (i:next item))
        (i:sum 1))))

(defun day-02-2 (robot-program)
  (~> robot-program
      (sort #'<
            :key (op (case _
                       (#\r 0)
                       (#\v 1)
                       (#\b 2)
                       (#\g 3)
                       (#\y 4)
                       (#\o 5))))
      day-02-1))

(test:define-test+run day-02-1-example-test
  (test:is = 16 (~> "obbvb" day-02-parse day-02-1))
  (test:is = 11 (~> "roygbv" day-02-parse day-02-1))
  (test:is = 30 (~> "vbgyor" day-02-parse day-02-1))
  (test:is = 35 (~> "vvvvvv" day-02-parse day-02-1)))

(test:define-test+run day-02-2-example-test
  (test:is = 33 (~> "vrvbvg" day-02-parse day-02-2))
  (test:is = 55 (~> "groovyyoyo" day-02-parse day-02-2))
  (test:is = 103 (~> "roygbvroygbvroygbv" day-02-parse day-02-2)))

(test:define-test+run day-02-1-test
  (test:is =
           3397
           (~> +day-02-input+
               uiop:read-file-string
               day-02-parse
               day-02-1)))

(test:define-test+run day-02-2-test
  (test:is =
           5515
           (~> +day-02-input+
               uiop:read-file-string
               day-02-parse
               day-02-2)))
