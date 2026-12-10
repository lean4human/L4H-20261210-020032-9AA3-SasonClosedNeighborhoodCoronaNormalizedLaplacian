import Mathlib

open Matrix

/-- Keep the base graph and attach a copy of H to each closed neighborhood. -/
def SasonCorona.corona {V W : Type} (G : SimpleGraph V) (H : SimpleGraph W) :
    SimpleGraph (V ⊕ (V × W)) where
  Adj
    | .inl v, .inl u => G.Adj v u
    | .inl v, .inr (u, _) => v = u ∨ G.Adj v u
    | .inr (v, _), .inl u => u = v ∨ G.Adj u v
    | .inr (v, w), .inr (u, z) => v = u ∧ H.Adj w z
  symm := by
    constructor
    intro x y h
    cases x with
    | inl v =>
      cases y with
      | inl u => exact G.adj_symm h
      | inr u => exact h
    | inr v =>
      cases y with
      | inl u => exact h
      | inr u => exact ⟨h.1.symm, H.adj_symm h.2⟩
  loopless := by
    constructor
    intro x h
    cases x with
    | inl v => exact G.irrefl h
    | inr v => exact H.irrefl h.2

instance {V W : Type} (G : SimpleGraph V) (H : SimpleGraph W)
    [DecidableEq V] [DecidableRel G.Adj] [DecidableRel H.Adj] :
    DecidableRel (SasonCorona.corona G H).Adj :=
  fun
    | .inl v, .inl u => inferInstanceAs (Decidable (G.Adj v u))
    | .inl v, .inr (u, _) => inferInstanceAs (Decidable (v = u ∨ G.Adj v u))
    | .inr (v, _), .inl u => inferInstanceAs (Decidable (u = v ∨ G.Adj u v))
    | .inr (v, w), .inr (u, z) => inferInstanceAs (Decidable (v = u ∧ H.Adj w z))

noncomputable def SasonCorona.inverseSqrtDegree {V : Type} [Fintype V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (v : V) : ℝ :=
  if G.degree v = 0 then 0 else (Real.sqrt (G.degree v : ℝ))⁻¹

noncomputable def SasonCorona.degreeScale {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Matrix V V ℝ :=
  diagonal (SasonCorona.inverseSqrtDegree G)

/-- Normalized Laplacian with zero inverse square-root degree at isolated vertices. -/
noncomputable def SasonCorona.normalizedLaplacian {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Matrix V V ℝ :=
  SasonCorona.degreeScale G *
    (diagonal (fun v => (G.degree v : ℝ)) - G.adjMatrix ℝ) *
    SasonCorona.degreeScale G

/-- Sason, Krupnik, Hamud and Berman, Question 5.21. -/
def wishpool_target_prop : Prop :=
  ∀ (V V' W : Type) [Fintype V] [Fintype V'] [Fintype W]
    [DecidableEq V] [DecidableEq V'] [DecidableEq W]
    (G₁ : SimpleGraph V) (G₂ : SimpleGraph V') (H : SimpleGraph W)
    [DecidableRel G₁.Adj] [DecidableRel G₂.Adj] [DecidableRel H.Adj]
    (d₁ d₂ : ℕ),
    G₁.IsRegularOfDegree d₁ → G₂.IsRegularOfDegree d₂ →
    (G₁.adjMatrix ℝ).charpoly = (G₂.adjMatrix ℝ).charpoly →
    ((SasonCorona.normalizedLaplacian (SasonCorona.corona G₁ H)).charpoly =
      (SasonCorona.normalizedLaplacian (SasonCorona.corona G₂ H)).charpoly) ∧
    ((SasonCorona.normalizedLaplacian (SasonCorona.corona H G₁)).charpoly =
      (SasonCorona.normalizedLaplacian (SasonCorona.corona H G₂)).charpoly)
