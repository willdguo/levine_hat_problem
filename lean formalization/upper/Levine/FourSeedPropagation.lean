import Levine.FourSeedBits
import Levine.FourSeedList

/-! One bit for each possible endpoint pattern allows a branch to intersect all its
current circuit restrictions. The caller may label the sixteen combinations in any
order, using the same map for the possible and the certain bits. -/
namespace Levine.FourSeed

def meets {k : Nat} (start : Nat) (masks : Fin k → Nat) :=
  (List.ofFn masks).foldl (fun a b => a &&& b) start

private theorem fold_and_bit (l : List Nat) (start p : Nat) :
    (l.foldl (fun a b => a &&& b) start).testBit p=true ↔
    start.testBit p=true ∧ ∀ a∈l,a.testBit p=true := by
  induction l generalizing start with
  | nil => simp
  | cons a l ih => simp only [List.foldl_cons,ih,Nat.testBit_and,Bool.and_eq_true,List.forall_mem_cons]; tauto

private theorem meets_bit {k : Nat} (start : Nat) (f : Fin k → Nat) (p : Nat) :
    (meets start f).testBit p=true ↔ start.testBit p=true ∧ ∀ a,(f a).testBit p=true := by
  rw [meets,fold_and_bit]
  simp

private theorem inside (r : OutcomeIndex) : allRows.testBit r.val=true := by simp [allRows,r.isLt]

private theorem compatible_iff_bits (J s : Nat) : compatible J s=true ↔
    ∀ u : Nonzero,J.testBit u.val=true → (incidence s).testBit u.val=true := by
  unfold compatible
  rw [beq_iff_eq]
  constructor
  · intro h u inJ
    have eq := congrArg (fun x : Nat => x.testBit u.val) h
    change (((J%2^15) &&& incidence s).testBit u.val)=(J%2^15).testBit u.val at eq
    simpa [Nat.testBit_and,Nat.testBit_mod_two_pow,u.isLt,inJ] using eq
  · intro h
    apply Nat.eq_of_testBit_eq
    intro t
    change (((J%2^15) &&& incidence s).testBit t)=(J%2^15).testBit t
    rw [Nat.testBit_and,Nat.testBit_mod_two_pow]
    by_cases lt : t<15
    · cases b : J.testBit t with
      | false => simp
      | true => simp [lt,h ⟨t,lt⟩ b]
    · simp [lt]

def columnRows (J : Nat) := meets allRows (fun u : Nonzero => if J.testBit u.val then columnAt u else allRows)

theorem columnRows_spec (J : Nat) (r : OutcomeIndex) :
    (columnRows J).testBit r.val=true ↔ compatible J (rowAt r)=true := by
  rw [columnRows,meets_bit,compatible_iff_bits]
  simp only [inside,true_and]
  apply forall_congr'
  intro u
  cases e : J.testBit u.val <;> simp [columnAt_read,inside]

/-- The particular circuit bit of a candidate kernel that belongs to global slot `label h`
uses seed coefficients `h`. -/
def Fits (label : Fin 16 → Fin 16) (certain possible K : Nat) : Prop := ∀ h : Fin 16,
  (certain.testBit (label h).val=true → K.testBit h.val=true) ∧
  (K.testBit h.val=true → possible.testBit (label h).val=true)

def survivors (label : Fin 16 → Fin 16) (J certain possible : Nat) :=
  meets (columnRows J) (fun h : Fin 16 =>
    (if certain.testBit (label h).val then circuitAt h else allRows) &&&
    (if possible.testBit (label h).val then allRows else allRows ^^^ circuitAt h))

theorem survivors_spec (label : Fin 16 → Fin 16) (J certain possible : Nat) (r : OutcomeIndex) :
    (survivors label J certain possible).testBit r.val=true ↔
    compatible J (rowAt r)=true ∧ Fits label certain possible (cycles (rowAt r)) := by
  rw [survivors,meets_bit,columnRows_spec,Fits]
  apply and_congr_right'
  apply forall_congr'
  intro h
  cases e : certain.testBit (label h).val <;> cases f : possible.testBit (label h).val <;>
    simp [Nat.testBit_and,Nat.testBit_xor,inside,circuitAt_read]

theorem live_index {label : Fin 16 → Fin 16} {J certain possible K : Nat}
    (mem : K∈candidates J) (fit : Fits label certain possible K) :
    ∃ r : OutcomeIndex,(survivors label J certain possible).testBit r.val=true ∧
      ∀ h : Fin 16,(circuitAt h).testBit r.val=K.testBit h.val := by
  obtain ⟨s,hs,ok,eq⟩ := candidate_iff.mp mem
  obtain ⟨r,rfl⟩ := rowAt_surjective hs
  exact ⟨r,(survivors_spec _ _ _ _ _).mpr ⟨ok,eq ▸ fit⟩,fun h => by rw [circuitAt_read,eq]⟩

theorem survives {label : Fin 16 → Fin 16} {J certain possible K : Nat}
    (mem : K∈candidates J) (fit : Fits label certain possible K) : survivors label J certain possible≠0 := by
  obtain ⟨r,h,_⟩ := live_index mem fit
  intro eq
  simp [eq] at h

theorem forced_on {label : Fin 16 → Fin 16} {J certain possible K : Nat}
    (mem : K∈candidates J) (fit : Fits label certain possible K) (h : Fin 16)
    (absent : (survivors label J certain possible &&& (allRows ^^^ circuitAt h))=0) :
    K.testBit h.val=true := by
  obtain ⟨r,live,code⟩ := live_index mem fit
  have e := congrArg (fun z : Nat => z.testBit r.val) absent
  simpa [Nat.testBit_and,Nat.testBit_xor,inside,live,code] using e

theorem forced_off {label : Fin 16 → Fin 16} {J certain possible K : Nat}
    (mem : K∈candidates J) (fit : Fits label certain possible K) (h : Fin 16)
    (absent : (survivors label J certain possible &&& circuitAt h)=0) :
    K.testBit h.val=false := by
  obtain ⟨r,live,code⟩ := live_index mem fit
  have e := congrArg (fun z : Nat => z.testBit r.val) absent
  simpa [Nat.testBit_and,live,code] using e

end Levine.FourSeed
