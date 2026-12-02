import Levine.FourSeedPhysical

namespace Levine.FourSeed
open Anchor CutSpace QuotientBridge

/-- The direct finite search keeps all valid names for each arrangement of four pairs. -/
def assignments (J : ℕ) := (List.range 40320).filter (fun k => valid k && compatible J (summary k))

theorem physical_assignment {n : ℕ} {i j : Point → Fin n} (nonloop : ∀ v,i v≠j v)
    {E : Submodule Bit (Point → Bit)} (cut : LinearMap.range (cutMap i j)≤E)
    {seed : Seed → Point} {slot : Nonzero → Point} {J : ℕ} (cols : ColumnRelations E seed slot J) :
    physicalCode i j seed∈assignments J := by
  apply List.mem_filter.mpr
  exact ⟨List.mem_range.mpr (normalized_lt _),Bool.and_eq_true_iff.mpr
    ⟨normalized_valid _ _ nonloop _,compatible_of_words (two_of_column nonloop cut cols)⟩⟩

theorem exists_circuit_of_kernel_ne {k : ℕ} (ne : kernel k≠1) :
    ∃ u : Nonzero,(kernel k).testBit (u.val+1)=true := by
  by_contra! none
  apply ne
  apply Nat.eq_of_testBit_eq
  intro a
  by_cases zero : a=0
  · rw [zero]
    have hz := kernel_read k 0
    simpa [word,combine] using hz
  · rw [Nat.testBit_lt_two_pow (Nat.one_lt_two_pow (by omega : a≠0))]
    by_cases small : a<16
    · let u : Nonzero := ⟨a-1,by omega⟩
      have eq : u.val+1=a := by dsimp [u]; omega
      have e := none u
      simpa [eq] using e
    · have hk : kernel k<2^16 := mask_bound _
      exact Nat.testBit_lt_two_pow (hk.trans_le (Nat.pow_le_pow_right (by decide) (by omega)))

/-- A graph cannot realize a column chart for which the finite assignment list is empty. -/
theorem impossible_empty {n : ℕ} {i j : Point → Fin n} (nonloop : ∀ v,i v≠j v)
    {E : Submodule Bit (Point → Bit)} (cut : LinearMap.range (cutMap i j)≤E)
    {seed : Seed → Point} {slot : Nonzero → Point} {J : ℕ} (cols : ColumnRelations E seed slot J)
    (absent : assignments J=[]) : False := by
  have h := physical_assignment nonloop cut cols
  simp [absent] at h

/-- If no compatible assignment has independent seed columns, some nonzero
combination from the computed seed kernel vanishes on every physical coloring. -/
theorem forced_of_assignments {n : ℕ} {i j : Point → Fin n} (nonloop : ∀ v,i v≠j v)
    {E : Submodule Bit (Point → Bit)} (cut : LinearMap.range (cutMap i j)≤E)
    {seed : Seed → Point} {slot : Nonzero → Point} {J : ℕ} (cols : ColumnRelations E seed slot J)
    (forced : ∀ k∈assignments J,kernel k≠1) :
    ∃ k∈assignments J,∃ u∈circuits (kernel k),Circuit i j seed (u.val+1) := by
  let k := physicalCode i j seed
  have mem : k∈assignments J := physical_assignment nonloop cut cols
  obtain ⟨u,bit⟩ := exists_circuit_of_kernel_ne (forced k mem)
  refine ⟨k,mem,u,List.mem_filter.mpr ⟨by simp,bit⟩,?_⟩
  exact (kernel_exact i j seed ⟨u.val+1,by omega⟩).mp bit

end Levine.FourSeed
