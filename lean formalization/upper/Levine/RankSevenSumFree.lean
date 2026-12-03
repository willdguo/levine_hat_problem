import Levine.RankSevenCaps

/-! A sum-free set meets a finite subgroup in at most half its elements.
For the nineteenth rank-seven quotient row the Fourier coefficients above
five form a sum-free set, and every nontrivial allowed coefficient is at
most seventeen. This bounds the whole spectrum on every annihilator of
order at most four. -/

namespace Levine.RankSeven.SumFree

open Anchor Quotient QuotientBridge SpaceCensus SpaceCensus.Packed Finset
open RankEight.Fourier
open scoped BigOperators Classical

theorem half {G : Type*} [AddGroup G] [Fintype G] [DecidableEq G] (A : Finset G)
    (free : ∀ x∈A,∀ y∈A,x+y∉A) : 2*A.card≤Fintype.card G := by
  classical
  rcases A.eq_empty_or_nonempty with empty|⟨x,hx⟩
  · simp [empty]
  let B := A.image (fun y=>x+y)
  have dis : Disjoint A B := Finset.disjoint_left.mpr (by
    rintro u hu hv
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hv
    exact free _ hx _ hy hu)
  have bound := (card_le_card (subset_univ (A∪B)))
  rw [card_union_of_disjoint dis,card_univ] at bound
  have eq : B.card=A.card := card_image_of_injective _ (add_right_injective x)
  omega

def excMask (l : List Code) := l.foldr (fun w a=>2^w.val ||| a) 0

theorem mask_mem (l : List Code) (w : Code) : (excMask l).testBit w.val=decide (w∈l) := by
  induction l with
  | nil => simp [excMask]
  | cons a t ih =>
    change (2^a.val ||| excMask t).testBit w.val=_
    rw [Nat.testBit_or,ih,Nat.testBit_two_pow]
    by_cases e:w=a
    · simp [e]
    · have ne : w.val≠a.val := fun h=>e (Fin.ext h)
      simp [e,ne,Ne.symm ne]

def unmarked : ℕ := fullMask ^^^ Caps.scope 0

theorem scope_ne (z : Q) (h : Ambient.syndrome (r:=7) z≠0) :
    unmarked.testBit (encoded z).val=true := by
  simp [unmarked,Nat.testBit_xor,Caps.scope_at,at_fullMask,h]

def limits (t : Walsh.Tables) (xs : List Code) :=
  ((unmarked &&& Caps.compare t 17)==unmarked) &&
  ((unmarked &&& (Caps.compare t 5 ||| excMask xs))==unmarked) &&
  xs.all (fun a=>xs.all (fun b=>!decide (wordXor a b∈xs)))

structure Bounds (f : Q→ℤ) (exceptional : Q→Prop) : Prop where
  zero : f 0≤12249
  ceiling : ∀ z,Ambient.syndrome (r:=7) z≠0 → f z≤17
  regular : ∀ z,Ambient.syndrome (r:=7) z≠0 → ¬exceptional z → f z≤5
  free : ∀ x,exceptional x → ∀ y,exceptional y → ¬exceptional (x+y)

theorem of_packed (t : Walsh.Tables) (xs : List Code) (ok : limits t xs=true)
    (origin : Walsh.readAt t 0≤12249) : Bounds (Walsh.readAt t) (fun z=>encoded z∈xs) := by
  obtain ⟨⟨large,ordinary⟩,sumFree⟩ := (show (_ ∧ _) ∧ _ from by simpa only [limits,Bool.and_eq_true] using ok)
  have lg := beq_iff_eq.mp large
  have sm := beq_iff_eq.mp ordinary
  refine ⟨origin,fun z hz=>?_,fun z hz outside=>?_,fun x hx y hy=>?_⟩
  · have h := congrArg (fun v:ℕ=>v.testBit (encoded z).val) lg
    simp only [Nat.testBit_and,scope_ne _ hz,Bool.true_and] at h
    exact (Caps.compare_at t 17 _ (by decide) (by decide)).mp h
  · have h := congrArg (fun v:ℕ=>v.testBit (encoded z).val) sm
    simp only [Nat.testBit_and,Nat.testBit_or,scope_ne _ hz,mask_mem,decide_eq_false outside,Bool.or_false,Bool.true_and] at h
    exact (Caps.compare_at t 5 _ (by decide) (by decide)).mp h
  · have h := List.all_eq_true.mp (List.all_eq_true.mp sumFree (encoded x) hx) (encoded y) hy
    have hx : wordXor (encoded x) (encoded y)=encoded (x+y) := by
      apply wordEquiv.injective
      change vector (wordXor _ _)=vector _
      rw [vector_xor,vector_encoded,vector_encoded,vector_encoded]
    intro present
    simp [hx,present] at h

theorem subgroup_bound (T : Submodule Bit Q) (cover : T⊔LinearMap.range (Ambient.formal 7)=⊤)
    (size : Fintype.card (orthogonal T)≤4) (f : Q→ℤ) (exc : Q→Prop) (h : Bounds f exc) :
    (∑ u : orthogonal T,f u.val)≤12288 := by
  classical
  let H := orthogonal T
  let U : Finset H := univ.erase 0
  let A := U.filter (fun u=>exc u.val)
  have sub : A⊆U := filter_subset _ _
  have hf : ∀ a∈A,∀ b∈A,a+b∉A := by
    intro a ha b hb bad
    exact h.free _ (mem_filter.mp ha).2 _ (mem_filter.mp hb).2 (mem_filter.mp bad).2
  have aCard := half A hf
  have unzero (u:H) (hu:u∈U) : Ambient.syndrome (r:=7) u.val≠0 := by
    intro same
    have v : u=0 := Ambient.syndrome_injective T cover (a₁:=u) (a₂:=0) (same.trans
      (show Ambient.syndrome (r:=7) (0:Q)=0 from rfl).symm)
    exact (mem_erase.mp hu).1 v
  have score (u:H) (hu:u∈U) : f u.val≤5+(if u∈A then 12 else 0) := by
    by_cases hm:u∈A
    · rw [if_pos hm]
      exact h.ceiling _ (unzero u hu)
    · have out : ¬exc u.val := fun y=>hm (mem_filter.mpr ⟨hu,y⟩)
      simpa only [if_neg hm,add_zero] using h.regular _ (unzero u hu) out
  have upper := sum_le_sum (s:=U) (fun u hu=>score u hu)
  have rest : (∑ u∈U,(if u∈A then (12:ℤ) else 0))=12*(A.card:ℤ) := by
    rw [←sum_filter]
    have eq : U.filter (fun u=>u∈A)=A := by ext u;simp [and_iff_right_of_imp (fun hu=>sub hu)]
    simp [eq,mul_comm]
  rw [sum_add_distrib,rest,sum_const,nsmul_eq_mul] at upper
  have root := sum_erase_add (univ : Finset H) (fun u=>f u.val) (mem_univ (0:H))
  change (∑ u∈U,f u.val)+f 0=∑ u:H,f u.val at root
  have count : U.card+1=Fintype.card H := by
    rw [←card_univ]; exact card_erase_add_one (mem_univ (0:H))
  have constant := h.zero
  change Fintype.card H≤4 at size
  have result : (∑ u:H,f u.val)≤12288 := by omega
  have move (a b : Fintype H) (h : (∑ u∈@univ H a,f u.val)≤12288) :
      (∑ u∈@univ H b,f u.val)≤12288 := by cases Subsingleton.elim a b;exact h
  exact move _ _ result

end Levine.RankSeven.SumFree
