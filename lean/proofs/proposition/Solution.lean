-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.Parking.PeakTieDescentRecurrence

/-!
This proof uses the Target module from the frozen revision 5 of problem
L4H-20261210-051416-F583-alexandersson-parking-function-descent-refinement.
The frozen Target.lean has SHA-256 e06e51f369901b7d78ede37f1816fc2b15cb7b48d608bad68f10703a110b8453.
-/

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro S ringS
  rcases D5.S3.Combinatorics.Parking.DescentRefinement.result (S := S) with
    ⟨base, recurrence, specialize, factors, bivariateBase, bivariateRecurrence⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro n _
    exact base n
  · intro n m hm hmn
    exact recurrence n m hm hmn
  · intro n m _ _
    exact specialize n m
  · intro t u
    exact factors t u
  · intro t u n _
    exact bivariateBase t u n
  · intro t u n m hm hmn
    exact bivariateRecurrence t u n m hm hmn
