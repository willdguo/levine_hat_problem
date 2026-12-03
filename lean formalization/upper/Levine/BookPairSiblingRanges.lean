import Levine.BookPairSiblingSound
import Levine.BookPairProjectedSound

/-! A group may cover indices far apart in the original ledger. Its
set of indices is stored as a bit mask. Taking a union combines the
proofs. A mask with every bit in an interval set covers that interval. -/
namespace Levine.BookPair.Sibling
open PriceSearch

def marks : List ℕ → ℕ
  | [] => 0
  | j::js => (1 <<< j) ||| marks js

private theorem member {js : List ℕ} {j : ℕ} (h : (marks js).testBit j=true) : j∈js := by
  induction js with
  | nil => simp [marks] at h
  | cons k ks ih =>
    rw [marks,Nat.testBit_or,Bool.or_eq_true] at h
    rcases h with one|rest
    · have eq : j=k := by simpa [Nat.shiftLeft_eq,Nat.testBit_two_pow,eq_comm] using one
      exact List.mem_cons.mpr (Or.inl eq)
    · exact List.mem_cons_of_mem _ (ih rest)

def Covers (D : Diagram) (L : PriceLedger) (lo bits : ℕ) : Prop :=
  ∀ j,bits.testBit j=true → let t := L.numericTicket ((lo+j)%L.ticketCount)
    Supported D (t.terms.map numericEdge) t.price t.ceiling

theorem unite {D L lo a b} (ha : Covers D L lo a) (hb : Covers D L lo b) : Covers D L lo (a ||| b) := by
  intro i h
  rw [Nat.testBit_or,Bool.or_eq_true] at h
  exact h.elim (ha i) (hb i)

theorem from_group (D : Diagram) (L : PriceLedger) (x n : ℕ) (a : Fin 3) (base : ℤ)
    (hn : D.count=n) (ha : D.axis=a) (hb : base=Projected.baseline n x) (model : Projected.Bounded D x)
    (g : Group) (lo : ℕ) (ids : List ℕ) (valid : g.valid n a base=true)
    (tests : ids.all (fun i => g.accept n (L.numericTicket ((lo+i)%L.ticketCount)))=true) :
    Covers D L lo (marks ids) := by
  subst n a base
  have checked := model_of_valid g D x model valid
  intro i yes
  exact supported D _ x model g checked (List.all_eq_true.mp tests i (member yes))

/-- The low eight bits of each entry name the directed edge. The
remaining bits give its position relative to the start of the range. -/
theorem from_selected (D : Diagram) (L : PriceLedger) (x n : ℕ) (a : Fin 3) (base : ℤ)
    (hn : D.count=n) (ha : D.axis=a) (hb : base=Projected.baseline n x) (model : Projected.Bounded D x)
    (g : Group) (lo : ℕ) (rows : List ℕ) (valid : g.valid n a base=true)
    (tests : rows.all (fun z => g.acceptAt n (L.numericTicket ((lo+z/256)%L.ticketCount))
      ((z/16)%16) (z%16))=true) :
    Covers D L lo (marks (rows.map (·/256))) := by
  subst n a base
  have checked := model_of_valid g D x model valid
  intro i yes
  obtain ⟨z,mem,rfl⟩ := List.mem_map.mp (member yes)
  exact supported_at D _ x model g checked _ _ (List.all_eq_true.mp tests z mem)

theorem from_direct (D : Diagram) (L : PriceLedger) (x n : ℕ) (a : Fin 3) (base : ℤ)
    (hn : D.count=n) (ha : D.axis=a) (hb : base=Projected.baseline n x) (model : Projected.Bounded D x)
    (lo : ℕ) (ids : List ℕ)
    (tests : ids.all (fun i => Projected.ticket n a base (L.numericTicket ((lo+i)%L.ticketCount)))=true) :
    Covers D L lo (marks ids) := by
  subst n a base
  intro i hit
  exact Projected.supported D _ x model (List.all_eq_true.mp tests i (member hit))

theorem windows {D : Diagram} {L : PriceLedger} {step start span : ℕ} (ok : Covers D L (step*start) (2^(span*step)-1)) (k : Fin span) :
    Arithmetic.paidWindow D L step (start+k.val) := by
  intro j
  have lt : step*k.val+j.val<span*step := by
    have one := Nat.mul_le_mul_left step (Nat.succ_le_of_lt k.isLt)
    have two := j.isLt
    rw [Nat.mul_succ] at one
    rw [Nat.mul_comm span]
    omega
  have h := ok (step*k.val+j.val) ((Nat.testBit_two_pow_sub_one _ _).trans (decide_eq_true lt))
  have eq : step*start+(step*k.val+j.val)=step*(start+k.val)+j.val := by ring
  rw [eq] at h
  exact h

end Levine.BookPair.Sibling
