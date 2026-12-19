import Levine.PolarSectionRates

/-! Broadcast the low bit of every lane with one shift and subtraction.
In base B = 2^(2^w), the digits of the masked number are zero or one.
Multiplication by B - 1 introduces no carries. -/
namespace Levine.LocalDoubleCut.Polar.Batch.Fast

open ChartWalsh.Lanes
open private spread read_spread from Levine.PolarBatchGate
set_option maxHeartbeats 1000000

def broadcast (w p v b : ℕ) :=
  let q := (v >>> b) &&& tile w 1 p
  (q <<< (2^w)) - q

private theorem bounded (w p : ℕ) : tile w 1 p < 2^(2^(w+p)) := by
  induction p with
  | zero =>
    rw [tile,Nat.add_zero]
    exact Nat.one_lt_two_pow (Nat.ne_of_gt (Nat.two_pow_pos _))
  | succ p ih =>
    apply Nat.lt_pow_two_of_testBit
    intro j hj
    rw [←Nat.add_assoc,pow_succ] at hj
    rw [tile,Nat.testBit_or,Nat.testBit_mod_two_pow,Nat.testBit_shiftLeft,
      decide_eq_false (by omega : ¬j < 2^(w+p)), Bool.false_and,Bool.false_or,
      Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le ih
        (Nat.pow_le_pow_right (by decide) (show 2^(w+p) ≤ j - 2^(w+p) by omega))),Bool.and_false]

private theorem mask_again (w p t v : ℕ) (le : p ≤ t) :
    (v &&& tile w 1 p) &&& tile w 1 t = v &&& tile w 1 p := by
  apply Nat.eq_of_testBit_eq
  intro j
  rw [Nat.testBit_and,Nat.testBit_and]
  by_cases h : j < 2^(w+p)
  · rw [tile_bit _ _ _ _ h,tile_bit _ _ _ _
      (Nat.lt_of_lt_of_le h (Nat.pow_le_pow_right (by decide) (Nat.add_le_add_left le w)))]
    simp
  · rw [Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le (bounded w p)
      (Nat.pow_le_pow_right (by decide) (le_of_not_gt h)))]
    simp

private theorem enlarge (w p t v n : ℕ) (le : p ≤ t) :
    spread w p v n = spread w t (v &&& tile w 1 p) n := by
  induction n with
  | zero => exact (mask_again w p t v le).symm
  | succ n ih => rw [spread,spread,ih]

private theorem digit (w p v u : ℕ) :
    lane w u (v &&& tile w 1 p) = if (v &&& tile w 1 p).testBit (2^w*u) then 1 else 0 := by
  apply Nat.eq_of_testBit_eq
  intro x
  have hu : u < 2^(p+u) := Nat.lt_of_lt_of_le Nat.lt_two_pow_self
    (Nat.pow_le_pow_right (by decide) (Nat.le_add_left _ _))
  by_cases h : x < 2^w
  · rw [read_lane _ _ _ h]
    by_cases xz : x = 0
    · subst x
      rw [Nat.add_zero]
      cases (v &&& tile w 1 p).testBit (2^w*u) <;> rfl
    have zero : (v &&& tile w 1 p).testBit (2^w*u+x) = false := by
      conv => lhs; lhs; rw [←mask_again w p (p+u) v (Nat.le_add_right _ _)]
      rw [Nat.testBit_and,read_tile hu h,Nat.testBit_lt_two_pow (Nat.one_lt_two_pow xz),Bool.and_false]
    rw [zero]
    split <;> simp [Nat.testBit_lt_two_pow (Nat.one_lt_two_pow xz)]
  · have xz : x ≠ 0 := by have := Nat.two_pow_pos w; omega
    split <;> simp [lane,Nat.testBit_mod_two_pow,h,Nat.testBit_lt_two_pow (Nat.one_lt_two_pow xz)]

private theorem below (w p v u : ℕ) :
    (v &&& tile w 1 p) % 2^(2^w*u) * (2^(2^w)-1) < 2^(2^w*u) := by
  induction u with
  | zero => simp [Nat.mod_one]
  | succ u ih =>
    let q := v &&& tile w 1 p
    let a := 2^(2^w*u)
    let b := 2^(2^w)
    have h : q/a%b ≤ 1 := by
      have d := digit w p v u
      rw [lane,Nat.shiftRight_eq_div_pow] at d
      change q/a%b = _ at d
      rw [d]
      split <;> decide
    have mul : a*(q/a%b)*(b-1) ≤ a*(b-1) :=
      Nat.mul_le_mul_right _ (by simpa using Nat.mul_le_mul_left a h)
    have eq : a*(b-1) = a*b-a := by rw [Nat.mul_sub_left_distrib,Nat.mul_one]
    have pos : a ≤ a*b := Nat.le_mul_of_pos_right a (Nat.two_pow_pos _)
    rw [Nat.mul_succ,pow_add,Nat.mod_mul,Nat.add_mul]
    change q%a*(b-1) < a at ih
    change q%a*(b-1) + a*(q/a%b)*(b-1) < a*b
    omega

