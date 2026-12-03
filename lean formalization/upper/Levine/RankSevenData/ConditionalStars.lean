import Levine.RankSevenData.MarkedCycles
import Levine.LowStarSearch

/-! A known list of annihilator frequencies excludes every chart word
of odd parity on one of them. A known marked graph also restricts each
single-hat word to either a marked vertex star or zero. The remaining
fifteen-slot stars still include every physical realization. -/

namespace Levine.RankSeven.ConditionalStars

open Anchor CutSpace Quotient QuotientBridge GraphReduction RankEight.Fourier SpaceCensus Finset
open scoped BigOperators Classical

private def choices (allowed : List ℕ) : ℕ→List (List ℕ)
  | 0 => [[]]
  | n+1 => []::allowed.flatMap (fun a=>(choices allowed n).map (a::·))

private theorem available (allowed xs : List ℕ) (n : ℕ) (len : xs.length≤n)
    (h : ∀ a∈xs,a∈allowed) : xs∈choices allowed n := by
  induction n generalizing xs with
  | zero => have e : xs=[] := List.length_eq_zero_iff.mp (by omega);simp [e,choices]
  | succ n ih =>
    cases xs with
    | nil => simp [choices]
    | cons a l =>
      apply List.mem_cons_of_mem
      apply List.mem_flatMap.mpr
      exact ⟨a,h _ (by simp),List.mem_map.mpr ⟨l,ih _ (by simpa using len)
        (fun z hz=>h z (by simp [hz])),rfl⟩⟩

theorem hit {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v) (loc : Fin 15→Point)
    (allowed : List ℕ) (family : ℕ→List ℕ) (accept : List ℕ→Bool)
    (mem : ∀ a,Cores.tagAt loc (cutMap i j (vertex a))∈allowed)
    (small : ∀ z∈allowed,z<2^15)
    (buckets : ∀ z∈allowed,∀ v<15,z.testBit v=true → z &&& (2^v-1)=0 → z∈family v)
    (checked : LowStarSearch.visit family accept 30 0 0 15 0 []=true) :
    ∃ hats : List (Fin n),hats.Nodup ∧
      accept (hats.map (fun a=>Cores.tagAt loc (cutMap i j (vertex a))))=true ∧
      ∀ s,i (loc s)∈hats ∧ j (loc s)∈hats := by
  let tag (a : Fin n):=Cores.tagAt loc (cutMap i j (vertex a))
  let L (v : Point):=loc (numbered.symm v)
  let roster:=(choices allowed 30).filter accept
  have completed (xs : List ℕ) (len : xs.length≤30) (legal : ∀ z∈xs,z∈allowed)
      (bounded : ∀ z∈xs,z<2^15) (nonzero : ∀ z∈xs,∃ v<15,z.testBit v=true)
      (counts : ∀ v<15,StarSearch.count xs v=2) : ∃ ys∈roster,ys.Perm xs := by
    obtain ⟨ys,yes,perm⟩ := LowStarSearch.complete family accept checked xs len
      (fun z hz=>buckets z (legal z hz)) bounded nonzero counts
    exact ⟨ys,List.mem_filter.mpr ⟨available allowed ys 30 (perm.length_eq ▸ len)
      (fun z hz=>legal z (perm.mem_iff.mp hz)),yes⟩,perm⟩
  have bit (a s) : (tag a).testBit (s : Fin 15).val=
      (decide (a=(i ∘ L) (numbered s)) != decide (a=(j ∘ L) (numbered s))) := by
    simpa only [tag,L,Function.comp_apply,Equiv.symm_apply_apply] using Cores.at_vertex i j loc a s
  obtain ⟨hats,nd,inside,ends⟩:=StarSearch.order_physical (i ∘ L) (j ∘ L) (fun _=>distinct _)
    tag bit allowed roster (fun a _=>mem a) small completed
  exact ⟨hats,nd,(List.mem_filter.mp inside).2,fun s=>by simpa [L] using ends (numbered s)⟩

theorem eligible {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (loc full : Fin 15→Point) (hats : List (Fin n)) (ends : ∀ s,d.first (loc s)∈hats ∧ d.second (loc s)∈hats)
    (zs : List Code) (known : ∀ v∈zs,vector v∈orthogonal (Frozen.physical d k))
    (allowed : List ℕ) (test : ∀ x : Q, (∀ v∈zs,pairing (vector v) x=0) →
      (Cores.tagAt loc (Ambient.packed 7 k.val x)=0 ∨
       Cores.tagAt loc (Ambient.packed 7 k.val x)∈hats.map (fun a=>Cores.tagAt loc (cutMap d.first d.second (vertex a)))) →
       Cores.tagAt full (Ambient.packed 7 k.val x)∈allowed) :
    ∀ a,Cores.tagAt full (cutMap d.first d.second (vertex a))∈allowed := by
  intro a
  let c:=cutMap d.first d.second (vertex a)
  have inQ : coordinates c∈decode (Archive.basis 7 k.val) := image ▸ LinearMap.mem_range_self _ _
  obtain ⟨x,hx⟩:=(Ambient.packed_range (r:=7) (k:=k.val) c).mpr inQ
  have belongs : x∈Frozen.physical d k := ⟨vertex a,hx.symm⟩
  suffices h : Cores.tagAt full (Ambient.packed 7 k.val x)∈allowed by simpa only [hx] using h
  apply test x (fun v hv=>((mem_orthogonal _ _).mp (known v hv)) _ belongs)
  rw [hx]
  by_cases ha:a∈hats
  · exact Or.inr (List.mem_map_of_mem ha)
  · apply Or.inl
    have cz : (fun s=>(c (loc s)))=(0:Cube 15) := by
      funext s
      have hl : a≠d.first (loc s) := fun e=>ha (e ▸ (ends s).1)
      have hr : a≠d.second (loc s) := fun e=>ha (e ▸ (ends s).2)
      simp [c,star_value,hl,hr]
    rw [Cores.tagAt,cz]
    simp [encode]

end Levine.RankSeven.ConditionalStars
