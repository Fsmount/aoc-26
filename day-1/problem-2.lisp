(require :asdf)

(defun parse-file-lines-into-numbers(path)
  (loop for line in (uiop:read-file-lines path) collect (parse-integer line)))

(defparameter *lines* (parse-file-lines-into-numbers "input.txt"))

(defun implementation-of-problem()
  (reduce '* (subseq
	      (sort
	       (loop for line in (remove-duplicates *lines*) collect (list line (count line *lines*))) '< :key 'second)
	      0 3) :key 'first))
