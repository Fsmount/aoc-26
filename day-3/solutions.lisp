(require "asdf")

(defun make-array-from-file(path)
  (let ((lines (uiop:read-file-lines path)))
    (make-array (list (length lines) (length (first lines))) :initial-contents lines)))

(defun count-tree-squares(grid)
  (let ((height (array-dimension grid 0))
	(width (array-dimension grid 1))
	(trees (trees-from-grid grid)))
    (loop for (x y) in trees
	  sum (loop
		for d from 1 to (min
				 (- height y 1)
				 (- width x 1))
		count (and
		       (char= (aref grid y (+ x d)) #\#)
		       (char= (aref grid (+ y d) x) #\#)
		       (char= (aref grid (+ y d) (+ x d)) #\#))))))


(defun trees-from-grid(grid)
  (let ((height (array-dimension grid 0))
	(width (array-dimension grid 1)))
    (loop
      for y below height
      append (loop
	       for x below width
	       when (char= (aref grid y x) #\#)
		 collect (list x y)))))

