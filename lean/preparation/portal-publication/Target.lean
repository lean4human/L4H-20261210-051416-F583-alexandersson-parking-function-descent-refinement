import Mathlib

open scoped BigOperators
open PowerSeries

private def consEmbedding (a : Nat) : List Nat ↪ List Nat :=
  ⟨(a :: ·), fun _ _ h => (List.cons.inj h).2⟩

private def alphabetWords (m : Nat) : Nat → Finset (List Nat)
  | 0 => {[]}
  | n + 1 => (Finset.Icc 1 m).biUnion fun a =>
      (alphabetWords m n).map (consEmbedding a)

private def rankBound (s : List Nat) : Prop :=
  ∀ i (hi : i < s.length), s[i] ≤ i + 1

private noncomputable def boundedParkingWords (n m : Nat) : Finset (List Nat) := by
  classical
  exact (alphabetWords m n).filter (fun w => rankBound (List.insertionSort (· ≤ ·) w))

private def peaks : List Nat → Nat
  | a :: b :: c :: cs => (if a < b ∧ c < b then 1 else 0) + peaks (b :: c :: cs)
  | _ => 0

private def ties (w : List Nat) : Nat :=
  ((w.zip w.tail).filter (fun p => p.1 == p.2)).length

private def descents (w : List Nat) : Nat :=
  ((w.zip w.tail).filter (fun p => p.2 < p.1)).length

private noncomputable def enumerator {R : Type} [CommSemiring R]
    (t u v : R) (n m : Nat) : R :=
  ∑ w ∈ boundedParkingWords n m, t ^ peaks w * u ^ ties w * v ^ descents w

private abbrev ParkingDescentPolynomial := MvPolynomial (Fin 3) ℕ

private noncomputable def parkingPolynomial (n m : Nat) : ParkingDescentPolynomial :=
  enumerator (MvPolynomial.X 0) (MvPolynomial.X 1) (MvPolynomial.X 2) n m

private noncomputable def boundarySeries {R : Type} [CommSemiring R] (u : R) : R⟦X⟧ :=
  mk (fun j => u ^ j) * X

private noncomputable def occupiedSeries {R : Type} [CommSemiring R] (t u : R) : R⟦X⟧ :=
  C t * X + C u * X ^ 2 * mk (fun j => u ^ j)

private noncomputable def singleSeries {R : Type} [CommSemiring R] (t u v weight : R) : R⟦X⟧ :=
  C weight + C v * occupiedSeries t u

/-- Ordered boundary factors, three unpaired comparisons, and one factor per peak. -/
private noncomputable def gapKernel {R : Type} [CommSemiring R] (t u v : R)
    (ℓ p k d : Nat) : R⟦X⟧ :=
  (1 + C v * boundarySeries u) * (1 + boundarySeries u) *
    singleSeries t u v 1 ^ (ℓ - 1 - d - k - p) *
    singleSeries t u v v ^ (d - p) *
    singleSeries t u v u ^ k *
    (C (t * v) + C v * (1 + C v) * occupiedSeries t u +
      (C v) ^ 2 * (occupiedSeries t u) ^ 2) ^ p

private noncomputable def insertionOperator (ℓ r : Nat) :
    ParkingDescentPolynomial →+ ParkingDescentPolynomial :=
  AddMonoidAlgebra.liftNC (Nat.castAddMonoidHom ParkingDescentPolynomial) fun a =>
    coeff r (gapKernel (MvPolynomial.X 0) (MvPolynomial.X 1) (MvPolynomial.X 2)
      ℓ (a.toAdd 0) (a.toAdd 1) (a.toAdd 2))

private noncomputable def bivarE {S : Type} [CommRing S] (u : S) : S⟦X⟧ :=
  1 + boundarySeries u

private noncomputable def bivarA {S : Type} [CommRing S] (t u : S) : S⟦X⟧ :=
  1 + occupiedSeries t u

private noncomputable def bivarC {S : Type} [CommRing S] (t u : S) : S⟦X⟧ :=
  C u + occupiedSeries t u

private noncomputable def bivarB {S : Type} [CommRing S] (t u : S) : S⟦X⟧ :=
  bivarA t u ^ 2 + C t - 1

private noncomputable def bivariatePolynomial {S : Type} [CommRing S]
    (n m : Nat) : MvPolynomial (Fin 2) S :=
  enumerator (MvPolynomial.X 0) (MvPolynomial.X 1) 1 n m

/-- The operator in equation (11), with the formal inverse of A at degree zero equal to one. -/
private noncomputable def insertEq11 {S : Type} [CommRing S]
    (t u : S) (ℓ m r : Nat) : S :=
  let A := bivarA t u
  let inverse := invOfUnit A 1
  let substitution := MvPolynomial.eval₂Hom C ![
    bivarB t u * inverse ^ 2, bivarC t u * inverse]
  coeff r (bivarE u ^ 2 * A ^ (ℓ - 1) * substitution (bivariatePolynomial ℓ m))

/-- Problem 10.3 and the recovery of equations (2), (3), (10), and (11). -/
def wishpool_target_prop : Prop :=
  ∀ (S : Type) [CommRing S],
    (∀ n : Nat, 1 ≤ n →
      parkingPolynomial n 1 = (MvPolynomial.X (1 : Fin 3)) ^ (n - 1)) ∧
    (∀ n m : Nat, 2 ≤ m → m ≤ n →
      parkingPolynomial n m = parkingPolynomial n (m - 1) +
        ∑ r ∈ Finset.Icc 1 (n - m + 1),
          insertionOperator (n - r) r (parkingPolynomial (n - r) (m - 1))) ∧
    (∀ n m : Nat, 1 ≤ m → m ≤ n →
      MvPolynomial.eval₂Hom (Nat.castRingHom (MvPolynomial (Fin 2) S))
        ![MvPolynomial.X 0, MvPolynomial.X 1, 1] (parkingPolynomial n m) =
        (bivariatePolynomial n m : MvPolynomial (Fin 2) S)) ∧
    (∀ (t u : S),
      let inverse := mk (fun j => u ^ j)
      let A := 1 + C t * X + C u * X ^ 2 * inverse
      bivarE u = 1 + X * inverse ∧ bivarA t u = A ∧
        bivarC t u = C u + C t * X + C u * X ^ 2 * inverse ∧
        bivarB t u = A ^ 2 + C t - 1) ∧
    (∀ (t u : S) (n : Nat), 1 ≤ n →
      enumerator t u 1 n 1 = u ^ (n - 1)) ∧
    (∀ (t u : S) (n m : Nat), 2 ≤ m → m ≤ n →
      enumerator t u 1 n m = enumerator t u 1 n (m - 1) +
        ∑ r ∈ Finset.Icc 1 (n - m + 1), insertEq11 t u (n - r) (m - 1) r)
