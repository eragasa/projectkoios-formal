import ProjectKoios.Numerics.Pareto.MemoryUse

open ProjectKoios.Numerics.Pareto ProjectKoios.Numerics.Resources

private def slots (q p r : ℕ) : CoverSlot → ℕ
  | .pending => q
  | .workerScratch => p
  | .certificate => r

private def profile : MemoryProfile CoverSlot := coverMemoryProfile 10 3 20 2

-- An observation charges shared storage once. An empty trace has no charged observation.
example : profile.peakUnits [] = 0 ∧ profile.peakUnits [slots 0 0 0] = 10 := by decide

-- Equal per-class maxima, but different overlap of lifetimes and therefore different peaks.
example : profile.peakUnits [slots 8 0 0, slots 0 1 0, slots 0 0 7] = 34 ∧
    profile.peakUnits [slots 8 1 7] = 68 := by decide

-- Same allocated worker count and buffer count; a larger pending queue costs more.
example : profile.peakUnits [slots 1 1 0] = 33 ∧
    profile.peakUnits [slots 8 1 0] = 54 := by decide

-- Two possible strategy contracts, with no reliance on specific numeric snapshots.
example (seq par : List (CoverSlot → ℕ))
    (hseqQ : ∀ s ∈ seq, s .pending ≤ 2) (hseqP : ∀ s ∈ seq, s .workerScratch ≤ 1)
    (hseqR : ∀ s ∈ seq, s .certificate ≤ 4)
    (hparQ : ∀ s ∈ par, s .pending ≤ 1) (hparP : ∀ s ∈ par, s .workerScratch ≤ 2)
    (hparR : ∀ s ∈ par, s .certificate ≤ 1) :
    profile.peakUnits seq ≤ 44 ∧ profile.peakUnits par ≤ 55 :=
  ⟨peakUnits_le_of_cover_limits 10 3 20 2 seq 2 1 4 hseqQ hseqP hseqR,
   peakUnits_le_of_cover_limits 10 3 20 2 par 1 2 1 hparQ hparP hparR⟩

-- No number derived solely from one live worker is a uniform total cap.
example : ¬ ∃ bound, ∀ trace : List (CoverSlot → ℕ),
    (∀ s ∈ trace, s .workerScratch ≤ 1) → profile.peakUnits trace ≤ bound :=
  no_peak_cap_from_worker_limit 10 3 20 2 1 (by decide)