private theorem product_lane (w p v u : ℕ) :
    lane w u ((v &&& tile w 1 p) * (2^(2^w)-1)) =
      if (v &&& tile w 1 p).testBit (2^w*u) then 2^(2^w)-1 else 0 := by
  let q := v &&& tile w 1 p
  let a := 2^(2^w*u)
  let b := 2^(2^w)
  have divide : (q*(b-1))/a = q/a*(b-1) := by
    conv => lhs; lhs; lhs; rw [←Nat.mod_add_div q a]
    rw [Nat.add_mul,Nat.mul_assoc a,Nat.add_mul_div_left _ _ (show 0 < a from Nat.two_pow_pos _),
      Nat.div_eq_of_lt (show q % a * (b-1) < a from below w p v u),zero_add]
  have d := digit w p v u
  rw [lane,Nat.shiftRight_eq_div_pow] at d
  change q/a%b = _ at d
  have lt : b-1 < b := Nat.sub_lt (Nat.two_pow_pos _) (by decide)
  rw [lane,Nat.shiftRight_eq_div_pow]
  change (q*(b-1)/a)%b = _
  rw [divide,Nat.mul_mod,d,Nat.mod_eq_of_lt lt]
  split
  · rw [one_mul,Nat.mod_eq_of_lt lt]
  · simp

theorem broadcast_eq (w p v b : ℕ) : broadcast w p v b = gate w p v b := by
  rw [broadcast,gate]
  let z := v >>> b
  let q := z &&& tile w 1 p
  have eq : (q <<< 2^w) - q = q * (2^(2^w)-1) := by
    rw [Nat.shiftLeft_eq,Nat.mul_sub_left_distrib,Nat.mul_one]
  change (q <<< 2^w) - q = spread w p z w
  rw [eq]
  have same (u x : ℕ) (hx : x < 2^w) :
      (q * (2^(2^w)-1)).testBit (2^w*u+x) = (spread w p z w).testBit (2^w*u+x) := by
    have hu : u < 2^(p+u) := Nat.lt_of_lt_of_le Nat.lt_two_pow_self
      (Nat.pow_le_pow_right (by decide) (Nat.le_add_left _ _))
    rw [enlarge w p (p+u) z w (Nat.le_add_right _ _),read_spread _ _ _ w le_rfl hu hx,
      decide_eq_true hx,Bool.true_and,←read_lane _ _ _ hx]
    unfold q
    rw [product_lane]
    cases bit : (z &&& tile w 1 p).testBit (2^w*u) <;> simp [Nat.testBit_two_pow_sub_one,hx]
  apply Nat.eq_of_testBit_eq
  intro i
  simpa only [Nat.div_add_mod] using same (i/2^w) (i%2^w) (Nat.mod_lt _ (Nat.two_pow_pos _))

end Levine.LocalDoubleCut.Polar.Batch.Fast

/-! Each replacement agrees with the original checker for all inputs.
The terminal theorem transfers the faster calculation to Packet.valid. -/
namespace Levine.LocalDoubleCut.Polar.Batch.Section.Fast

open ChartWalsh.Lanes GradientCutIndex
open Levine.LocalDoubleCut.Polar.Batch.Fast (broadcast broadcast_eq)
open private stripe edges from Levine.LocalDoublePolarDual
open private coefficient from Levine.LocalDoublePolar
open private chosen separated even from Levine.PolarSectionBatch

variable {s : ℕ}

private def sums (r k p h : ℕ) : List (Fin 15) → ℕ
  | [] => 0
  | e::es =>
    (broadcast (r+4) p h e.val &&& tile (r+4) (stripe r k e) p) ^^^ sums r k p h es

private theorem sums_eq (r k p h : ℕ) (es : List (Fin 15)) :
    sums r k p h es = summed r k p h es := by
  induction es with
  | nil => rfl
  | cons e es ih => rw [sums,summed,ih,broadcast_eq]

