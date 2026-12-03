;;; day-03.lisp
;;;
;;; SPDX-License-Identifier: MIT
;;;
;;; Copyright (C) 2026 Mateusz Jeżowski

(in-package #:aoc-2026)

(defun day-03-parse (forest-map)
  (map-parse forest-map))

(defvar +day-03-input+ #p "./inputs/day-03.txt")

(defun day-03-1 (parsed-map)
  (let* ((max-x (map-max-x parsed-map))
         (max-y (map-max-y parsed-map)))
    (flet ((markp (x y)
             (map-markp parsed-map x y)))
      (i:iter outer (i:for x from 0 to max-x)
        (i:iter (i:for y from 0 to max-y)
          (when (markp x y)
            (i:iter
              (i:for square-x from (1+ x) to max-x)
              (i:for square-y from (1+ y) to max-y)
              (i:in outer (i:counting (and (markp square-x square-y)
                                           (markp square-x y)
                                           (markp x square-y)))))))))))

(defun day-03-2 (robot-program)
  )

(test:define-test+run day-03-1-example-test
  (test:is = 1
           (~> "#...#
.....
.....
.....
#...#"
               day-03-parse
               day-03-1))
  (test:is = 1
           (~> ".#..#
.....
.....
.#..#
....."
               day-03-parse
               day-03-1))
  (test:is = 1
           (~> ".....
.....
.##..
.##..
....."
               day-03-parse
               day-03-1))
  (test:is = 1
           (~> "#.###
.##.#
##.##
.#.#.
.##.#"
               day-03-parse
               day-03-1))
  (test:is = 2
           (~> "#...#..
.......
..#...#
.......
#...#..
.......
..#...#"
               day-03-parse
               day-03-1))
  (test:is = 30
           (~> "#####
#####
#####
#####
#####"
               day-03-parse
               day-03-1))
  (test:is = 5
           (~> "#.#.#
.....
#.#.#
.....
#.#.#"
               day-03-parse
               day-03-1)))

(test:define-test+run day-03-2-example-test
  (test:skip "not implemented"
    (test:is = nil nil)))

(test:define-test+run day-03-1-test
  (test:is = 415
           (~> +day-03-input+
               day-03-parse
               day-03-1)))

(test:define-test+run day-03-2-test
  (test:skip "not implemented"
    (test:is = nil nil)))
