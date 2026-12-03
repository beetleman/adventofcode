(in-package #:aoc-2026)

(defun map-parse (map &key (mark #\#))
  (flet ((parse-map-line (line)
           (t:transduce (t:map (op (equal _ mark)))
                        #'t:vector
                        line)))
    (t:transduce (t:map #'parse-map-line)
                 #'t:vector
                 map)))

(defun map-markp (parsed-map x y)
  (~> parsed-map
      (aref x)
      (aref y)))
