import Levine.FourSubspaceData

namespace Levine.FourSubspaces

def xor (a b : Code) : Code := Fin.ofNat 16 (a.val ^^^ b.val)
def has (i : Index) (w : Code) : Bool := (masks[i.val]?.getD 0).testBit w.val
def next (i : Index) (w : Code) : Index := Fin.ofNat 67 (transitions[16*i.val+w.val]?.getD 0)
def basis (i : Index) : List Code := bases[i.val]?.getD []

def combination : List Code → ℕ → Code
  | [], _ => 0
  | a::bs,t => xor (if t.testBit 0 then a else 0) (combination bs (t/2))

set_option maxHeartbeats 24000000
set_option maxRecDepth 16384

def generate : List Code → Index
  | [] => 0
  | g::l => next (generate l) g

def distinguishing (i j : Index) : Code := Fin.ofNat 16
  (Nat.log2 ((masks[i.val]?.getD 0) ^^^ (masks[j.val]?.getD 0)))

/-- The first equality certifies adjoining one generator. The differing
bit in the final test certifies that two distinct rows describe
different subspaces. -/
def RowTests (i : Index) : Prop :=
    (∀ g x : Code, has (next i g) x = (has i x || has i (xor x g))) ∧
    has i 0=true ∧
    (∀ a b : Code, has i a=true → has i b=true → has i (xor a b)=true) ∧
    generate (basis i)=i ∧ (basis i).all (has i)=true ∧
    ∀ j : Index, i=j ∨ has i (distinguishing i j) ≠ has j (distinguishing i j)

instance (i : Index) : Decidable (RowTests i) := by unfold RowTests; infer_instance

end Levine.FourSubspaces
