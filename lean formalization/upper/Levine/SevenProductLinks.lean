import Levine.SevenProductLedger

/-! The singleton prices appear in increasing order of their endpoint
codes. A simultaneous traversal checks the connection to the budget
table without repeatedly indexing the array of certificates. -/

namespace Levine.SevenProduct.Dense

set_option maxRecDepth 16384
set_option maxHeartbeats 40000000

def index (t : Term) : ℕ :=
  let i := t.source
  let j := t.target
  let pos := if i = 0 then j else if i < 7 then 8 + 7 * (i-1) + (if j < i then j else j-1)
    else 50 + (if j = 8 then 7 else j)
  58 * t.slot.val + pos

def legal (t : Term) : Bool :=
  decide (t.source<8 ∧ t.target<9) && (reducePair t.source t.target==(t.source,t.target))

def amount (L : Ledger) (t : Term) : ℤ :=
  ((((L.singleCosts t.slot) >>> (24*(index t%58)))%16777216:ℕ):ℤ)-1048576

def canonical : List Term :=
  (List.finRange 8).flatMap fun u => (List.finRange 8).flatMap fun i =>
    (List.finRange 9).filterMap fun j =>
      let t : Term := ⟨u,i.val,j.val⟩
      if legal t then some t else none

private theorem canonicalAt : ∀ (u : Square) (i : Fin 8) (j : Fin 9),
    let t := (⟨u,i.val,j.val⟩ : Term)
    legal t=true → canonical[index t]?=some t := by decide +kernel

def compare (L : Ledger) : List Term → List Ticket → Bool
  | [],_ => true
  | _::_,[] => false
  | t::ts,x::xs => x.ray.terms==[t] && x.ceiling==amount L t && compare L ts xs

private theorem found (L : Ledger) (ts : List Term) (xs : List Ticket) (n : ℕ) (t : Term)
    (h : compare L ts xs=true) (mem : ts[n]?=some t) :
    ∃ x,xs[n]?=some x ∧ x.ray.terms=[t] ∧ x.ceiling=amount L t := by
  induction ts generalizing n xs with
  | nil => simp at mem
  | cons a ts ih =>
    cases xs with
    | nil => simp [compare] at h
    | cons x xs =>
      simp only [compare,Bool.and_eq_true,beq_iff_eq,and_assoc] at h
      cases n with
      | zero =>
        simp at mem
        subst a
        exact ⟨x,rfl,h.1,h.2.1⟩
      | succ i => exact ih xs i h.2.2 mem

private theorem physical (L : Ledger) (t : Term) (x : Ticket)
    (mem : L.rows.toList[index t]?=some x) (terms : x.ray.terms=[t]) :
    (L.get [t]).map (fun q => q.val.ceiling)=some x.ceiling := by
  obtain ⟨hi,eq⟩ := List.getElem?_eq_some_iff.mp mem
  have bounds : index t<L.rows.size := by simpa only [Array.length_toList] using hi
  have row : L.rows[index t]=x := by simpa only [Array.getElem_toList] using eq
  change (((if h : index t<L.rows.size then some (⟨L.rows[index t],Array.getElem_mem h⟩ : {z // z∈L.rows})
       else none).filter (fun z => z.val.ray.terms==[t])).map (fun z => z.val.ceiling))=_
  simp [bounds,row,terms]

def check (L : Ledger) : Bool := compare L canonical L.rows.toList

theorem links (L : Ledger) (h : check L=true) : L.singleLink=true := by
  apply List.all_eq_true.mpr
  intro u _
  apply List.all_eq_true.mpr
  intro i _
  apply List.all_eq_true.mpr
  intro j _
  let t : Term := ⟨u,i.val,j.val⟩
  change (!legal t || ((L.get [t]).map (fun x => x.val.ceiling)==some (amount L t)))=true
  by_cases valid : legal t=true
  · obtain ⟨x,hx,ht,hp⟩ := found L canonical L.rows.toList (index t) t h (canonicalAt u i j valid)
    simp only [valid,Bool.not_true,Bool.false_or,physical L t x hx ht,hp,beq_self_eq_true]
  · simp [Bool.eq_false_iff.mpr valid]

end Levine.SevenProduct.Dense
