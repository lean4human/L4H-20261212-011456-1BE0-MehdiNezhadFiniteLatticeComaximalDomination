import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Order.Atoms.Finite
import Mathlib.Order.Ideal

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

/-- The minimum cardinality among finite dominating sets. -/
noncomputable def mehdiDominationNumber {V : Type u} (G : SimpleGraph V) : ℕ :=
  sInf {n | ∃ D : Finset V, mehdiIsNDominatingSet G n D}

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

/-- The meet of the coatoms, including the empty meet. -/
noncomputable def MehdiNezhadProblem74.coatomMeet
    (L : Type u) [Lattice L] [BoundedOrder L] [Finite L] : L :=
  letI : Fintype L := Fintype.ofFinite L
  (univ.filter IsCoatom).inf id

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

/-- The coatom formula and attainment on all finite lattices. -/
def wishpool_target_prop : Prop :=
  ∀ (L : Type u) [Lattice L] [BoundedOrder L] [Finite L],
    letI : Fintype L := Fintype.ofFinite L
    letI : Fintype (MehdiNezhadProblem74.Vertex L) :=
      Fintype.ofFinite {x : L // x ≠ ⊤ ∧ x ∉ MehdiNezhadProblem74.radical L}
    let gamma := mehdiDominationNumber (MehdiNezhadProblem74.graph L)
    MehdiNezhadProblem74.radical L = Set.Iic (MehdiNezhadProblem74.coatomMeet L) ∧
    (∀ c : L, IsCoatom c → Nonempty (MehdiNezhadProblem74.Vertex L) →
      c ≠ ⊤ ∧ c ∉ MehdiNezhadProblem74.radical L) ∧
    (IsEmpty (MehdiNezhadProblem74.Vertex L) → gamma = 0) ∧
    (∀ S : Finset (MehdiNezhadProblem74.Vertex L), MehdiNezhadProblem74.IsSeed L S →
      mehdiIsNDominatingSet (MehdiNezhadProblem74.graph L) (MehdiNezhadProblem74.cost L S)
        (S ∪ MehdiNezhadProblem74.downset L (S.inf Subtype.val))) ∧
    (Nonempty (MehdiNezhadProblem74.Vertex L) →
      gamma = sInf {n | ∃ S, MehdiNezhadProblem74.IsSeed L S ∧ n = MehdiNezhadProblem74.cost L S} ∧
      ∃ S, MehdiNezhadProblem74.IsSeed L S ∧
        mehdiIsNDominatingSet (MehdiNezhadProblem74.graph L) gamma
          (S ∪ MehdiNezhadProblem74.downset L (S.inf Subtype.val)))
