-- trureturing-ref: 127a4c4469f9961df7d842b65d95551a569210a7
import Target
import D5.S3.Combinatorics.SpectralGraph.ClosedNeighborhoodCorona.NormalizedLaplacian

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro V V' W _ _ _ _ _ _ G₁ G₂ H _ _ _ d₁ d₂ hG₁ hG₂ hχ
  exact ClosedNeighborhoodCorona.normalized_laplacian_charpoly_corona G₁ G₂ H hG₁ hG₂ hχ
