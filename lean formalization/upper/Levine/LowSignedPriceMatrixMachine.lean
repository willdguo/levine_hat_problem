import Levine.LowSignedWeightMachine
import Levine.BookPairProjectedMachine

/-! A physical hat contributes the difference of its two endpoint bits.
The sixteen Walsh signs occupy consecutive 32-bit fields. A single
integer comparison checks every hat input and all sixteen characters. -/
namespace Levine.LowSigned
open Levine.BookPair.Projected

structure MatrixPrice where
  weights : Nat
  edges : Nat
  deriving Inhabited

def MatrixPrice.mass (p : MatrixPrice) := (List.ofFn (field p.weights)).sum

def MatrixPrice.edgeTotal (p : MatrixPrice) := (List.ofFn (field p.edges)).sum

def MatrixPrice.valid (p : MatrixPrice) : Bool :=
  decide (0<p.mass ∧ p.edgeTotal≤16000000) &&
  (List.finRange 15).all (fun u => field p.edges u == (List.ofFn (fun t : Fin 15 =>
    if (simplex (t.val+1)).testBit u.val then field p.weights t else 0)).sum)

/-- The coefficient is positive when the Walsh bit at the edge vanishes. -/
def walsh (u : Fin 15) : Int := match u.val with
  | 0 => -0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff
  | 1 => -0x100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff
  | 2 => 0xfffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff0000000100000000fffffffeffffffff00000001
  | 3 => -0x1000000010000000100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff
  | 4 => 0xffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff00000001
  | 5 => 0x100000000fffffffefffffffefffffffeffffffff00000001000000010000000100000000fffffffefffffffefffffffeffffffff0000000100000001
  | 6 => -0xfffffffeffffffff00000000ffffffff0000000100000000ffffffff00000000fffffffeffffffff00000000ffffffff0000000100000000ffffffff
  | 7 => -0x100000001000000010000000100000001000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff
  | 8 => 0xffffffff00000000ffffffff00000000ffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000001
  | 9 => 0x100000000fffffffeffffffff0000000100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff0000000100000001
  | 10 => -0xfffffffeffffffff0000000100000000fffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff
  | 11 => 0x1000000010000000100000000fffffffefffffffefffffffefffffffefffffffefffffffefffffffeffffffff00000001000000010000000100000001
  | 12 => -0xffffffff00000000fffffffeffffffff00000000ffffffff00000000ffffffff00000000ffffffff0000000100000000ffffffff00000000ffffffff
  | 13 => -0x100000000fffffffefffffffefffffffeffffffff0000000100000000fffffffeffffffff00000001000000010000000100000000fffffffeffffffff
  | _ => 0xfffffffeffffffff00000000ffffffff0000000100000000fffffffeffffffff0000000100000000ffffffff00000000fffffffeffffffff00000001

def MatrixPrice.raw (p : MatrixPrice) (L : Layout) (z : Fin 1024) : Int :=
  (List.ofFn (fun u : Fin 15 =>
    let t := if backward z.val u then -walsh u else walsh u
    (field p.edges u:Int) *
      (column 16 t L.count (L.hat L.second u).val - column 16 t L.count (L.hat L.first u).val))).sum

def ceilingLimit := 33554431

def center := 16777216

def upperCode (m : Nat) (raw : Int) : Nat :=
  let shifted := (center:Int)*flat m+raw
  maximum m shifted.toNat &&& (ceilingLimit*sparseUnit 16 m)

def fitsSide (m : Nat) (raw : Int) (u : Nat) : Bool :=
  dominates m ((fill16 u:Int) - ((center:Int)*flat m+raw))

def MatrixPrice.fits (p : MatrixPrice) (L : Layout) (z : Fin 1024) : Bool :=
  let m := L.count
  let v := p.raw L z
  let h := upperCode m v
  let l := upperCode m (-v)
  let residue := (1 <<< 512)-1
  decide (m≤16) && fitsSide m v h && fitsSide m (-v) l &&
    decide (5*((h%residue:Int)+(l%residue:Int)-2*(center:Int)*2^m)≤32*(2^m:Int)*p.mass)

end Levine.LowSigned
