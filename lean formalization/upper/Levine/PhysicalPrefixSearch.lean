import Levine.PhysicalStarPatterns

/-! A double-cover search can stop before all hats have been chosen.
Every genuine intercepted branch retains the chosen stars and all
remaining stars. At every closed edge the two incidences have already
been used, so a remaining star vanishes there. -/
namespace Levine.PhysicalPrefixSearch
open Anchor CutSpace GraphReduction QuotientBridge SpaceCensus StarSearch LowStarSearch PhysicalStarPatterns
open private erase_count hit_of_count update_used disjoint exhausted from Levine.GraphRankOneSearch
open private least_hit from Levine.LowStarSearch
open private mask_small physical_tag from Levine.CensusStars

def Intercepted (halt : ℕ → ℕ → List ℕ → Bool) (s : List ℕ) :=
  ∃ once closed remaining chosen, halt once closed chosen=true ∧ s=remaining++chosen ∧
    ∀ m∈remaining, m &&& closed=0

def visit (family : ℕ → List ℕ) (halt : ℕ → ℕ → List ℕ → Bool) (accept : List ℕ → Bool) :
    ℕ → ℕ → ℕ → ℕ → ℕ → List ℕ → Bool
  | 0, once, closed, _, _, chosen => halt once closed chosen || accept chosen
  | n+1, once, closed, last, lower, chosen =>
    if halt once closed chosen then true else if closed=32767 then accept chosen else
      let v := pivot closed
      decide (v<15) && !closed.testBit v && decide ((closed &&& (2^v-1))=2^v-1) && (family v).all fun m =>
        if (m &&& closed)==0 && (v != last || decide (lower≤m)) then
          visit family halt accept n (once ^^^ m) (closed ||| (once &&& m)) v m (m::chosen)
        else true

