(require "asdf")

(defun solution(line)
 (loop for chunk-size from 1 to (length line)
		  when (loop for column below chunk-size
			     always (column-matches-p
				     (loop for index from column below (length line) by chunk-size
					   collect (char line index))))
	return chunk-size))

(defun column-matches-p(chars)
  (let ((legible (remove #\? chars)))
    (or (null legible)
	(apply #'char= legible))))

(defun part-one()
  (loop for line in (uiop:read-file-lines "input.txt")
	sum (solution line)))

(defun part-two()
  (solution (apply #'concatenate 'string (uiop:read-file-lines "input.txt"))))
