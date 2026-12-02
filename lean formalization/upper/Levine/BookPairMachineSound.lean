import Levine.BookPairFastWindow
import Levine.BookPairCoreMachine

/-! The compact reader computes the same endpoint widths, the same Walsh
columns, and the same price as the physical upper-bound theorem. Its
input coefficient vector is checked against the given diagram once. -/
namespace Levine.BookPair.Machine
open PriceSearch
set_option maxRecDepth 8192
set_option maxHeartbeats 1800000

private theorem width_eq (D : Diagram) (ts : List Edge) :
    width D.count ts=PriceSearch.width D (ts.map numericEdge) := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp only [width,List.map_cons,PriceSearch.width,ih,numericEdge]

private theorem units_eq (m : ℕ) : units m=Block.unitCube m := by
  induction m with
  | zero => rfl
  | succ k ih => simp only [units,Block.unitCube,copy,Block.copy,ih]

private theorem spread_eq (z : ℤ) (k : ℕ) : spread z k=Block.spread z k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [spread,Block.spread,intCopy,Block.intCopy,ih]

private theorem column_eq (z : ℤ) (m j : ℕ) : column z m j=Block.signedColumn z m j := by
  induction m with
  | zero => rfl
  | succ k ih => simp only [column,Block.signedColumn,intCopy,Block.intCopy,spread_eq,ih]

private theorem extend_eq (n : ℕ) (v : ℤ) (k : ℕ) : extend n v k=Block.repeatCore n v k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [extend,Block.repeatCore,intCopy,Block.intCopy,ih]

private theorem sign_eq : ∀ (a : Fin 3) (u : Fin 8), maskSign a u=Block.stateSign a u := by decide +kernel

private theorem directed_eq (D : Diagram) (ts : List Edge) :
    directed (width D.count ts) D.axis ts=Block.columnEdges D (ts.map numericEdge) := by
  simp only [directed,Block.columnEdges,List.map_map,width_eq,sign_eq,column_eq]
  rfl

private theorem shiftedData_eq (D : Diagram) (base : ℤ) (ts : List Edge) (p : ℕ) :
    shiftedData D.count D.axis base ts p=Block.fastData D base (ts.map numericEdge) p := by
  dsimp only [shiftedData,Block.fastData]
  rw [directed_eq D ts,width_eq,units_eq,extend_eq]
  rfl

private theorem fold_eq (m x : ℕ) : foldResult m x=Block.foldResult m x := by
  induction m generalizing x with
  | zero => rfl
  | succ k ih => simp only [foldResult,Block.foldResult,ih]

private theorem bound_eq (m p : ℕ) (c r : ℤ) : bound m p c r=Block.fastTest m p c r := by
  simp only [bound,Block.fastTest,units_eq,fold_eq]
  rfl

private theorem ticket_eq (D : Diagram) (base : ℤ) (t : NumericTicket) :
    ticket D.count D.axis base t=Block.fastPasses D base (t.terms.map numericEdge) t.price t.ceiling := by
  simp only [ticket,Block.fastPasses,width_eq,shiftedData_eq,bound_eq,List.length_map]

private theorem batch_point (n : ℕ) (a : Fin 3) (base : ℤ) (L : PriceLedger) (step start count : ℕ)
    (ok : batch n a base L step start count=true) (i : Fin count) :
    window n a base L step (start+i.val)=true := by
  induction count with
  | zero => exact Fin.elim0 i
  | succ c ih =>
    obtain ⟨old,next⟩ := Bool.and_eq_true_iff.mp ok
    by_cases hi : i.val<c
    · exact ih old ⟨i.val,hi⟩
    · have eq : i.val=c := by omega
      rw [eq]
      exact next

/-- Every closed batch gives the advertised physical upper bounds on
its exact interval of tickets. -/
theorem window_of_batch (D : Diagram) (L : PriceLedger) (n : ℕ) (a : Fin 3) (base : ℤ)
    (hn : D.count=n) (ha : D.axis=a) (hb : base=Block.rawMatrix D.count D)
    (step start count : ℕ) (ok : batch n a base L step start count=true) (i : Fin count) :
    Arithmetic.window D L step (start+i.val)=true := by
  subst n a
  apply Arithmetic.window_of_fast D L _ _ base hb
  have single := batch_point D.count D.axis base L _ _ _ ok i
  change (List.range step).all
    (fun j => Block.fastPasses D base _ _ _)=true
  simpa only [window,ticket_eq,Arithmetic.fastWindow,PriceLedger.ticket,Arithmetic.wrap] using single

theorem units_block (m : ℕ) : units m=Block.unitCube m := units_eq m
theorem spread_block (z : ℤ) (m : ℕ) : spread z m=Block.spread z m := spread_eq z m
theorem extend_block (n : ℕ) (z : ℤ) (k : ℕ) : extend n z k=Block.repeatCore n z k := extend_eq n z k
theorem sign_block (a : Fin 3) (u : Fin 8) : maskSign a u=Block.stateSign a u := sign_eq a u
theorem fold_block (m x : ℕ) : foldResult m x=Block.foldResult m x := fold_eq m x

end Levine.BookPair.Machine
