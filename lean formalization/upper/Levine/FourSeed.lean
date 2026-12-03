import Levine.FourSeedSections
import Levine.FourSeedCatalog
import Levine.FourCutLifts

/-! For any quotient rank, one of the listed kernels is exactly the set of dependencies
among the four physical seed edges. Each dependency is tested on the unrestricted set
of ambient hat colorings. Every slot whose column belongs to the seed span must be
represented by a two-endpoint incidence vector. -/
namespace Levine.FourSeed
open Anchor CutSpace QuotientBridge

/-- The 139 distinct outcomes give exactly the same possible kernels as the direct
search through endpoint assignments. Every outcome comes with explicit endpoint names. -/
theorem candidate_iff_assignment {J K : ℕ} :
    K∈candidates J ↔ ∃ k∈assignments J,kernel k=K := by
  constructor
  · intro mem
    obtain ⟨s,hs,hj,eq⟩ := candidate_iff.mp mem
    obtain ⟨k,bound,ok,rfl⟩ := outcome_achievable hs
    exact ⟨k,List.mem_filter.mpr ⟨List.mem_range.mpr bound,Bool.and_eq_true_iff.mpr ⟨ok,hj⟩⟩,
      (cycles_summary k).symm.trans eq⟩
  · rintro ⟨k,member,rfl⟩
    obtain ⟨bound,both⟩ := List.mem_filter.mp member
    obtain ⟨ok,compatible⟩ := Bool.and_eq_true_iff.mp both
    exact candidate_iff.mpr ⟨summary k,outcome_covered (List.mem_range.mp bound) ok,compatible,cycles_summary _⟩

/-- The actual physical kernel is a member of the finite catalogue selected by the
column relations. Bit `h` of this kernel is equivalent to the indicated physical circuit. -/
theorem physical_kernel_mem {n : ℕ} {i j : Point → Fin n} (nonloop : ∀ v,i v≠j v)
    {E : Submodule Bit (Point → Bit)} (cut : LinearMap.range (cutMap i j)≤E)
    {seed : Seed → Point} {slot : Nonzero → Point} {J : ℕ} (cols : ColumnRelations E seed slot J) :
    kernel (physicalCode i j seed)∈candidates J := by
  exact candidate_iff_assignment.mpr ⟨_,physical_assignment nonloop cut cols,rfl⟩

theorem kernel_disjunction {n : ℕ} {i j : Point → Fin n} (nonloop : ∀ v,i v≠j v)
    {E : Submodule Bit (Point → Bit)} (cut : LinearMap.range (cutMap i j)≤E)
    {seed : Seed → Point} {slot : Nonzero → Point} {J : ℕ} (cols : ColumnRelations E seed slot J) :
    ∃ K∈candidates J,∀ h : Fin 16,K.testBit h.val=true ↔ Circuit i j seed h.val :=
  ⟨_,physical_kernel_mem nonloop cut cols,kernel_exact _ _ _⟩

/-- If the independent kernel is absent, a nonzero coefficient mask from a listed
kernel vanishes on the physical cut of every ambient coloring. -/
theorem forced_circuit {n : ℕ} {i j : Point → Fin n} (nonloop : ∀ v,i v≠j v)
    {E : Submodule Bit (Point → Bit)} (cut : LinearMap.range (cutMap i j)≤E)
    {seed : Seed → Point} {slot : Nonzero → Point} {J : ℕ} (cols : ColumnRelations E seed slot J)
    (forced : 1∉candidates J) : ∃ K∈candidates J,∃ u∈circuits K,Circuit i j seed (u.val+1) := by
  have hn : ∀ k∈assignments J,kernel k≠1 := fun k mem eq =>
    forced (candidate_iff_assignment.mpr ⟨k,mem,eq⟩)
  obtain ⟨k,mem,u,hu,hc⟩ := forced_of_assignments nonloop cut cols hn
  exact ⟨kernel k,candidate_iff_assignment.mpr ⟨k,mem,rfl⟩,u,hu,hc⟩

/-- The lifted row space from the quotient census contains the physical cut space
at every quotient rank. -/
theorem lifted_kernel_disjunction {n : ℕ} {i j : Point → Fin n} (nonloop : ∀ v,i v≠j v)
    {seed : Seed → Point} {slot : Nonzero → Point} {J : ℕ}
    (cols : ColumnRelations (LinearMap.range (cutMap i j) ⊔ LinearMap.range FourSubspaces.simplex) seed slot J) :
    ∃ K∈candidates J,∀ h : Fin 16,K.testBit h.val=true ↔ Circuit i j seed h.val :=
  kernel_disjunction nonloop le_sup_left cols

end Levine.FourSeed
