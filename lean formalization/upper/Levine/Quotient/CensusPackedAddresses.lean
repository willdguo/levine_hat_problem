import Levine.Quotient.CensusPackedDefs

/-! Each ordinary quotient address has eleven bits. The masks below select
exactly the upper halves of the corresponding alternating blocks. -/

namespace Levine.SpaceCensus.Packed

open Anchor Quotient SpaceCensus
open scoped BigOperators Classical

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem address0 : ∀ a : Fin 32,
    (List.range 64).all (fun b => addressOK 0 (64*a.val+b))=true := by decide

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem address1 : ∀ a : Fin 32,
    (List.range 64).all (fun b => addressOK 1 (64*a.val+b))=true := by decide

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem address2 : ∀ a : Fin 32,
    (List.range 64).all (fun b => addressOK 2 (64*a.val+b))=true := by decide

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem address3 : ∀ a : Fin 32,
    (List.range 64).all (fun b => addressOK 3 (64*a.val+b))=true := by decide

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem address4 : ∀ a : Fin 32,
    (List.range 64).all (fun b => addressOK 4 (64*a.val+b))=true := by decide

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem address5 : ∀ a : Fin 32,
    (List.range 64).all (fun b => addressOK 5 (64*a.val+b))=true := by decide

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem address6 : ∀ a : Fin 32,
    (List.range 64).all (fun b => addressOK 6 (64*a.val+b))=true := by decide

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem address7 : ∀ a : Fin 32,
    (List.range 64).all (fun b => addressOK 7 (64*a.val+b))=true := by decide

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem address8 : ∀ a : Fin 32,
    (List.range 64).all (fun b => addressOK 8 (64*a.val+b))=true := by decide

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem address9 : ∀ a : Fin 32,
    (List.range 64).all (fun b => addressOK 9 (64*a.val+b))=true := by decide

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem address10 : ∀ a : Fin 32,
    (List.range 64).all (fun b => addressOK 10 (64*a.val+b))=true := by decide

private theorem addressTiles (j : Fin 11) : ∀ a : Fin 32,
    (List.range 64).all (fun b => addressOK j (64*a.val+b))=true := by
  fin_cases j
  · exact address0
  · exact address1
  · exact address2
  · exact address3
  · exact address4
  · exact address5
  · exact address6
  · exact address7
  · exact address8
  · exact address9
  · exact address10

theorem address_ok (j : Fin 11) (w : Code) : addressOK j w.val = true := by
  have h := List.all_eq_true.mp (addressTiles j ⟨w.val/64,by have := w.isLt; omega⟩)
    (w.val%64) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  simpa only [show 64*(w.val/64)+w.val%64=w.val by omega] using h


end Levine.SpaceCensus.Packed
