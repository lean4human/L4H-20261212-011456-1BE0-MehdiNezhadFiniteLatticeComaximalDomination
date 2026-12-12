-- trureturing-ref: 027b9c0f0a3d034a6e2cfb04f42b245a14203619
import Target
import D5.S3.Combinatorics.Graph.Domination.ComaximalLatticeDomination

open scoped Classical
open D5.S3.Combinatorics.Graph.Domination.ComaximalLatticeDomination

theorem wishpool_solution : wishpool_target_prop := by
  intro L instLattice instBoundedOrder instFinite hNonprime
  have hVertex : Nonempty (Vertex L) := by
    obtain ⟨I, hMaximal, x, y, hx, hy, hMeet⟩ := hNonprime
    refine ⟨⟨x, ?_, ?_⟩⟩
    · intro hxTop
      apply hy
      simpa [hxTop] using hMeet
    · intro hRadical
      change ∀ J : Order.Ideal L, J.IsMaximal → x ∈ J at hRadical
      exact hx (hRadical I hMaximal)
  obtain ⟨_, _, _, hAllSeeds, hMinimum⟩ := result (L := L)
  obtain ⟨hValue, S, hSeed, hOptimal⟩ := hMinimum hVertex
  have hCard := (hAllSeeds S hSeed).card_eq
  have hAttains := hOptimal.card_eq.trans hValue
  refine ⟨?_, ⟨S, hSeed, hCard.symm.trans hAttains, ⟨hOptimal.isDominating, hAttains⟩⟩⟩
  intro D hD
  calc
    _ = (graph L).dominationNumber := hValue.symm
    _ ≤ D.card := SimpleGraph.dominationNumber_le_of_isDominating _ D hD
