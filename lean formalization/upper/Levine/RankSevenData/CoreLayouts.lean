import Levine.RankSevenFastStars
import Levine.LowSignedMachine

/-! The order of the stars fixes an unordered pair on every marked slot. The
ordered physical endpoints choose one of its two orientations. The labels of
all vertices extend to the original hat space through a single embedding. -/

namespace Levine.RankSeven.Cores

open Anchor CutSpace GraphReduction QuotientBridge LowSigned
open scoped Classical

/-- All three checks refer to the explicitly stored ordered list of stars. -/
def Reads (L : Layout) (stars : List ℕ) := L.count=stars.length ∧ ∀ s : Fin 15,
  let a:=L.hat L.first s
  let b:=L.hat L.second s
  a≠b ∧ (stars[a.val]?.getD 0).testBit s.val=true ∧ (stars[b.val]?.getD 0).testBit s.val=true

instance (L : Layout) (stars : List ℕ) : Decidable (Reads L stars) := by unfold Reads;infer_instance

def Matches {n : ℕ} (L : Layout) (loc : Fin 15→Point) (i j : Point→Fin n)
    (e : Fin L.count ↪ Fin n) (o : Fin 15→Bool) := ∀ s : Fin 15,
  let a:=e (L.hat L.first s)
  let b:=e (L.hat L.second s)
  (i (loc s),j (loc s))=if o s then (b,a) else (a,b)

theorem physical_matches {n : ℕ} (i j : Point→Fin n) (loc : Fin 15→Point) (hats : List (Fin n))
    (nd : hats.Nodup) (L : Layout)
    (ok : Reads L (hats.map (fun k=>tagAt loc (cutMap i j (vertex k))))) :
    ∃ (e : Fin L.count ↪ Fin n) (o : Fin 15→Bool), Matches L loc i j e o := by
  let tag h:=tagAt loc (cutMap i j (vertex h))
  have len : L.count=hats.length := by simpa only [List.length_map] using ok.1
  let idx (a : Fin L.count) : Fin hats.length := ⟨a.val,len ▸ a.isLt⟩
  let e : Fin L.count ↪ Fin n := ⟨fun a=>hats.get (idx a),fun a b h=>Fin.ext (congrArg (fun i : Fin hats.length=>i.val) (nd.get_inj_iff.mp h))⟩
  have get (a : Fin L.count) : ((hats.map tag)[a.val]?.getD 0)=tag (e a) := by
    have small : a.val<hats.length := by rw [←len];exact a.isLt
    rw [List.getElem?_map,List.getElem?_eq_getElem small]
    rfl
  have incident (s : Fin 15) (a : Fin L.count) (bit : ((hats.map tag)[a.val]?.getD 0).testBit s.val=true) :
      e a=i (loc s) ∨ e a=j (loc s) := by
    rw [get] at bit
    change (tagAt loc (cutMap i j (vertex (e a)))).testBit s.val=true at bit
    rw [at_vertex] at bit
    by_contra! neg
    simp [neg.1,neg.2] at bit
  let o (s : Fin 15) := decide (e (L.hat L.first s)≠i (loc s))
  refine ⟨e,o,fun s=>?_⟩
  obtain ⟨different,h1,h2⟩ := ok.2 s
  have ne := e.injective.ne different
  rcases incident s _ h1 with h|h <;> rcases incident s _ h2 with k|k
  · exact (ne (h.trans k.symm)).elim
  · simp [o,h,k]
  · have no := ne.trans_eq k
    rw [show o s=true from decide_eq_true no]
    exact Prod.ext k.symm h.symm
  · exact (ne (h.trans k.symm)).elim

end Levine.RankSeven.Cores