private def choose (w p a : ℕ) : List (Fin w) → ℕ
  | [] => 2^(2^(w+p))-1
  | b :: bs =>
    let bad := broadcast w p a b.val ^^^ tile w (ChartPackedColumns.stripe w b.val) p
    let keep := choose w p a bs
    keep ^^^ (keep &&& bad)

private theorem choose_eq (w p a : ℕ) (bs : List (Fin w)) :
    choose w p a bs = select w p a bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih => rw [choose,select,ih,broadcast_eq]

private def actual (r k p m : ℕ) (c : Cut) :=
  let hit := choose (r+4) p c.address (List.finRange (r+4))
  (hit &&& m == hit) && (List.finRange 15).all fun e =>
    (hit &&& (broadcast (r+4) p c.value e.val ^^^ tile (r+4) (stripe r k e) p)) == 0

private theorem actual_eq (r k p m : ℕ) : actual r k p m = cutTest r k p m := by
  funext c
  simp only [actual,cutTest,broadcast_eq,choose_eq]

private def combination (w p : ℕ) (values : Fin s → ℕ) (code : ℕ) :=
  xorList (List.ofFn fun a => broadcast w p code a.val &&& values a)

private def addTargets (w p : ℕ) : List Target → Fin s → ℕ
  | [], _ => 0
  | t::ts, a => (broadcast w p t.combo a.val &&& t.edges) ^^^ addTargets w p ts a

private theorem addTargets_eq (w p : ℕ) (ts : List Target) (a : Fin s) :
    addTargets w p ts a = contribution w p ts a := by
  induction ts with
  | nil => rfl
  | cons t ts ih => rw [addTargets,contribution,ih,broadcast_eq]

private def allows (rate : Common) (w p address D : ℕ) :=
  let hit := choose w p address (List.finRange w)
  (List.finRange 15).all fun e =>
    let mask := hit &&& broadcast w p D e.val
    (mask &&& tile w (rate.col e) p) == mask

/- A fifteen-bit parity can be folded in three shared doublings.
The four coordinate characters generate every other character by XOR. -/
private def fold15 (x : ℕ) :=
  let two := x ^^^ (x >>> 1)
  let four := two ^^^ (two >>> 2)
  let eight := four ^^^ (four >>> 4)
  eight ^^^ (four >>> 8) ^^^ (two >>> 12) ^^^ (x >>> 14)

private theorem fold15_eq (x : ℕ) : fold15 x = foldBits x edges := by
  have terms : foldBits x edges =
      (x >>> 0) ^^^ ((x >>> 1) ^^^ ((x >>> 2) ^^^ ((x >>> 3) ^^^
      ((x >>> 4) ^^^ ((x >>> 5) ^^^ ((x >>> 6) ^^^ ((x >>> 7) ^^^
      ((x >>> 8) ^^^ ((x >>> 9) ^^^ ((x >>> 10) ^^^ ((x >>> 11) ^^^
      ((x >>> 12) ^^^ ((x >>> 13) ^^^ ((x >>> 14) ^^^ (0))))))))))))))) := rfl
  rw [terms]
  simp only [fold15,Nat.shiftRight_xor_distrib,← Nat.shiftRight_add,Nat.shiftRight_zero,
    Nat.xor_zero,Nat.xor_assoc]

private theorem parity_xor (x y : ℕ) (es : List (Fin 15)) :
    foldBits (x ^^^ y) es = foldBits x es ^^^ foldBits y es := by
  induction es with
  | nil => simp [foldBits]
  | cons e es ih =>
    rw [foldBits,foldBits,foldBits,ih,Nat.shiftRight_xor_distrib]
    ac_rfl

private theorem tile_xor (w p x y : ℕ) :
    tile w (x ^^^ y) p = tile w x p ^^^ tile w y p := by
  induction p with
  | zero => rfl
  | succ p ih =>
    rw [tile,tile,tile,ih]
    apply Nat.eq_of_testBit_eq
    intro b
    simp only [Nat.testBit_or,Nat.testBit_mod_two_pow,Nat.testBit_shiftLeft,Nat.testBit_xor]
    by_cases h : b < 2^(w+p)
    · simp [h,show ¬ b ≥ 2^(w+p) by omega]
    · simp [h,show b ≥ 2^(w+p) by omega]

private def probe (w p D a : ℕ) :=
  fold15 (D &&& tile w a p) &&& tile w 1 p

