import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Rank

/-- A fort is nonempty, and no outside vertex has a unique neighbor in it. -/
def CompatibleFortGap.IsFort {V : Type} (G : SimpleGraph V) (F : Finset V) : Prop :=
  F.Nonempty ∧ ∀ x ∉ F, ¬ ∃! y, y ∈ F ∧ G.Adj x y

/-- Compatibility is elimination of any common vertex from two distinct members. -/
def CompatibleFortGap.IsCompatible {V : Type} (C : Finset (Finset V)) : Prop :=
  ∀ F₁ ∈ C, ∀ F₂ ∈ C, F₁ ≠ F₂ → ∀ x ∈ F₁, x ∈ F₂ →
    ∃ F₃ ∈ C, ∀ y ∈ F₃, y ≠ x ∧ (y ∈ F₁ ∨ y ∈ F₂)

/-- The graph prescribes the support of each ordered off-diagonal entry. -/
def CompatibleFortGap.HasGraphPattern {V : Type} (G : SimpleGraph V)
    (A : Matrix V V ℝ) : Prop :=
  ∀ i j, i ≠ j → (A i j ≠ 0 ↔ G.Adj i j)

/-- On some finite simple graph, a compatible fort collection has transversal
number strictly greater than every real graph-pattern nullity. -/
def wishpool_target_prop : Prop :=
  ∃ (V : Type) (vertexFintype : Fintype V),
    letI : Fintype V := vertexFintype
    ∃ (G : SimpleGraph V) (C : Finset (Finset V)),
      (∀ F ∈ C, CompatibleFortGap.IsFort G F) ∧ CompatibleFortGap.IsCompatible C ∧
      ∀ (A : Matrix V V ℝ) (H : Finset V),
        CompatibleFortGap.HasGraphPattern G A →
        (∀ F ∈ C, ∃ x, x ∈ H ∧ x ∈ F) →
        Module.finrank ℝ (LinearMap.ker A.mulVecLin) < H.card
