-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.Graph.Forts.BinaryDotProductGap

open D5.S3.Combinatorics.Graph.Forts
open D5.S3.Combinatorics.GeneralizedPetersen.ZeroForcingThreeFinite (IsFort finiteNeighbors)

theorem wishpool_solution : wishpool_target_prop := by
  classical
  obtain ⟨G, C, hForts, hCompatible, hGap⟩ := BinaryDotProductGap.strict_gap
  refine ⟨BinaryDotProductGap.Vertex, inferInstance, G, C, ?_, ?_, ?_⟩
  · intro F hF
    have hFort := hForts hF
    simp only [CompatibleCollections.forts, Finset.mem_filter, Finset.mem_univ, true_and,
      IsFort] at hFort
    refine ⟨hFort.1, ?_⟩
    intro x hx hUnique
    obtain ⟨y, hy, hEq⟩ := hUnique
    apply hFort.2 x hx
    refine Finset.card_eq_one.mpr ⟨y, ?_⟩
    ext z
    simp only [finiteNeighbors, Finset.mem_inter, Finset.mem_filter, Finset.mem_univ,
      true_and, Finset.mem_singleton]
    constructor
    · intro hz
      exact hEq z ⟨hz.2, hz.1⟩
    · rintro rfl
      exact ⟨hy.2, hy.1⟩
  · intro F₁ h₁ F₂ h₂ hne x hx₁ hx₂
    obtain ⟨F₃, h₃, hSub⟩ :=
      hCompatible.2 F₁ h₁ F₂ h₂ hne x (Finset.mem_inter.mpr ⟨hx₁, hx₂⟩)
    refine ⟨F₃, h₃, ?_⟩
    intro y hy
    obtain ⟨hyne, hyunion⟩ := Finset.mem_erase.mp (hSub hy)
    exact ⟨hyne, Finset.mem_union.mp hyunion⟩
  · intro A H hA hH
    apply hGap A H (fun i j hij => hA i j hij)
    intro F hF
    obtain ⟨x, hxH, hxF⟩ := hH F hF
    exact ⟨x, Finset.mem_inter.mpr ⟨hxH, hxF⟩⟩