private theorem probe_add (w p D x y : ℕ) :
    probe w p D (x ^^^ y) = probe w p D x ^^^ probe w p D y := by
  simp only [probe,fold15_eq,tile_xor,Nat.and_xor_distrib_left,
    parity_xor,Nat.and_xor_distrib_right]

private def basisTests (w p D : ℕ) :=
  (probe w p D 21845 == 0) && (probe w p D 26214 == 0) &&
    (probe w p D 30840 == 0) && (probe w p D 32640 == 0)

private theorem basisTests_eq (w p D : ℕ) :
    basisTests w p D = (List.finRange 16).all (fun t =>
      (probe w p D (Quotient.simplexMask t.val) == 0)) := by
  apply Bool.eq_iff_iff.mpr
  simp only [basisTests,Bool.and_eq_true,beq_iff_eq,List.all_eq_true]
  constructor
  · rintro ⟨⟨⟨a,b⟩,c⟩,d⟩ t _
    have zero : probe w p D 0 = 0 := by
      have z := probe_add w p D 0 0
      rw [Nat.xor_self,Nat.xor_self] at z
      exact z
    have pick (u : ℕ) (h : probe w p D u = 0) (flag : Bool) :
        probe w p D (if flag then u else 0) = 0 := by
      cases flag
      · exact zero
      · exact h
    rw [Quotient.simplexMask,probe_add,probe_add,probe_add,pick _ a,pick _ b,pick _ c,pick _ d]
    rfl
  · intro all
    have mem : ∀ t : Fin 16, t ∈ List.finRange 16 := by decide +kernel
    exact ⟨⟨⟨all 1 (mem 1), all 2 (mem 2)⟩, all 4 (mem 4)⟩, all 8 (mem 8)⟩

private def targetTest (w p D : ℕ) :=
  ((D &&& tile w 32767 p) == D) && basisTests w p D

private theorem targetTest_eq (w p D : ℕ) : targetTest w p D = targets w p D := by
  simp only [targetTest,targets,basisTests_eq,probe,fold15_eq,even]

private def test (r k p m : ℕ) (a : Rates) (values : Fin s → ℕ) (g : Claim s) :=
  let w := r+4
  g.points.all (fun t =>
    actual r k p m ⟨t.address,combination w p values t.combo⟩ &&
      targetTest w p t.edges && a.any (fun rate => (g.loss == rate.loss) &&
        allows rate w p t.address t.edges)) &&
  g.equations.all (fun e => (m &&& sums r k p e.cycle edges) == 0) &&
  (List.finRange s).all (fun b =>
    coefficient values g.equations b == addTargets w p g.points b) &&
  oddBits w p (terms values g.equations)

private theorem test_eq (r k p m : ℕ) (a : Rates) (values : Fin s → ℕ) :
    test r k p m a values = Claim.test r k p m a values := by
  funext g
  simp only [test,Claim.test,actual_eq,combination,mixed,broadcast_eq,allows,
    choose_eq,Common.allows,ask,sums_eq,cycleTest,addTargets_eq,targetTest_eq]

private def support (w p : ℕ) : List Target → ℕ
  | [] => 0
  | t :: ts => choose w p t.address (List.finRange w) ||| support w p ts

private theorem support_eq (w p : ℕ) (ts : List Target) :
    support w p ts = chosen w p ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih => rw [support,chosen,ask,choose_eq,ih]

private def disjoint (w p : ℕ) : List (Claim s) → ℕ → Bool
  | [], _ => true
  | t::ts, used =>
    let z := support w p t.points
    ((z &&& used) == 0) && disjoint w p ts (z ||| used)

private theorem disjoint_eq (w p : ℕ) (ts : List (Claim s)) (used : ℕ) :
    disjoint w p ts used = separated w p ts used := by
  induction ts generalizing used with
  | nil => rfl
  | cons t ts ih => simp only [disjoint,separated,Claim.support,ih,support_eq]

def check (r k : ℕ) (a : Rates) (z : Packet) :=
  decide (z.s ≤ 2^(r+4)) &&
  (List.finRange z.s).all (fun b => actual r k z.p z.mask (z.basis b)) &&
  z.claims.all (test r k z.p z.mask a (fun b => (z.basis b).value)) &&
  disjoint (r+4) z.p z.claims 0

theorem valid {r k : ℕ} {a : Rates} {z : Packet}
    (yes : check r k a z = true) : z.valid r k a = true := by
  simpa only [check,Packet.valid,actual_eq,test_eq,disjoint_eq] using yes

end Levine.LocalDoubleCut.Polar.Batch.Section.Fast
