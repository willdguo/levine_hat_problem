import Levine.FourSeedOutcomes

namespace Levine.FourSeed

abbrev Name := Fin 8
abbrev Seed := Fin 4
abbrev Nonzero := Fin 15

def left (a : Seed) : Name := ⟨2*a.val,by omega⟩
def right (a : Seed) : Name := ⟨2*a.val+1,by omega⟩

def radix (u : Name) : Nat :=
  match u.val with
  | 0 | 1 => 1
  | 2 => 2
  | 3 => 6
  | 4 => 24
  | 5 => 120
  | 6 => 720
  | _ => 5040

def nameAt (code : Nat) (u : Name) : Name :=
  ⟨((code/radix u)%(u.val+1))%8,Nat.mod_lt _ (by decide)⟩

def encode (p : Name → Name) := (p 0).val + (p 1).val + 2*(p 2).val + 6*(p 3).val + 24*(p 4).val +
    120*(p 5).val + 720*(p 6).val + 5040*(p 7).val

def valid (code : Nat) :=
  (List.finRange 8).all (fun a => nameAt code (nameAt code a) == nameAt code a) &&
    (List.finRange 4).all (fun a => nameAt code (left a) != nameAt code (right a))

def pair (a b : Name) := (2^a.val) ^^^ (2^b.val)

def combine (h : Nat) (edge : Seed → Nat) :=
  (if h.testBit 0 then edge 0 else 0) ^^^ (if h.testBit 1 then edge 1 else 0) ^^^
  (if h.testBit 2 then edge 2 else 0) ^^^ (if h.testBit 3 then edge 3 else 0)

def word (code h : Nat) := combine h (fun a => pair (nameAt code (left a)) (nameAt code (right a)))

def two (z : Nat) := ((List.range 8).filter (fun i => z.testBit i)).length == 2

def mask {k : Nat} (f : Fin k → Bool) := (List.ofFn (fun a => if f a then 2^a.val else 0)).sum

def available (code : Nat) := mask (fun u : Nonzero => two (word code (u.val+1)))
def kernel (code : Nat) := mask (fun h : Fin 16 => word code h.val == 0)

def summary (code : Nat) := available code + 32768 * kernel code

def incidence (score : Nat) := score%32768
def cycles (score : Nat) := score/32768

def compatible (J score : Nat) := ((J%32768) &&& incidence score) == J%32768

def candidates (J : Nat) : List Nat :=
  ((outcomes.filter (compatible J)).map cycles).eraseDups

def listed (code : Nat) := !valid code || outcomes.contains (summary code)

def circuits (K : Nat) := (List.finRange 15).filter (fun u => K.testBit (u.val+1))

end Levine.FourSeed
