import Levine.LowUnsignedShapeMachine
import Levine.LowSignedWeightMachine
import Levine.LowUnsignedData.Bank
import Levine.LowUnsignedData.Normal
import Levine.LowUnsignedData.EdgeWeight
import Levine.LowUnsignedData.Cost0
import Levine.LowUnsignedData.Cost1
import Levine.LowUnsignedData.Cost2
import Levine.LowUnsignedData.Cost3
import Levine.LowUnsignedData.Caps
import Levine.LowUnsignedData.Links

/-! A reusable cut bound is keyed by both the normal weights and the cut.
Its checker compares it with all sixteen hyperplane intersections. -/
namespace Levine.LowUnsigned

structure Price where
  normals : Nat
  edges : Nat
  low : Nat
  middleLow : Nat
  middleHigh : Nat
  high : Nat

def price (w : Fin 45) : Price :=
  ⟨field Archive.normal 480 w.val,field Archive.edgeWeight 480 w.val,
   field Archive.cost0 480 w.val,field Archive.cost1 480 w.val,
   field Archive.cost2 480 w.val,field Archive.cost3 480 w.val⟩

def Price.normal (p : Price) := LowSigned.field p.normals

def Price.edge (p : Price) := LowSigned.field p.edges

def Price.mass (p : Price) := (List.ofFn p.normal).sum

def Price.expected (p : Price) (u : Fin 15) :=
  (List.ofFn (fun t : Fin 15 =>
    if (LowSigned.simplex (t.val+1)).testBit u.val then p.normal t else 0)).sum

def Price.direct (p : Price) (m : Nat) :=
  (List.ofFn (fun u : Fin 15 => if m.testBit u.val then p.edge u else 0)).sum

def Price.part (p : Price) (g d : Nat) :=
  let h := match g with
    | 0 => p.low
    | 1 => p.middleLow
    | 2 => p.middleHigh
    | _ => p.high
  (h >>> (30*d)) % (2^30)

def digit (m g : Nat) := (m >>> (4*g)) % 16

def Price.cost (p : Price) (m : Nat) :=
  p.part 0 (digit m 0) + p.part 1 (digit m 1) + p.part 2 (digit m 2) + p.part 3 (digit m 3)

def Price.valid (p : Price) :=
  decide (0<p.mass) && (List.finRange 15).all (fun u => p.edge u == p.expected u) &&
    (List.finRange 4).all (fun g => (List.finRange 16).all (fun d =>
      p.part g.val d.val == p.direct (d.val <<< (4*g.val))))

def priceAt (i : Nat) := (price ⟨i%45,Nat.mod_lt _ (by decide)⟩).valid

def selected (r : Fin 5732) : Fin 45 :=
  ⟨(field Archive.bank 6 r.val-1)%45,Nat.mod_lt _ (by decide)⟩

structure CutBound where
  bank : Fin 45
  cut : Nat
  ceiling : Nat

def cutBound (k : Fin 3616) : CutBound :=
  let a := field Archive.caps 54 k.val
  ⟨⟨(a%64)%45,Nat.mod_lt _ (by decide)⟩,(a >>> 6)%32768,a >>> 21⟩

def CutBound.valid (c : CutBound) :=
  (List.finRange 16).all (fun t =>
    (price c.bank).cost (c.cut &&& LowSigned.simplex t.val) ≤ c.ceiling)

def cutAt (i : Nat) := (cutBound ⟨i%3616,Nat.mod_lt _ (by decide)⟩).valid

def boundAt (r : Fin 5732) (x : Nat) : Fin 3616 :=
  let entries := Archive.links.get r.val
  ⟨((entries >>> (12*x))%4096)%3616,Nat.mod_lt _ (by decide)⟩

def rowOK (r : Fin 5732) : Bool :=
  if paid r then
    let L := layout r
    let w := selected r
    let ceiling (x : Fin (2^L.count)) := cutBound (boundAt r x.val)
    (List.finRange (2^L.count)).all (fun x =>
      (ceiling x).bank == w && (ceiling x).cut == L.cutAt x.val) &&
      decide (5*(List.ofFn (fun x => (ceiling x).ceiling)).sum ≤ 16*(2^L.count)*(price w).mass)
  else true

def rowAt (i : Nat) := rowOK ⟨i%5732,Nat.mod_lt _ (by decide)⟩

end Levine.LowUnsigned
