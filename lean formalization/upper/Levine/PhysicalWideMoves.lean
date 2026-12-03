import Levine.PhysicalUniformPatterns

/-! An orbit witness is a change of the four formal coordinates and
an injection of displayed vertices. The width of each vertex name
is chosen by the particular archive. Ambient hats do not enter it. -/
namespace Levine.PhysicalWideMoves
open Anchor CutSpace FiniteGame GraphRankOne LowUnsigned
open private word_bit from Levine.LowUnsignedTransport

def position (width packed ix : ℕ) := (packed >>> (width*ix))%2^width

def test (w : List (Fin 4)) (width packed : ℕ) (s t : List ℕ) : Bool :=
  let names := (List.range t.length).map (position width packed)
  names.all (fun j => j<s.length) && decide names.Nodup &&
    (List.finRange t.length).all (fun a => t.get a == maskWord w (s[position width packed a.val]?.getD 0))

def transport {w : List (Fin 4)} {width packed : ℕ} {s t : List ℕ}
    (checked : test w width packed s t=true) : Transport s t := by
  obtain ⟨ts,words⟩ := Bool.and_eq_true_iff.mp checked
  obtain ⟨bounded,distinct⟩ := Bool.and_eq_true_iff.mp ts
  let which (a : Fin t.length) := position width packed a.val
  have valid (a : Fin t.length) : which a<s.length := by
    exact of_decide_eq_true (List.all_eq_true.mp bounded _
      (List.mem_map_of_mem (List.mem_range.mpr a.isLt)))
  have list : List.ofFn which=(List.range t.length).map (position width packed) := by
    rw [List.ofFn_eq_map,←List.map_coe_finRange t.length,List.map_map]
    rfl
  have one : Function.Injective which :=
    List.nodup_ofFn.mp (list.symm ▸ of_decide_eq_true distinct)
  let e : Fin t.length ↪ Fin s.length := ⟨fun a => ⟨which a,valid a⟩,fun _ _ h => one (congrArg Fin.val h)⟩
  refine ⟨basisWord w,e,fun a v hv => ?_⟩
  have h := beq_iff_eq.mp (List.all_eq_true.mp words a (List.mem_finRange a))
  change t.get a=maskWord w (s[which a]?.getD 0) at h
  rw [List.getElem?_eq_getElem (valid a),Option.getD_some] at h
  rw [h,word_bit] at hv
  rw [←slot_word w v,Equiv.symm_apply_apply]
  exact hv

theorem excludes {bank : ℕ → LowSigned.Profile} (row : LowSigned.UniformPattern bank)
    {w : List (Fin 4)} {width packed : ℕ} {s : List ℕ} (ok : test w width packed s row.row.stars=true)
    {n : ℕ} {i j : Point → Fin n} (p : LowStarChart.Pattern i j s) (f : Word n → Four →ₗ[Bit] Bit) :
    ¬GraphRelabel.High i j f := by
  intro high
  obtain ⟨z,c,placed⟩ := normalize_of_transport (transport ok) row.row.layout row.incidence i j p.carries
  exact row.row.rejects z placed (c.selector f) (GraphRelabel.high_change c i j f high)

end Levine.PhysicalWideMoves
