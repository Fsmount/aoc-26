(require "asdf")

(defparameter colour-distance-alist '((#\r 0)
				      (#\o 1)
				      (#\y 2)
				      (#\g 3)
				      (#\b 4)
				      (#\v 5)))

(defparameter input-colours (uiop:read-file-line "input.txt"))

(defun distance(current next)
  (+ (mod (- next current 1) 6) 1))

(defun problem-implemenetation()
  (loop for current = 0 then next
	for c across input-colours
	for next = (second (assoc c colour-distance-alist))
	sum (distance current next)))
