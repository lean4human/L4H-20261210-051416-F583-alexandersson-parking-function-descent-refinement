-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.Parking.PeakTieDescentRecurrence

open PowerSeries

open private consEmbedding alphabetWords boundedParkingWords peaks enumerator parkingPolynomial
  insertionOperator bivariatePolynomial insertEq11 from Target

/-- Membership in the target's word set, by the same induction as the upstream lemma. -/
private theorem F583.mem_alphabetWords (n m : Nat) (w : List Nat) :
    w ∈ alphabetWords m n ↔ w.length = n ∧ ∀ x ∈ w, 1 ≤ x ∧ x ≤ m := by
  induction n generalizing w with
  | zero => cases w <;> simp [alphabetWords]
  | succ n ih =>
    cases w with
    | nil => simp [alphabetWords, Finset.mem_biUnion, consEmbedding]
    | cons a as =>
      simp only [alphabetWords, Finset.mem_biUnion, Finset.mem_Icc, Finset.mem_map,
        List.length_cons, Nat.add_right_cancel_iff]
      constructor
      · rintro ⟨x, hx, w, hw, he⟩
        have he' : x :: w = a :: as := he
        obtain ⟨rfl, rfl⟩ := List.cons.inj he'
        obtain ⟨hl, ha⟩ := (ih w).mp hw
        exact ⟨hl, fun y hy => (List.mem_cons.mp hy).elim (fun h => h.symm ▸ hx) (ha y)⟩
      · rintro ⟨hl, ha⟩
        exact ⟨a, ha a (by simp), as, (ih as).mpr
          ⟨hl, fun x hx => ha x (List.mem_cons_of_mem _ hx)⟩, rfl⟩

private theorem F583.words_eq (n m : Nat) :
    boundedParkingWords n m = D5.S3.Combinatorics.Parking.DescentRefinement.literalParking n m := by
  ext w
  rw [D5.S3.Combinatorics.Parking.DescentRefinement.mem_literalParking]
  simp only [boundedParkingWords, Finset.mem_filter, F583.mem_alphabetWords, and_assoc]
  exact Iff.rfl

private theorem F583.peaks_eq : ∀ w : List Nat,
    peaks w = D5.S3.Combinatorics.Parking.DescentRefinement.peaks w
  | a :: b :: c :: cs => by
    simp only [peaks, D5.S3.Combinatorics.Parking.DescentRefinement.peaks,
      F583.peaks_eq (b :: c :: cs)]
  | [] => rfl
  | [_] => rfl
  | [_, _] => rfl

private theorem F583.enumerator_eq {R : Type} [CommSemiring R] (t u v : R) (n m : Nat) :
    enumerator t u v n m = D5.S3.Combinatorics.Parking.DescentRefinement.G t u v n m := by
  unfold enumerator D5.S3.Combinatorics.Parking.DescentRefinement.G
  rw [F583.words_eq]
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [F583.peaks_eq]
  rfl

private theorem F583.parking_eq (n m : Nat) :
    parkingPolynomial n m =
      D5.S3.Combinatorics.Parking.DescentRefinement.parkingPolynomial n m :=
  F583.enumerator_eq _ _ _ n m

private theorem F583.bivariate_eq {S : Type} [CommRing S] (n m : Nat) :
    (bivariatePolynomial n m : MvPolynomial (Fin 2) S) =
      D5.S3.Combinatorics.Parking.DescentRefinement.bivariateParkingPolynomial n m :=
  F583.enumerator_eq _ _ _ n m

private theorem F583.insertion_eq (ℓ r : Nat) :
    insertionOperator ℓ r = D5.S3.Combinatorics.Parking.DescentRefinement.insertionOperator ℓ r :=
  rfl

private theorem F583.eq11 {S : Type} [CommRing S] (t u : S) (ℓ m r : Nat) :
    insertEq11 t u ℓ m r = D5.S3.Combinatorics.Parking.DescentRefinement.insertEq11 t u ℓ m r := by
  unfold insertEq11 D5.S3.Combinatorics.Parking.DescentRefinement.insertEq11
    D5.S3.Combinatorics.Parking.DescentRefinement.bivariateInsertionOperator
  dsimp only
  rw [F583.bivariate_eq]
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro S _
  obtain ⟨base, recurrence, specialize, factors, bivariateBase, bivariateRecurrence⟩ :=
    D5.S3.Combinatorics.Parking.DescentRefinement.result (S := S)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro n _
    rw [F583.parking_eq]
    exact base n
  · intro n m hm hmn
    simp only [F583.parking_eq, F583.insertion_eq]
    exact recurrence n m hm hmn
  · intro n m _ _
    rw [F583.parking_eq, F583.bivariate_eq]
    exact specialize n m
  · intro t u
    exact factors t u
  · intro t u n _
    rw [F583.enumerator_eq]
    exact bivariateBase t u n
  · intro t u n m hm hmn
    simp only [F583.enumerator_eq, F583.eq11]
    exact bivariateRecurrence t u n m hm hmn
