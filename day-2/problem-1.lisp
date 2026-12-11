(require "asdf")

(defparameter input-positions
  (loop for c across (uiop:read-file-line "input.txt")
	collect (position c "roygbv")))

(defun distance(from to)
  (if (> to from)
      (- to from)
      (+ (- 6 from) to))) ; I realise this is a subset of mod, however it is both faster (no division) and more readable hence why I didn't just use (mod)

(defun problem-implemenetation()
  (loop for from in (cons 0 input-positions)
	for to in input-positions
	sum (distance from to)))
