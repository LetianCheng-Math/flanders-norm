import Mathlib.Algebra.QuadraticAlgebra.NormDeterminant
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.RingTheory.Norm.Defs
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Flanders' 1953 conjecture
Section 4, pages 112–113. The value of the function occupies the variable
'none'. The other variables are its input coordinates in a chosen basis.
-/

noncomputable section

namespace Flanders

open MvPolynomial

def NormLike (k K : Type) [Field k] [Field K] [Algebra k K] (f : K → k) : Prop :=
  (∀ x y, f (x * y) = f x * f y) ∧
  ∀ a : k, f (algebraMap k K a) = a ^ Module.finrank k K

def GraphAlgebraic (k K : Type) [Field k] [Field K] [Algebra k K] (f : K → k) : Prop :=
  ∃ (n : ℕ) (b : Module.Basis (Fin n) k K) (P : MvPolynomial (Option (Fin n)) k),
    P ≠ 0 ∧ ∀ x : K, eval (fun i => i.elim (f x) (b.repr x)) P = 0

def Conjecture : Prop :=
  ∀ (k K : Type) [Field k] [Field K] [Algebra k K] [Infinite k] [FiniteDimensional k K]
    (f : K → k), NormLike k K f → GraphAlgebraic k K f → f = Algebra.norm k

abbrev L := QuadraticAlgebra ℚ 2 0

local instance noRoot : Fact (∀ r : ℚ, r ^ 2 ≠ 2 + 0 * r) := by
  constructor
  intro r h
  have hn : ¬IsSquare (2 : ℚ) := by norm_num
  exact hn ⟨r, by simpa [sq] using h.symm⟩

def f (x : L) : ℚ := |x.norm|

theorem normLike : NormLike ℚ L f := by
  constructor
  · intro x y
    simp [f, abs_mul]
  · intro a
    rw [QuadraticAlgebra.finrank_eq_two]
    rw [f, QuadraticAlgebra.norm_algebraMap, abs_of_nonneg (sq_nonneg a)]

def relation : MvPolynomial (Option (Fin 2)) ℚ :=
  X none ^ 2 - (X (some 0) ^ 2 - 2 * X (some 1) ^ 2) ^ 2

theorem algebraic : GraphAlgebraic ℚ L f := by
  refine ⟨2, QuadraticAlgebra.basis 2 0, relation, ?_, ?_⟩
  · intro h
    have he := congrArg (eval (fun i : Option (Fin 2) => i.elim (1 : ℚ) (fun _ => 0))) h
    norm_num [relation] at he
  · intro x
    simp [relation, f, QuadraticAlgebra.basis_repr_apply, sq_abs, QuadraticAlgebra.norm_def]
    ring

theorem different : f ≠ Algebra.norm ℚ (S := L) := by
  intro h
  let w : L := ⟨0, 1⟩
  have he := congrFun h w
  have hnorm : Algebra.norm ℚ w = w.norm := QuadraticAlgebra.det_toLinearMap_eq_norm w
  rw [hnorm] at he
  norm_num [f, w, QuadraticAlgebra.norm_def] at he

theorem counterexample : ¬ Conjecture := by
  intro h
  exact different (h ℚ L f normLike algebraic)

end Flanders
