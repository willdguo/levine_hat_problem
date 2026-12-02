import Levine.LowUnsignedData
import Levine.LowUnsignedData.Words

namespace Levine.LowUnsigned

/-- Each generator swaps two disjoint groups of bit positions. -/
def shiftGroup (z fixed low high distance : Nat) :=
  (z &&& fixed) ||| ((z &&& low) <<< distance) ||| ((z &&& high) >>> distance)

def maskStep (g : Fin 4) (z : Nat) : Nat :=
  match g.val with
  | 0 => shiftGroup z 19660 4369 8738 1
  | 1 => shiftGroup z 25057 1542 6168 2
  | 2 => shiftGroup z 30727 120 1920 4
  | _ => shiftGroup z 6553 8738 17476 1

def maskWord : List (Fin 4) → Nat → Nat
  | [],z => z
  | g::gs,z => maskWord gs (maskStep g z)

def turns (r : Fin 428) : List (Fin 4) :=
  let z := field Archive.words 48 r.val
  (List.range (z%32)).map fun i => ⟨(z >>> (5+2*i))%4,Nat.mod_lt _ (by decide)⟩

def name (hats j : Nat) := (hats >>> (3*j))%8

def moveOK (w : List (Fin 4)) (hats : Nat) (s t : List Nat) : Bool :=
  let positions := (List.range t.length).map (name hats)
  positions.all (fun x => x<s.length) && decide positions.Nodup &&
    (List.finRange t.length).all (fun a =>
      t.get a == maskWord w (s[name hats a.val]?.getD 0))

def checkedMove (r : Fin 16973) : Bool :=
  moveOK (turns (rotation r)) (names r) (record r) (canonical (target r))

end Levine.LowUnsigned

namespace Levine.LowUnsigned

def moveAt (i : Nat) := checkedMove ⟨i%16973,Nat.mod_lt _ (by decide)⟩

end Levine.LowUnsigned
