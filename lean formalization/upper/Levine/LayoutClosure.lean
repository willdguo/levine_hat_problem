import Levine.PhysicalPrefixSearch

/-! At a closed edge the two incidences have already been used. Every
open edge must consequently occur in a remaining star that avoids all
closed edges. The test depends only on the closed edges and is shared
by every star-search prefix in the same chart. -/
namespace Levine.LayoutClosure

open Anchor CutSpace GraphReduction QuotientBridge SpaceCensus StarSearch LowStarSearch
open private erase_count update_used disjoint exhausted from Levine.GraphRankOneSearch
open private least_hit from Levine.LowStarSearch

def Supported (words : List ℕ) (c : ℕ) : Prop :=
  ∀ e : Fin 15, c.testBit e.val = false → ∃ w ∈ words, w &&& c = 0 ∧ w.testBit e.val = true

def Sound (words : List ℕ) (table : ℕ) : Prop :=
  ∀ c, c < 32768 → Supported words c → table.testBit c = true

def halt (table _ c : ℕ) (_ : List ℕ) := decide (c < 32768) && !table.testBit c

private theorem live {words xs : List ℕ} {table once c : ℕ} (safe : Sound words table)
    (fromWords : ∀ w∈xs, w∈words) (small : ∀ w∈xs, w<2^15)
    (counts : ∀ v<15, count xs v+used once c v=2) (chosen : List ℕ) :
    halt table once c chosen = false := by
  by_cases hc : c < 32768
  · have supported : Supported words c := by
      intro e openEdge
      have pos : 0 < count xs e.val := by
        have h := counts e.val e.isLt
        cases hbit : once.testBit e.val <;> simp_all [used,bit]
      obtain ⟨w,hw,hit,_⟩ := least_hit pos
      exact ⟨w,fromWords w hw,disjoint hw (small w hw) counts,hit⟩
    simp [halt,hc,safe c hc supported]
  · simp [halt,hc]

private theorem search (words : List ℕ) (tab : ℕ) (safe : Sound words tab)
    (family : ℕ → List ℕ) (accept : List ℕ → Bool) (fuel once closed last lower : ℕ)
    (chosen xs : List ℕ) (len : xs.length≤fuel) (fromWords : ∀ t∈xs,t∈words)
    (tags : ∀ m∈xs, ∀ v<15, m.testBit v=true → m &&& (2^v-1)=0 → m∈family v)
    (small : ∀ m∈xs, m<2^15) (nonzero : ∀ m∈xs, ∃ v<15, m.testBit v=true)
    (counts : ∀ v<15, count xs v+used once closed v=2)
    (floor : ∀ m∈xs,m.testBit last=true → lower≤m)
    (tested : PhysicalPrefixSearch.visit family (halt tab) accept fuel once closed last lower chosen=true) :
    ∃ ys, accept ys=true ∧ ys.Perm (xs++chosen) := by
  induction fuel generalizing once closed last lower chosen xs with
  | zero =>
    have empty : xs=[] := List.length_eq_zero_iff.mp (Nat.le_zero.mp len)
    exact ⟨chosen,by simpa only [PhysicalPrefixSearch.visit,live safe fromWords small counts chosen,Bool.false_or]
      using tested,by simp [empty]⟩
  | succ n ih =>
    have quiet := live safe fromWords small counts chosen
    by_cases full : closed=32767
    · have e : next closed=none := full ▸ (by decide : next 32767=none)
      have atFull : halt tab once 32767 chosen = false := full ▸ quiet
      exact ⟨chosen,by simpa only [PhysicalPrefixSearch.visit,full,atFull,Bool.false_eq_true,if_false,if_true] using tested,
        by simp [exhausted nonzero counts e]⟩
    · let v := pivot closed
      simp only [PhysicalPrefixSearch.visit,quiet,Bool.false_eq_true,if_false,if_neg full,Bool.and_eq_true,
        decide_eq_true_eq,Bool.not_eq_true'] at tested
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
        (fun a h => fromWords a (sub h)) (fun a h => tags a (sub h)) (fun a h => small a (sub h))
        (fun a h => nonzero a (sub h)) cnt (fun a h => minimal a (sub h)) checked
      exact ⟨ys,hy,perm.trans (List.perm_middle.trans ((List.perm_cons_erase hm).symm.append_right chosen))⟩

theorem physical {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v,i v≠j v)
    (words : List ℕ) (small : ∀ m∈words,m<2^15)
    (actual : ∀ a,∃ t∈words,∀ v : Fin 15,t.testBit v.val=(decide (a=i (numbered v)) != decide (a=j (numbered v))))
    (family : ℕ → List ℕ) (cover : ∀ m∈words,∀ v<15,m.testBit v=true → m &&& (2^v-1)=0 → m∈family v)
    (table : ℕ) (safe : Sound words table) (accept : List ℕ → Bool)
    (tested : PhysicalPrefixSearch.visit family (halt table) accept 30 0 0 15 0 []=true) :
    ∃ s,accept s=true ∧ (∀ t∈s,t∈words) ∧ Nonempty (LowStarChart.Pattern i j s) := by
  choose tag member reads using actual
  obtain ⟨hats,nd,yes,ends⟩ := StarSearch.order_physical_where i j distinct tag reads words
    (fun s => accept s=true) (fun a _ => member a) small (by
      intro xs len mem sz nz counts
      simpa using search words table safe family accept 30 0 0 15 0 [] xs len mem
        (fun t ht => cover t (mem t ht)) sz nz (fun v hv => by simpa [used,bit] using counts v hv)
        (by simp) tested)
  exact ⟨hats.map tag,yes,fun t ht => by
    obtain ⟨a,_,rfl⟩ := List.mem_map.mp ht
    exact member a,⟨⟨hats,tag,nd,rfl,reads,ends⟩⟩⟩

end Levine.LayoutClosure
