import Levine.GradientCutIndex

/-! A binary relation among graph edges annihilates every cut. Apply
that relation to the pointwise product of two vertex words. The resulting
equation is linear in the bits at the first endpoint of each edge.
Adding several such equations can force odd parity on one of a short
list of cuts. Nothing about a particular graph representation is used. -/
namespace Levine.LocalDoubleCut.Polar

open Anchor CutSpace QuotientBridge GradientMask Finset
open private bits_xor from Levine.GradientCutIndex
open private pop_eq_sum from Levine.QuotientCoding
open scoped BigOperators

def pairing (mask : ℕ) (x : Point → Bit) : Bit :=
  ∑ v, signBits mask v * x v

def parity (mask : ℕ) : Bit := Quotient.pop15 mask

private theorem split_and (x y : ℕ) (v : Point) :
    signBits (x &&& y) v = signBits x v * signBits y v := by
  simp only [signBits,cutBits,Nat.testBit_and]
  exact (by decide : ∀ p q : Bool, (if p && q then (1 : Bit) else 0) =
    (if p then 1 else 0) * (if q then 1 else 0)) _ _

theorem read_parity (x : ℕ) : parity x = ∑ v, signBits x v := by
  rw [←Equiv.sum_comp numbered (fun v => signBits x v)]
  have cast : parity x = ((Quotient.pop15 x : ℤ) : Bit) := by simp [parity]
  rw [cast, Quotient.pop15, pop_eq_sum, Int.cast_sum]
  apply sum_congr rfl
  intro e _
  simp only [signBits,cutBits,numbered.symm_apply_apply,indicator]
  cases x.testBit e.val <;> simp

theorem pairing_read (d c : ℕ) : pairing d (signBits c) = parity (d &&& c) := by
  simp only [read_parity, pairing, split_and]

theorem pairing_zero (x : Point → Bit) : pairing 0 x = 0 := by
  simp [pairing,signBits,cutBits]

theorem add_pairing (a b : ℕ) (x : Point → Bit) :
    pairing (a ^^^ b) x = pairing a x + pairing b x := by
  simp only [pairing, bits_xor, add_mul, sum_add_distrib]

variable {n s : ℕ} (i j : Point → Fin n)

def Cycle (h : ℕ) : Prop := ∀ X, pairing h (cutMap i j X) = 0

theorem product (X Y : Observations n) (a b h : ℕ)
    (ha : signBits a = cutMap i j X) (hb : signBits b = cutMap i j Y)
    (hc : Cycle i j h) :
    pairing (h &&& b) (X ∘ i) + pairing (h &&& a) (Y ∘ i) =
      parity (h &&& a &&& b) := by
  have step : ∀ m x y u v : Bit,
      m*(u+v)*x + m*(x+y)*u = m*(x+y)*(u+v) + m*(x*u+y*v) := by decide
  have z := hc (fun t => X t * Y t)
  rw [←add_zero (parity _), ←z]
  simp only [pairing,read_parity,split_and,ha,hb,Function.comp_apply,←sum_add_distrib]
  apply sum_congr rfl
  intro v _
  exact step (signBits h v) (X (i v)) (X (j v)) (Y (i v)) (Y (j v))

structure Equation (s : ℕ) where
  left : Fin s
  right : Fin s
  cycle : ℕ

variable (cuts : Fin s → ℕ)

private def piece (e : Equation s) (a : Fin s) :=
  (if e.left = a then e.cycle &&& cuts e.right else 0) ^^^
  (if e.right = a then e.cycle &&& cuts e.left else 0)

private def literal (e : Equation s) :=
  parity (e.cycle &&& cuts e.left &&& cuts e.right)

private def coefficient : List (Equation s) → Fin s → ℕ
  | [], _ => 0
  | e::es, a => piece cuts e a ^^^ coefficient es a

def conflict (dual : ℕ → Bool) (targets : Fin s → ℕ) (es : List (Equation s)) :=
  es.all (fun e => dual e.cycle) &&
  ((es.map (literal cuts)).sum == (1 : Bit)) &&
  (List.finRange s).all fun a => coefficient cuts es a == targets a

private theorem combine (X : Fin s → Observations n)
    (hc : ∀ a, signBits (cuts a) = cutMap i j (X a))
    (es : List (Equation s)) (good : ∀ e ∈ es, Cycle i j e.cycle) :
    (∑ a, pairing (coefficient cuts es a) (X a ∘ i)) = (es.map (literal cuts)).sum := by
  induction es with
  | nil => simp [coefficient,pairing_zero]
  | cons e es ih =>
    have later := ih fun q h => good q (List.mem_cons_of_mem _ h)
    simp only [coefficient, add_pairing, sum_add_distrib, later, List.map_cons, List.sum_cons]
    have select (t : Fin s) (w : ℕ) :
        (∑ a, pairing (if t = a then w else 0) (X a ∘ i)) = pairing w (X t ∘ i) := by
      rw [Finset.sum_eq_single t]
      · simp only [if_true]
      · intro a _ h
        simp [Ne.symm h,pairing_zero]
      · simp
    rw [show (∑ a, pairing (piece cuts e a) (X a ∘ i)) = literal cuts e from ?_]
    simp only [piece,add_pairing,sum_add_distrib,select]
    exact product i j _ _ _ _ _ (hc _) (hc _) (good _ List.mem_cons_self)

theorem odd {dual : ℕ → Bool} (sound : ∀ h, dual h = true → Cycle i j h)
    (X : Fin s → Observations n) (hc : ∀ a, signBits (cuts a) = cutMap i j (X a))
    {targets : Fin s → ℕ} {es : List (Equation s)}
    (ok : conflict cuts dual targets es = true) :
    ∃ a, pairing (targets a) (X a ∘ i) ≠ 0 := by
  simp only [conflict, Bool.and_eq_true, beq_iff_eq] at ok
  have h := combine i j cuts X hc es (fun e he => sound _ (List.all_eq_true.mp ok.1.1 e he))
  have eq (a : Fin s) : coefficient cuts es a = targets a :=
    beq_iff_eq.mp (List.all_eq_true.mp ok.2 a (List.mem_finRange a))
  by_contra! none
  simp only [eq, none, sum_const_zero, ok.1.2] at h
  exact zero_ne_one h

end Levine.LocalDoubleCut.Polar
