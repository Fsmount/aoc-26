(require "asdf")

(defparameter input-positions
  (loop for c across (uiop:read-file-line "input.txt")
	collect (1+ (position c "oygbvr"))))

(defun distance(from to)
  (if (> to from)
      (- to from)
      (+ (- 6 from) to))) ; I realise this is a subset of mod, however it is both faster (no division) and more readable hence why I didn't just use (mod)

(defun total-distance(positions)
  (loop for from in (cons 6 positions)
	for to in positions
	sum (distance from to)))

(defun problem-1-implementation()
  (total-distance input-positions))

(defun problem-2-implemenation()
  (total-distance
   (sort (copy-list input-positions) '>))) ; there is probably a greedy algorithm that tells you the "optimal" distance given an input string without sorting or actually calculating the distance, even probably a closed-form implementation that arises from proving the greedy ordering is optimal, but this was immediatly obvious to me
