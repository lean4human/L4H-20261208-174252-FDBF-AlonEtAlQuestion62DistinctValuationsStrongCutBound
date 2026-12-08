import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.Basic

open scoped BigOperators

/-- The positions of the beads of one colour. -/
def necklaceColourClass {n k : ℕ} (colour : Fin n → Fin k) (c : Fin k) :
    Finset (Fin n) :=
  Finset.univ.filter (fun bead => colour bead = c)

/-- The bundle of beads assigned to one recipient. -/
def necklaceBundle {n t : ℕ} (owner : Fin n → Fin t) (recipient : Fin t) :
    Finset (Fin n) :=
  Finset.univ.filter (fun bead => owner bead = recipient)

/-- Each change of recipient between consecutive positions requires one cut. -/
def necklaceCutCount {n t : ℕ} (owner : Fin n → Fin t) : ℕ :=
  (Finset.univ.filter (fun bead : Fin n =>
    if h : bead.val + 1 < n then owner bead ≠ owner ⟨bead.val + 1, h⟩
    else False)).card

/-- The greatest bead value in a bundle according to the supplied valuation. -/
noncomputable def necklaceMaxBeadValue {n : ℕ} (value : Fin n → ℝ)
    (bundle : Finset (Fin n)) : ℝ :=
  if h : bundle.Nonempty then bundle.sup' h value else 0

/-- Alon, Grabarz, Grytczuk and Więcławska, Question 6.2, with the smaller cut bound. -/
def wishpool_target_prop : Prop :=
  ∀ (n k t : ℕ) (colour : Fin n → Fin k) (value : Fin t → Fin n → ℝ),
    3 ≤ t →
    1 ≤ k →
    Function.Surjective colour →
    (∀ c, t ∣ (necklaceColourClass colour c).card) →
    (∀ i bead, 0 ≤ value i bead) →
    Function.Injective value →
    ∃ owner : Fin n → Fin t,
      (∀ (c : Fin k) (i j : Fin t),
        ((necklaceBundle owner i) ∩ (necklaceColourClass colour c)).card =
        ((necklaceBundle owner j) ∩ (necklaceColourClass colour c)).card) ∧
      (∀ i j : Fin t,
        (∑ bead ∈ necklaceBundle owner j, value i bead) -
          necklaceMaxBeadValue (value i) (necklaceBundle owner j) ≤
        (∑ bead ∈ necklaceBundle owner i, value i bead)) ∧
      necklaceCutCount owner ≤ (t - 1) * (k + 1)
