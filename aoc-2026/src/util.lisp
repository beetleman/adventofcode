(in-package #:aoc-2026)

(defun map-parse (map &key (mark #\#))
  (if (stringp map)
      (~> map str:trim str:lines map-parse)
      (flet ((parse-map-line (line)
               (t:transduce (t:map (op (equal _ mark)))
                            #'t:vector
                            line)))
        (t:transduce (t:map #'parse-map-line)
                     #'t:vector
                     map))))

(defun map-markp (parsed-map x y)
  (~> parsed-map
      (aref x)
      (aref y)))

(defun map-max-x (parsed-map)
  (~> parsed-map length 1-))

(defun map-max-y (parsed-map)
  (~> parsed-map
      (aref 0)
      length
      1-))
