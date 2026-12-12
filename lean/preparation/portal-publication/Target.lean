import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Order.Atoms.Finite
import Mathlib.Order.Ideal
import Mathlib.Order.Lattice.Nat

/-! Domination in finite lattice comaximal graphs

Statement for Mehdi-Nezhad's Problem 7.4 (arXiv:2611.08022v1).
-/

universe u

open scoped Classical
open Finset

/-- A dominating set contains every vertex or one of its neighbors. -/
def mehdiIsDominating {V : Type u} (G : SimpleGraph V) (D : Set V) : Prop :=
  ∀ v, v ∈ D ∨ ∃ w ∈ D, G.Adj v w

/-- A dominating set of the stated cardinality. -/
def mehdiIsNDominatingSet {V : Type u} (G : SimpleGraph V) (n : ℕ) (D : Finset V) : Prop :=
  mehdiIsDominating G D ∧ D.card = n

/-- The intersection of the maximal proper ideals. -/
def MehdiNezhadProblem74.radical (L : Type u) [Lattice L] [BoundedOrder L] : Set L :=
  {x | ∀ I : Order.Ideal L, I.IsMaximal → x ∈ I}

/-- The paper's reduced vertex set. -/
def MehdiNezhadProblem74.Vertex (L : Type u) [Lattice L] [BoundedOrder L] : Type u :=
  {x : L // x ≠ ⊤ ∧ x ∉ MehdiNezhadProblem74.radical L}

/-- The join graph on the reduced vertex set. -/
def MehdiNezhadProblem74.graph (L : Type u) [Lattice L] [BoundedOrder L] :
    SimpleGraph (MehdiNezhadProblem74.Vertex L) where
  Adj x y := x ≠ y ∧ x.val ⊔ y.val = ⊤
  symm := ⟨fun _ _ h => ⟨h.1.symm, by simpa only [sup_comm] using h.2⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- Vertices in the principal downset of a lattice element. -/
noncomputable def MehdiNezhadProblem74.downset
    (L : Type u) [Lattice L] [BoundedOrder L] [Finite L]
    (m : L) : Finset (MehdiNezhadProblem74.Vertex L) :=
  letI : Fintype (MehdiNezhadProblem74.Vertex L) :=
    Fintype.ofFinite {x : L // x ≠ ⊤ ∧ x ∉ MehdiNezhadProblem74.radical L}
  univ.filter fun v => v.val ≤ m

/-- Nonempty sets of vertices consisting of coatoms. -/
def MehdiNezhadProblem74.IsSeed (L : Type u) [Lattice L] [BoundedOrder L]
    (S : Finset (MehdiNezhadProblem74.Vertex L)) : Prop :=
  S.Nonempty ∧ ∀ c ∈ S, IsCoatom c.val

/-- The cardinality of the seed together with the downset below its meet. -/
noncomputable def MehdiNezhadProblem74.cost
    (L : Type u) [Lattice L] [BoundedOrder L] [Finite L]
    (S : Finset (MehdiNezhadProblem74.Vertex L)) : ℕ :=
  S.card + ((MehdiNezhadProblem74.downset L (S.inf Subtype.val)) \ S).card

/-- In the presence of a nonprime maximal ideal, the minimum seed cost is the
least cardinality of a dominating set, attained by a seed and its downset. -/
def wishpool_target_prop : Prop :=
  ∀ (L : Type u) [Lattice L] [BoundedOrder L] [Finite L],
    (∃ I : Order.Ideal L, I.IsMaximal ∧
      ∃ x y : L, x ∉ I ∧ y ∉ I ∧ x ⊓ y ∈ I) →
    let minimumCost := sInf {n | ∃ S, MehdiNezhadProblem74.IsSeed L S ∧
      n = MehdiNezhadProblem74.cost L S}
    (∀ D : Finset (MehdiNezhadProblem74.Vertex L),
      mehdiIsDominating (MehdiNezhadProblem74.graph L) D → minimumCost ≤ D.card) ∧
    ∃ S, MehdiNezhadProblem74.IsSeed L S ∧
      MehdiNezhadProblem74.cost L S = minimumCost ∧
      mehdiIsNDominatingSet (MehdiNezhadProblem74.graph L) minimumCost
        (S ∪ MehdiNezhadProblem74.downset L (S.inf Subtype.val))
