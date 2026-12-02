import Levine.CoreSparse
import Levine.CorePriceData

/-! Encode the sixteen scores and their maximum in seventeen unsigned
digits. Every supplied word is checked against the weighted edge table. -/

namespace Levine.CorePrices

open Terminal FiniteGame OldProfile Quotient

private def tableDecidableEq : (d : ℕ) → DecidableEq (Quotient.Table d)
  | 0 => inferInstanceAs (DecidableEq ℤ)
  | n+1 => by
    letI := tableDecidableEq n
    exact inferInstanceAs (DecidableEq (Quotient.Table n × Quotient.Table n))

instance : DecidableEq Scores := tableDecidableEq 4

def digit (a i : ℕ) : ℤ := (((a >>> (12*i)) % 4096 : ℕ) : ℤ)-2048

def unpack (a : ℕ) : Scores :=
  scores (digit a 0) (digit a 1) (digit a 2) (digit a 3)
    (digit a 4) (digit a 5) (digit a 6) (digit a 7)
    (digit a 8) (digit a 9) (digit a 10) (digit a 11)
    (digit a 12) (digit a 13) (digit a 14) (digit a 15)

private theorem unpack_read (a : ℕ) (r : Label) : lookup 4 (unpack a) (labelVector r)=digit a r.val := by
  fin_cases r <;> rfl

structure ScoreTable (k : Fin 10) where
  data : Fin (2^(coreScreen k).size) → ℕ
  correct : ∀ w, unpack (data w) = tableAt _ (corePrice k).m.coeff zeros (fun i => w.val.testBit i.val)
  top : ∀ w, digit (data w) 16=maximum 4 (unpack (data w))

theorem ScoreTable.raw {k : Fin 10} (p : ScoreTable k) (w : Fin (2^(coreScreen k).size)) (r : Label) :
    (corePrice k).score (fun i => w.val.testBit i.val) r=digit (p.data w) r.val := by
  rw [Dual.score,score_eq _ (corePrice k).normals (corePrice k).coefficients,←p.correct,unpack_read]

theorem ScoreTable.ceiling {k : Fin 10} (p : ScoreTable k) (w : Fin (2^(coreScreen k).size)) :
    (corePrice k).cap (fun i => w.val.testBit i.val)=digit (p.data w) 16 := by
  rw [Dual.cap,←p.correct,←p.top]

def digitsRead {k m : ℕ} (complement : Bool) (a : Fin k → Fin m) (w : Word m) :=
  GraphPrice.visible k (fun t => if complement then !(w (a t)) else w (a t))

theorem ScoreTable.read {k : Fin 10} (p : ScoreTable k) {m : ℕ} (g : SevenProduct.Gauge)
    (a : Fin (coreScreen k).size → Fin m) (w : Word m) (s : SevenProduct.Code) :
    (corePrice k).readScore g a w s=digit (p.data (digitsRead g.complement a w)) (g.read s).val := by
  simpa only [digitsRead,GraphPrice.visible,Equiv.coe_fn_mk,GraphPrice.binary_bit,Dual.readScore] using
    p.raw (digitsRead g.complement a w) (g.read s)

theorem ScoreTable.read_cap {k : Fin 10} (p : ScoreTable k) {m : ℕ} (g : SevenProduct.Gauge)
    (a : Fin (coreScreen k).size → Fin m) (w : Word m) :
    (corePrice k).readCap g a w=digit (p.data (digitsRead g.complement a w)) 16 := by
  simpa only [digitsRead,GraphPrice.visible,Equiv.coe_fn_mk,GraphPrice.binary_bit,Dual.readCap] using
    p.ceiling (digitsRead g.complement a w)

end Levine.CorePrices
