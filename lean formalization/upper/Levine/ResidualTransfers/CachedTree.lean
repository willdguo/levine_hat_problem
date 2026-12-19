import Batteries.Tactic.OpenPrivate
import Levine.BookPairProjectedCache
import Levine.BookPairPriceProgramCuts

/-! Normalize the slot and current hat count before looking up the
ranked choices. The same slot can occur at many search positions. -/
namespace Levine.BookPair.PriceSearch
open Program Projected.Cached
open private force_eq from Levine.BookPairProjectedCache

private def slot (u : Fin 8) (f : Fin 8 → Bool) :=
  force u.val fun i => f (Fin.ofNat 8 i)

private theorem slot_eq (u : Fin 8) (f : Fin 8 → Bool) :
    slot u f = f u := by
  simp only [slot,force_eq,Fin.ofNat,Nat.mod_eq_of_lt u.isLt,Fin.eta]

def PriceLedger.cachedCheck (L : PriceLedger) (data : Array Nat) (saved : SearchPosition → Bool) :
    Nat → Nat → List Edge → List (Fin 8) → Int → Bool
  | 0,_,_,todo,spent => decide (spent+L.rawTail todo≤target)
  | fuel+1,m,pre,todo,spent =>
    if spent+L.rawTail todo≤target then true else
      if saved ⟨fuel+1,m,pre,todo,spent⟩ then true else
        slot (L.rawNext pre) fun u =>
          force m fun n =>
            let rest := todo.erase u
            if u∈todo ∧ 0<n then
              scan (target-L.rawTail rest-spent) (fun a => (expansions L.count n a.term).all fun f =>
                let p := pre++[f.edge u]
                match L.rawCost p with
                | none => false
                | some z => L.cachedCheck data saved fuel f.count p rest z) (L.rawOrder data u)
            else false

theorem PriceLedger.cachedCheck_eq (L : PriceLedger) (data : Array Nat) (saved : SearchPosition → Bool)
    (fuel m : Nat) (pre : List Edge) (todo : List (Fin 8)) (spent : Int) :
    L.cachedCheck data saved fuel m pre todo spent = L.checkWith data saved fuel m pre todo spent := by
  induction fuel generalizing m pre todo spent with
  | zero => rfl
  | succ fuel ih =>
    simp only [cachedCheck,checkWith,slot_eq,force_eq,ih]
    <;> rfl

theorem SearchPosition.cached {L : PriceLedger} {data : Array Nat} (s : SearchPosition)
    (checked : L.cachedCheck data (fun _ => false) s.fuel s.count s.edges s.remaining s.spent=true) :
    s.Tested L data :=
  L.checkWith_sound data (fun _ => false) (by simp) _ _ _ _ _
    (by simpa only [PriceLedger.cachedCheck_eq] using checked)

theorem Saved.cached {L : PriceLedger} {data : Array Nat} (known : Saved L data) (s : SearchPosition)
    (checked : L.cachedCheck data known.test s.fuel s.count s.edges s.remaining s.spent=true) :
    s.Tested L data :=
  known.completes s (by simpa only [PriceLedger.cachedCheck_eq] using checked)

end Levine.BookPair.PriceSearch