theorem sound (family : ℕ → List ℕ) (halt : ℕ → ℕ → List ℕ → Bool) (accept : List ℕ → Bool) (fuel once closed last lower : ℕ)
    (chosen xs : List ℕ) (len : xs.length≤fuel)
    (tags : ∀ m∈xs, ∀ v<15, m.testBit v=true → m &&& (2^v-1)=0 → m∈family v)
    (small : ∀ m∈xs, m<2^15) (nonzero : ∀ m∈xs, ∃ v<15, m.testBit v=true)
    (counts : ∀ v<15, count xs v+used once closed v=2)
    (floor : ∀ m∈xs,m.testBit last=true → lower≤m)
    (tested : visit family halt accept fuel once closed last lower chosen=true) :
    ∃ ys, (accept ys=true ∨ Intercepted halt ys) ∧ ys.Perm (xs++chosen) := by
  induction fuel generalizing once closed last lower chosen xs with
  | zero =>
    have empty : xs=[] := List.length_eq_zero_iff.mp (Nat.le_zero.mp len)
    change (halt once closed chosen || accept chosen)=true at tested
    simp only [Bool.or_eq_true] at tested
    rcases tested with stop|done
    · exact ⟨chosen,Or.inr ⟨once,closed,[],chosen,stop,rfl,by simp⟩,by simp [empty]⟩
    · exact ⟨chosen,Or.inl done,by simp [empty]⟩
  | succ n ih =>
    cases stopping : halt once closed chosen with
    | true =>
      exact ⟨xs++chosen,Or.inr ⟨once,closed,xs,chosen,stopping,rfl,
        fun m hm => disjoint hm (small m hm) counts⟩,List.Perm.refl _⟩
    | false =>
      by_cases full : closed=32767
      · have e : next closed=none := full ▸ (by decide : next 32767=none)
        have quiet : halt once 32767 chosen=false := full ▸ stopping
        exact ⟨chosen,Or.inl (by simpa only [visit,full,quiet,Bool.false_eq_true,if_false,if_true] using tested),
          by simp [exhausted nonzero counts e]⟩
      · let v := pivot closed
        simp only [visit,stopping,Bool.false_eq_true,if_false,if_neg full,Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true'] at tested
        have range : v<15 := tested.1.1.1
        have openSlot : closed.testBit v=false := tested.1.1.2
        have prefixBits : closed &&& (2^v-1)=2^v-1 := tested.1.2
        have pos : 0<count xs v := by
          have h := counts v range
          cases hbit : once.testBit v <;> simp_all [used,bit]
        obtain ⟨m,hm,hit,minimal⟩ := least_hit pos
        have fits := disjoint hm (small m hm) counts
        have early : m &&& (2^v-1)=0 := by
          calc
            m &&& (2^v-1) = m &&& (closed &&& (2^v-1)) := congrArg (fun z => m &&& z) prefixBits.symm
            _ = (m &&& closed) &&& (2^v-1) := (Nat.and_assoc ..).symm
            _ = 0 := by simp [fits]
        have ord : (v != last || decide (lower≤m))=true := by
          by_cases same : v=last
          · simp [same,floor m hm (same ▸ hit)]
          · simp [bne_iff_ne,same]
        have checked := List.all_eq_true.mp tested.2 m (tags m hm v range hit early)
        have branch : ((m &&& closed)==0)=true ∧ (v != last || decide (lower≤m))=true :=
          ⟨by simp [fits],ord⟩
        rw [if_pos branch] at checked
        have sub {a : ℕ} (h : a∈xs.erase m) : a∈xs := List.mem_of_mem_erase h
        have cnt (w : ℕ) (hw : w<15) :
            count (xs.erase m) w+used (once ^^^ m) (closed ||| (once &&& m)) w=2 := by
          rw [update_used _ _ _ _ fits]
          have h := counts w hw
          rw [erase_count hm] at h
          omega
        have length := List.length_erase_add_one hm
        obtain ⟨ys,hy,perm⟩ := ih _ _ _ _ _ (xs.erase m) (by omega)
          (fun a h => tags a (sub h)) (fun a h => small a (sub h))
          (fun a h => nonzero a (sub h)) cnt (fun a h => minimal a (sub h)) checked
        exact ⟨ys,hy,perm.trans (List.perm_middle.trans ((List.perm_cons_erase hm).symm.append_right chosen))⟩

theorem complete (family : ℕ → List ℕ) (halt : ℕ → ℕ → List ℕ → Bool) (accept : List ℕ → Bool)
    (tested : visit family halt accept 30 0 0 15 0 []=true) (xs : List ℕ) (len : xs.length≤30)
    (tags : ∀ m∈xs, ∀ v<15, m.testBit v=true → m &&& (2^v-1)=0 → m∈family v)
    (small : ∀ m∈xs, m<2^15) (nonzero : ∀ m∈xs, ∃ v<15, m.testBit v=true)
    (counts : ∀ v<15, count xs v=2) :
    ∃ ys, (accept ys=true ∨ Intercepted halt ys) ∧ ys.Perm xs := by
  simpa using sound family halt accept 30 0 0 15 0 [] xs len tags small nonzero
    (fun v hv => by simpa [used,bit] using counts v hv) (by simp) tested

/-- After putting the actual physical hats in search order, a high-rule
argument can use either the complete leaf or the intercepted prefix. -/
theorem physical {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v,i v≠j v)
    (words : List ℕ) (small : ∀ m∈words,m<2^15)
    (actual : ∀ a,∃ t∈words,∀ v : Fin 15,t.testBit v.val=(decide (a=i (numbered v)) != decide (a=j (numbered v))))
    (family : ℕ → List ℕ) (cover : ∀ m∈words,∀ v<15,m.testBit v=true → m &&& (2^v-1)=0 → m∈family v)
    (halt : ℕ → ℕ → List ℕ → Bool) (accept : List ℕ → Bool) (tested : visit family halt accept 30 0 0 15 0 []=true) :
    ∃ s,(accept s=true ∨ Intercepted halt s) ∧ (∀ t∈s,t∈words) ∧ Nonempty (LowStarChart.Pattern i j s) := by
  choose tag member reads using actual
  obtain ⟨hats,nd,yes,ends⟩ := StarSearch.order_physical_where i j distinct tag reads words
    (fun s => accept s=true ∨ Intercepted halt s) (fun a _ => member a) small (by
      intro xs len mem sz nz counts
      exact complete family halt accept tested xs len (fun t ht => cover t (mem t ht)) sz nz counts)
  exact ⟨hats.map tag,yes,fun t ht => by
    obtain ⟨a,_,rfl⟩ := List.mem_map.mp ht
    exact member a,⟨⟨hats,tag,nd,rfl,reads,ends⟩⟩⟩

def permitted (words : List ℕ) (closed : ℕ) := words.filter (fun t => (t &&& closed)==0)

theorem bounds {n : ℕ} {i j : Point → Fin n} {s words : List ℕ}
    (pattern : LowStarChart.Pattern i j s) (member : ∀ t∈s,t∈words)
    {halt : ℕ → ℕ → List ℕ → Bool} (hit : Intercepted halt s) :
    ∃ once closed chosen, halt once closed chosen=true ∧
      spanOf chosen ≤ LinearMap.range (cutMap i j) ∧
      LinearMap.range (cutMap i j) ≤ spanOf chosen ⊔ spanOf (permitted words closed) := by
  obtain ⟨once,closed,remaining,chosen,stopped,eq,cleared⟩ := hit
  refine ⟨once,closed,chosen,stopped,?_,?_⟩ <;> rw [cut_span pattern,eq]
  · apply Submodule.span_mono
    rintro _ ⟨t,ht,rfl⟩
    exact ⟨t,List.mem_append_right _ ht,rfl⟩
  · apply Submodule.span_le.mpr
    rintro _ ⟨t,ht,rfl⟩
    rcases List.mem_append.mp ht with left|right
    · apply le_sup_right (b:=spanOf (permitted words closed))
      apply Submodule.subset_span
      exact ⟨t,List.mem_filter.mpr ⟨member t (eq.symm ▸ ht),beq_iff_eq.mpr (cleared t left)⟩,rfl⟩
    · apply le_sup_left (a:=spanOf chosen)
      exact Submodule.subset_span ⟨t,right,rfl⟩

theorem on_chart (b : Basis) {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v,i v≠j v)
    (image : LinearMap.range (projected i j)=decode b) (family : ℕ → List ℕ)
    (cover : ∀ m∈LowStarChart.candidates b,∀ e<15, m.testBit e=true → m &&& (2^e-1)=0 → m∈family e)
    (halt : ℕ → ℕ → List ℕ → Bool) (accept : List ℕ → Bool) (tested : visit family halt accept 30 0 0 15 0 []=true) :
    (∃ s,accept s=true ∧ Nonempty (LowStarChart.Pattern i j s)) ∨
      ∃ once closed chosen,halt once closed chosen=true ∧ spanOf chosen≤LinearMap.range (cutMap i j) ∧
        LinearMap.range (cutMap i j)≤spanOf chosen ⊔ spanOf (permitted (LowStarChart.candidates b) closed) := by
  obtain ⟨s,accepted,mem,⟨p⟩⟩ := physical i j distinct (LowStarChart.candidates b)
    (fun m hm => mask_small b ((LowStarChart.candidate_iff b m).mp hm)) (fun a => by
      obtain ⟨t,ht,h⟩ := physical_tag b i j a (image ▸ LinearMap.mem_range_self (projected i j) (vertex a))
      exact ⟨t,(LowStarChart.candidate_iff b t).mpr ht,h⟩) family cover halt accept tested
  rcases accepted with yes|early
  · exact Or.inl ⟨s,yes,⟨p⟩⟩
  · exact Or.inr (bounds p mem early)

end Levine.PhysicalPrefixSearch
