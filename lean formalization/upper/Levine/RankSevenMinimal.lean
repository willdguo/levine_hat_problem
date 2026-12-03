import Levine.RankSevenStars
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! Every nonzero binary cut is the disjoint union of inclusion-minimal
cuts of the same space. Splitting the actual vertex stars in this way
gives a spanning multiset of minimal cuts that covers each physical
edge exactly twice, even when a vertex is an articulation point. -/

namespace Levine.RankSeven.Minimal

open Anchor CutSpace QuotientBridge GraphReduction Finset
open scoped Classical BigOperators

abbrev Cut := Point→Bit

def support (c : Cut) : Finset Point := univ.filter (fun v=>c v≠0)

theorem mem_support (c : Cut) (v : Point) : v∈support c ↔ c v≠0 := by
  simp only [support,mem_filter,mem_univ,true_and]

theorem support_injective : Function.Injective support := by
  intro c d eq
  funext v
  have iff : c v≠0 ↔ d v≠0 := by rw [←mem_support, ←mem_support, eq]
  exact (by decide : ∀ a b : Bit, (a≠0 ↔ b≠0)→a=b) _ _ iff

theorem support_zero : support 0=∅ := by ext v;simp [support]

theorem support_rest {c d : Cut} (sub : support d ⊆ support c) : support (c+d)=support c \ support d := by
  ext v
  simp only [mem_sdiff,mem_support,Pi.add_apply]
  have h := fun (hn : d v≠0)=>(mem_support c v).mp (sub ((mem_support d v).mpr hn))
  exact (by decide : ∀ a b : Bit,(b≠0→a≠0) → (a+b≠0 ↔ a≠0 ∧ ¬b≠0)) _ _ h

def IsMinimal (S : Submodule Bit Cut) (c : Cut) : Prop :=
  c∈S ∧ c≠0 ∧ ∀ d∈S,d≠0 → support d⊆support c → d=c

def visits (v : Point) (l : List Cut) : ℤ := (l.map (fun c=>indicator (bits c v))).sum

theorem split (S : Submodule Bit Cut) (c : Cut) (hc : c∈S) :
    ∃ l : List Cut, (∀ a∈l,IsMinimal S a) ∧ l.sum=c ∧
      ∀ v,visits v l=indicator (bits c v) := by
  suffices rec : ∀ n (c : Cut), (support c).card=n → c∈S →
      ∃ l : List Cut, (∀ a∈l,IsMinimal S a) ∧ l.sum=c ∧ ∀ v,visits v l=indicator (bits c v) from
    rec _ _ rfl hc
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro c size hc
    by_cases z:c=0
    · subst c;exact ⟨[],by simp,by simp,fun v=>by simp [visits,bits,indicator]⟩
    by_cases atom:IsMinimal S c
    · exact ⟨[c],by simpa using atom,by simp,fun v=>by simp [visits]⟩
    obtain ⟨d,hd,nd,sub,ne⟩ : ∃ d∈S, d≠0 ∧ support d⊆support c ∧ d≠c := by
      by_contra! all;exact atom ⟨hc,z,all⟩
    let e := c+d
    have nonempty : (support d).Nonempty := nonempty_iff_ne_empty.mpr (fun he=>nd (support_injective (he.trans support_zero.symm)))
    have dl : (support d).card<n := by
      rw [←size]; exact card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨sub,fun h=>ne (support_injective h)⟩)
    have el : (support e).card<n := by
      change (support (c+d)).card<n
      rw [support_rest sub,card_sdiff_of_subset sub,←size]
      have hp := card_pos.mpr nonempty
      have hl := card_le_card sub
      omega
    obtain ⟨a,amin,asum,ac⟩ := ih _ dl d rfl hd
    obtain ⟨b,bmin,bsum,bc⟩ := ih _ el e rfl (S.add_mem hc hd)
    refine ⟨a++b,fun q hq=>?_,?_,fun v=>?_⟩
    · rcases List.mem_append.mp hq with left|right
      · exact amin _ left
      · exact bmin _ right
    · rw [List.sum_append,asum,bsum]
      funext v
      exact (by decide : ∀ b c : Bit,b+(c+b)=c) _ _
    · change ((a++b).map (fun s=>indicator (bits s v))).sum=_
      rw [List.map_append,List.sum_append,show (a.map (fun s=>indicator (bits s v))).sum=_
        from ac v,show (b.map (fun s=>indicator (bits s v))).sum=_ from bc v]
      have h := fun (hn:d v≠0)=>(mem_support c v).mp (sub ((mem_support d v).mpr hn))
      exact (by decide : ∀ b c : Bit,(b≠0→c≠0) →
        indicator (decide (b≠0))+indicator (decide (c+b≠0))=indicator (decide (c≠0))) _ _ h

theorem physical_cover {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v) :
    let S := LinearMap.range (cutMap i j)
    ∃ l : List Cut, (∀ a∈l,IsMinimal S a) ∧
      (∀ v,visits v l=2) ∧ Submodule.span Bit {a | a∈l}=S := by
  let S := LinearMap.range (cutMap i j)
  choose bags good sum visits_eq using fun k:Fin n=>split S (star i j k) (LinearMap.mem_range_self _ _)
  let l := (List.ofFn bags).flatten
  have inside (a : Cut) : a∈l ↔ ∃ k,a∈bags k := by
    simp only [l,List.mem_flatten,List.mem_ofFn]
    constructor
    · rintro ⟨b,⟨k,rfl⟩,ha⟩; exact ⟨k,ha⟩
    · rintro ⟨k,ha⟩;exact ⟨_,⟨k,rfl⟩,ha⟩
  have ok (a : Cut) (ha : a∈l) : IsMinimal S a := by
    obtain ⟨k,hk⟩ := (inside _).mp ha;exact good _ _ hk
  refine ⟨l,ok,fun v=>?_,le_antisymm (Submodule.span_le.mpr (fun a ha=>(ok a ha).1)) ?_⟩
  · have flatten (xs : List (List Cut)) : visits v xs.flatten=(xs.map (visits v)).sum := by
      induction xs with
      | nil => rfl
      | cons a t ih =>
        simp only [List.flatten_cons,List.map_cons,List.sum_cons,←ih]
        simp only [visits,List.map_append,List.sum_append]
    rw [show visits v l=((List.ofFn bags).map (visits v)).sum from flatten _,List.map_ofFn,List.sum_ofFn]
    simp only [Function.comp_apply,visits_eq]
    simpa only [weightOn,sum_singleton,star,card_singleton,Nat.cast_one,mul_one] using
      star_handshake i j distinct {v}
  · change LinearMap.range (cutMap i j)≤_
    rw [range_vertices]
    apply Submodule.span_le.mpr
    rintro _ ⟨k,rfl⟩
    change star i j k∈_
    rw [←sum k]
    apply list_sum_mem
    intro a ha
    exact Submodule.subset_span ((inside a).mpr ⟨k,ha⟩)

end Levine.RankSeven.Minimal
