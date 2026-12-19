import Levine.PolarBatchData
import Levine.ChartWalshSection
import Levine.LocalDoublePolarPaid

/-! A table marks the edges common to every near-optimal character on
each cut. It depends on the chart, the price and the requested loss.
Testing one target per cut space then needs a parity check and fifteen
bit masks. -/

namespace Levine.LocalDoubleCut.Polar.Batch.Section

open Anchor CutSpace QuotientBridge GradientMask PhysicalCutMasks ChartWalsh.Lanes
open ChartWalshPrice.Adaptive PhysicalCutMasks.Exterior
open GraphicMinor.Codes (fromNat)
open private selected fits from Levine.PolarBatchColumns
open private lane_and read_fold from Levine.PolarBatchProof
open private stripe edges bit read_stripe from Levine.LocalDoublePolarDual
open scoped BigOperators

set_option maxHeartbeats 1000000

variable {r k p u m : ℕ}

structure Common where
  loss : ℕ
  rows : ℕ
  col : Fin 15 → ℕ

private def Common.row (a : Common) (x : Cells r) := (a.rows >>> (16*x.val)) % 65536

def Common.valid (r k : ℕ) (cst : Certificate) (a : Common) :=
  (List.finRange (2^(r+4))).all fun x =>
    let c := cachedField (r:=r) k x
    let z := a.row (r:=r) x
    (List.finRange 15).all (fun e => !(a.col e).testBit x.val || (z.testBit e.val &&
      decide ((a.loss : ℤ) ≤ 2*cst.edge e))) &&
    (List.finRange 16).all fun t =>
      let h := c &&& Quotient.simplexMask t.val
      ((z &&& h) == z) || decide (Price.price cst h + a.loss ≤ cst.top (r:=r) x)

def Common.allows (a : Common) (w p ask D : ℕ) :=
  (List.finRange 15).all fun e =>
    let hit := ask &&& gate w p D e.val
    (hit &&& tile w (a.col e) p) == hit

private def even (w p v : ℕ) :=
  (foldBits v edges &&& tile w 1 p) == 0

def targets (w p D : ℕ) :=
  let low := tile w 32767 p
  (D &&& low == D) && (List.finRange 16).all fun t =>
    even w p (D &&& tile w (Quotient.simplexMask t.val) p)

def index (r u a : ℕ) : Cells r := fromNat (r+4) (lane (r+4) u a)
def ask (w p a : ℕ) := select w p a (List.finRange w)

theorem hit (hu : u < 2^p) (a : ℕ) :
    (ask (r+4) p a).testBit (2^(r+4)*u+(index r u a).val) = true := by
  exact selected hu _ _ _

private theorem even_of_bits (hu : u < 2^p) {v : ℕ} (h : even (r+4) p v = true) :
    parity (lane (r+4) u v) = 0 := by
  have high : (tile (r+4) 1 p).testBit (2^(r+4)*u) = true := by
    simpa using read_tile hu (Nat.two_pow_pos (r+4)) 1
  have eq := congrArg (fun x : ℕ => x.testBit (2^(r+4)*u)) (beq_iff_eq.mp h)
  dsimp only at eq
  rw [Nat.testBit_and,high,Bool.and_true,Nat.zero_testBit] at eq
  have hv := read_fold r u v edges
  rw [eq,edges,List.map_ofFn,List.sum_ofFn] at hv
  rw [read_parity,← Equiv.sum_comp numbered]
  exact hv.symm

private theorem lane_tile (hu : u < 2^p) {z : ℕ} (small : z < 32768) :
    lane (r+4) u (tile (r+4) z p) = z := by
  have hx : z < 2^(2^(r+4)) := by
    have lim : 15 ≤ 2^(r+4) := le_trans (by decide : 15 ≤ 2^4)
      (Nat.pow_le_pow_right (by decide) (by omega))
    exact lt_of_lt_of_le small (show (2:ℕ)^15 ≤ 2^(2^(r+4)) from Nat.pow_le_pow_right (by decide) lim)
  apply Nat.eq_of_testBit_eq
  intro j
  by_cases h : j < 2^(r+4)
  · rw [read_lane _ _ _ h,read_tile hu h]
  · have bound := hx.trans_le (Nat.pow_le_pow_right (by decide) (show 2^(r+4) ≤ j by omega))
    simp [lane,Nat.testBit_mod_two_pow,h,Nat.testBit_lt_two_pow bound]

private theorem narrow (hu : u < 2^p) {D : ℕ} (ok : targets (r+4) p D = true) :
    lane (r+4) u D < 2^15 := by
  have eq := congrArg (lane (r+4) u) (beq_iff_eq.mp (Bool.and_eq_true_iff.mp ok).1)
  rw [lane_and,lane_tile (r:=r) (z:=32767) hu (by decide)] at eq
  rw [←eq]
  exact Nat.and_lt_two_pow _ (by decide : 32767 < 2^15)

theorem forced (hu : u < 2^p) {a : Common} {cst : Certificate} (ok : a.valid r k cst = true)
    {addr D : ℕ} (par : targets (r+4) p D = true)
    (allow : a.allows (r+4) p (ask (r+4) p addr) D = true) :
    Price.forces cst (cst.top (index r u addr)) (cachedField k (index r u addr))
      (lane (r+4) u D) a.loss = true := by
  let x := index r u addr
  let y := lane (r+4) u D
  obtain ⟨cols,rows⟩ := Bool.and_eq_true_iff.mp
    (List.all_eq_true.mp ok x (List.mem_finRange _))
  have edge (e : Fin 15) (hj : y.testBit e.val = true) :
      (a.row x).testBit e.val = true ∧ (a.loss : ℤ) ≤ 2*cst.edge e := by
    have check := List.all_eq_true.mp allow e (List.mem_finRange _)
    have read := congrArg (fun z : ℕ => z.testBit (2^(r+4)*u+x.val)) (beq_iff_eq.mp check)
    have present : ((ask (r+4) p addr) &&& gate (r+4) p D e.val).testBit
        (2^(r+4)*u+x.val) = true := by
      rw [Nat.testBit_and,hit hu addr,read_gate hu x.isLt (fits r e),Bool.true_and]
      exact hj
    dsimp only at read
    rw [Nat.testBit_and,present,Bool.true_and,read_tile hu x.isLt] at read
    simpa only [read,Bool.not_true,Bool.false_or,Bool.and_eq_true,decide_eq_true_eq]
      using List.all_eq_true.mp cols e (List.mem_finRange _)
  have sub (j : ℕ) (hj : y.testBit j = true) : (a.row x).testBit j = true := by
    have lt : j < 15 := by
      by_contra! h
      have lim := (narrow hu par).trans_le (Nat.pow_le_pow_right (by decide) h)
      exact Bool.false_ne_true ((Nat.testBit_lt_two_pow lim).symm.trans hj)
    exact (edge ⟨j,lt⟩ hj).1
  refine Bool.and_eq_true_iff.mpr ⟨List.all_eq_true.mpr ?_,List.all_eq_true.mpr ?_⟩
  · intro e _
    cases h : (lane (r+4) u D).testBit e.val with
    | false => rfl
    | true => exact Bool.or_eq_true_iff.mpr (Or.inr (decide_eq_true (edge e h).2))
  intro t ht
  refine Bool.and_eq_true_iff.mpr ⟨beq_iff_eq.mpr ?_,?_⟩
  · have even := even_of_bits (r:=r) hu
      (List.all_eq_true.mp (Bool.and_eq_true_iff.mp par).2 t ht)
    rw [lane_and,lane_tile hu ((by decide +kernel : ∀ t : Fin 16,
      Quotient.simplexMask t.val < 32768) t)] at even
    exact even
  · apply Bool.or_eq_true_iff.mpr
    have row := Bool.or_eq_true_iff.mp (List.all_eq_true.mp rows t ht)
    by_cases paid : decide (Price.price cst (cachedField k x &&& Quotient.simplexMask t.val) + a.loss ≤ cst.top x) = true
    · exact Or.inl paid
    have eq := row.resolve_right paid
    right
    apply beq_iff_eq.mpr
    apply Nat.eq_of_testBit_eq
    intro j
    rw [Nat.testBit_and]
    cases hj : (lane (r+4) u D).testBit j with
    | false => rfl
    | true =>
      have h := congrArg (fun z : ℕ => z.testBit j) (beq_iff_eq.mp eq)
      dsimp only at h
      rw [Nat.testBit_and,sub _ hj,Bool.true_and] at h
      exact h

theorem cut_read (patterns : Patterns r) (hu : u < 2^p) (c : Cut)
    (ok : cutTest r k p m c = true) :
    let x := index r u c.address
    (lane (r+4) u m).testBit x.val = true ∧
      signBits (lane (r+4) u c.value) = signBits (cachedField k x) := by
  let x := index r u c.address
  let read := fun v : ℕ => v.testBit (2^(r+4)*u+x.val)
  have yes : (select (r+4) p c.address (List.finRange (r+4))).testBit (2^(r+4)*u+x.val) = true :=
    selected hu (r+4) c.address (List.finRange (r+4))
  obtain ⟨inside,agrees⟩ := Bool.and_eq_true_iff.mp ok
  have hm := congrArg read (beq_iff_eq.mp inside)
  dsimp only [read] at hm
  rw [Nat.testBit_and,yes,Bool.true_and,← read_lane _ _ _ x.isLt] at hm
  refine ⟨hm,?_⟩
  funext v
  obtain ⟨e,rfl⟩ := numbered.surjective v
  have h := congrArg read (beq_iff_eq.mp (List.all_eq_true.mp agrees e (List.mem_finRange e)))
  dsimp only [read] at h
  rw [Nat.testBit_and,yes,Bool.true_and,Nat.testBit_xor,read_gate hu x.isLt (fits r e),
    read_tile hu x.isLt,Nat.zero_testBit] at h
  have same := (by decide : ∀ a b : Bool, (a ^^ b) = false → a = b) _ _ h
  rw [cachedField_eq,field_read,←read_stripe patterns,signBits,cutBits,
    numbered.symm_apply_apply,same]
  rfl

end Levine.LocalDoubleCut.Polar.Batch.Section

/-! Each target in a batch is a binary combination of a short common
list of cuts. Linearity of the lift lets us test sums of endpoint
coefficients in these coordinates even if the list is dependent. -/

namespace Levine.LocalDoubleCut.Polar.Batch.Section

open Anchor CutSpace QuotientBridge GradientMask GradientCutIndex Finset FiniteGame
open private bits_list bits_zero from Levine.GradientCutIndex
open private lane_xor lane_zero from Levine.PolarBatchProof
open scoped BigOperators

set_option maxHeartbeats 1000000

variable {s w p u n : ℕ}

structure Target where
  address : ℕ
  combo : ℕ
  edges : ℕ

def mixed (w p : ℕ) (values : Fin s → ℕ) (code : ℕ) :=
  xorList (List.ofFn fun a => gate w p code a.val &&& values a)

def contribution (w p : ℕ) : List Target → Fin s → ℕ
  | [], _ => 0
  | t::ts, a => (gate w p t.combo a.val &&& t.edges) ^^^ contribution w p ts a

private theorem gated (hu : u < 2^p) {a : ℕ} (ha : a < 2^w) (z x : ℕ) :
    lane w u (gate w p z a &&& x) = if (lane w u z).testBit a then lane w u x else 0 := by
  apply Nat.eq_of_testBit_eq
  intro b
  by_cases hb : b < 2^w
  · rw [read_lane _ _ _ hb,Nat.testBit_and,read_gate hu hb ha]
    cases h : (lane w u z).testBit a <;> simp [read_lane _ _ _ hb]
  · split <;> simp [lane,Nat.testBit_mod_two_pow,hb]

private theorem lane_list (w u : ℕ) (xs : List ℕ) :
    lane w u (xorList xs) = xorList (xs.map (lane w u)) := by
  induction xs with
  | nil => exact lane_zero _ _
  | cons h t ih =>
    rw [List.map_cons]
    change lane w u (h ^^^ xorList t) = _ ^^^ xorList (t.map (lane w u))
    rw [lane_xor,ih]

private theorem mixed_read (hu : u < 2^p) (hs : s ≤ 2^w) (values : Fin s → ℕ) (code : ℕ) :
    signBits (lane w u (mixed w p values code)) =
      ∑ a, if (lane w u code).testBit a.val then signBits (lane w u (values a)) else 0 := by
  funext v
  rw [mixed,lane_list,List.map_ofFn,bits_list,List.map_ofFn,List.sum_ofFn,sum_apply]
  apply sum_congr rfl
  intro a _
  dsimp only [Function.comp_apply]
  rw [gated hu (a.isLt.trans_le hs)]
  cases h : (lane w u code).testBit a.val <;> simp [bits_zero]

theorem transfer (hu : u < 2^p) (hs : s ≤ 2^w)
    (i : Point → Fin n) (B : SectionMap n) (values : Fin s → ℕ) (ts : List Target) :
    ∑ a, pairing (lane w u (contribution w p ts a)) (B (signBits (lane w u (values a))) ∘ i) =
    (ts.map fun t => pairing (lane w u t.edges)
      (B (signBits (lane w u (mixed w p values t.combo))) ∘ i)).sum := by
  induction ts with
  | nil => simp [contribution,lane_zero,pairing_zero]
  | cons t ts ih =>
    simp only [contribution,lane_xor,add_pairing,sum_add_distrib,ih,List.map_cons,List.sum_cons]
    refine congrArg (fun x : Bit => x + (ts.map fun b => pairing (lane w u b.edges)
      (B (signBits (lane w u (mixed w p values b.combo))) ∘ i)).sum) ?_
    have step (a : Fin s) :
        pairing (lane w u (gate w p t.combo a.val &&& t.edges))
          (B (signBits (lane w u (values a))) ∘ i) =
        pairing (lane w u t.edges)
          (B (if (lane w u t.combo).testBit a.val then signBits (lane w u (values a)) else 0) ∘ i) := by
      rw [gated hu (a.isLt.trans_le hs)]
      cases h : (lane w u t.combo).testBit a.val <;> simp [bits_zero,pairing]
    simp_rw [step]
    rw [mixed_read hu hs]
    simp only [pairing,Function.comp_apply,map_sum,Finset.sum_apply,Finset.mul_sum]
    exact sum_comm

end Levine.LocalDoubleCut.Polar.Batch.Section

/-! Verify several independent sums of endpoint equations in parallel.
An odd constant forces an odd pairing with at least one marked target.
The common-edge table then bounds the loss at that cut. -/

namespace Levine.LocalDoubleCut.Polar.Batch.Section

open Anchor CutSpace QuotientBridge GradientMask Finset FiniteGame
open SpaceCensus PhysicalCutMasks PhysicalCutMasks.Exterior
open ChartWalshPrice.Adaptive
open private combine coefficient literal from Levine.LocalDoublePolar
open private extract read_coefficient read_terms from Levine.PolarBatchProof
open scoped BigOperators

set_option maxHeartbeats 1000000

variable {s r k p u m n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

abbrev Rates := List Common

structure Claim (s : ℕ) where
  loss : ℕ
  points : List Target
  equations : List (Equation s)

private def chosen (w p : ℕ) : List Target → ℕ
  | [] => 0
  | t :: ts => ask w p t.address ||| chosen w p ts

def Claim.support (g : Claim s) (w p : ℕ) := chosen w p g.points

private theorem covers (hu : u < 2^p) (r : ℕ)
    {t : Target} {ts : List Target} (mem : t ∈ ts) :
    (lane (r+4) u (chosen (r+4) p ts)).testBit (index r u t.address).val = true := by
  rw [read_lane _ _ _ (index r u t.address).isLt]
  induction ts with
  | nil => contradiction
  | cons b bs ih =>
    rw [chosen,Nat.testBit_or]
    rcases List.mem_cons.mp mem with eq | h
    · rw [eq,hit hu _,Bool.true_or]
    · rw [ih h,Bool.or_true]

def Claim.test (r k p m : ℕ) (a : Rates) (values : Fin s → ℕ) (g : Claim s) :=
  let w := r+4
  g.points.all (fun t =>
    cutTest r k p m ⟨t.address,mixed w p values t.combo⟩ &&
      targets w p t.edges && a.any (fun rate => (g.loss == rate.loss) &&
        rate.allows w p (ask w p t.address) t.edges)) &&
  g.equations.all (fun e => cycleTest r k p m e.cycle) &&
  (List.finRange s).all (fun b =>
    coefficient values g.equations b == contribution w p g.points b) &&
  oddBits w p (terms values g.equations)

private theorem some_odd (ts : List Target) (F : Target → Bit)
    (one : (ts.map F).sum = 1) : ∃ t ∈ ts, F t ≠ 0 := by
  by_contra! none
  have zero : (ts.map F).sum = 0 := by
    clear one
    induction ts with
    | nil => rfl
    | cons t ts ih =>
      rw [List.map_cons,List.sum_cons,none t List.mem_cons_self,
        ih (fun b h => none b (List.mem_cons_of_mem _ h)),add_zero]
  exact zero_ne_one (zero.symm.trans one)

theorem Claim.earned (patterns : Patterns r)
    (hu : u < 2^p) (hs : s ≤ 2^(r+4))
    (rep : Represents r k (lane (r+4) u m) i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (B : SectionMap n)
    (cuts : ∀ x : Cells r, (lane (r+4) u m).testBit x.val = true →
      signBits (cachedField k x) = cutMap i j (B (signBits (cachedField k x))))
    {a : Rates} {cst : Certificate} (rates : a.all (Common.valid r k cst) = true)
    (bound : ∀ (x : Cells r) (t : Fin 16),
      Price.price cst (cachedField k x &&& Quotient.simplexMask t.val) ≤ cst.top x)
    (values : Fin s → ℕ)
    (realized : ∀ b, signBits (lane (r+4) u (values b)) =
      cutMap i j (B (signBits (lane (r+4) u (values b)))))
    (g : Claim s) (ok : g.test r k p m a values = true) :
    ∃ x : Members r (lane (r+4) u m),
      (lane (r+4) u (g.support (r+4) p)).testBit x.val.val = true ∧
      2*(g.loss : ℤ) ≤ 2*cst.top x.val -
        Price.pair cst i j f (B (signBits (cachedField k x.val))) := by
  simp only [Claim.test,Bool.and_eq_true] at ok
  obtain ⟨⟨⟨points,cycles⟩,cancel⟩,odd⟩ := ok
  let c := fun b => lane (r+4) u (values b)
  let es := g.equations.map (extract (r+4) u)
  have good (e : Equation s) (he : e ∈ es) : Cycle i j e.cycle := by
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp he
    exact cycle_of_test patterns hu rep chart rank _ (List.all_eq_true.mp cycles q hq)
  have eq (b : Fin s) : coefficient c es b =
      lane (r+4) u (contribution (r+4) p g.points b) := by
    rw [show coefficient c es b = _ from read_coefficient (r+4) u values g.equations b]
    exact congrArg (lane (r+4) u) (beq_iff_eq.mp (List.all_eq_true.mp cancel b (List.mem_finRange b)))
  have one : (es.map (literal c)).sum = 1 :=
    (read_terms (r+4) u values g.equations).trans (odd_of_bits hu odd)
  have total := combine i j c (fun b => B (signBits (lane (r+4) u (values b)))) realized es good
  simp only [eq,one] at total
  rw [transfer hu hs i B values g.points] at total
  obtain ⟨t,mem,bad⟩ := some_odd g.points _ total
  have tested := List.all_eq_true.mp points t mem
  simp only [Bool.and_eq_true] at tested
  let x := index r u t.address
  have addr := cut_read patterns hu
    (⟨t.address,mixed (r+4) p values t.combo⟩ : Cut) tested.1.1
  have inside : (lane (r+4) u m).testBit x.val = true := addr.1
  have actual : signBits (lane (r+4) u (mixed (r+4) p values t.combo)) =
      signBits (cachedField k x) := addr.2
  rw [actual] at bad
  obtain ⟨rate,member,check⟩ := List.any_eq_true.mp tested.2
  obtain ⟨amount,allow⟩ := Bool.and_eq_true_iff.mp check
  have valid := List.all_eq_true.mp rates rate member
  refine ⟨⟨x,inside⟩,covers hu r mem,le_sub_iff_add_le.mpr ?_⟩
  rw [add_comm,beq_iff_eq.mp amount]
  exact Price.signed_loss cst (bound x) _ (cuts x inside)
    (.inr ⟨forced hu valid tested.1.2 allow,bad⟩)

end Levine.LocalDoubleCut.Polar.Batch.Section

/-! Store a price table by binary planes. Their intersection counts
with one physical mask recover the whole sum needed for the budget.
A ledger can be shared by every packet using the same price. -/
namespace Levine.LocalDoubleCut.Polar.Batch.Section

open PhysicalCutMasks PhysicalCutMasks.Exterior GraphCutSpan ChartWalshPrice.Adaptive Finset
open private bit_intersection from Levine.GraphSpanPrices
open private countBits countBits_eq from Levine.ChartWalshSection
open scoped BigOperators

set_option maxHeartbeats 1200000

variable {r k : ℕ}

private def units (x : ℕ) : List ℕ → ℕ
  | [] => 0
  | p :: ps => bit p x + 2 * units x ps

private def sumOver (r m : ℕ) : List ℕ → ℕ
  | [] => 0
  | p :: ps => countBits r (m &&& p) + 2 * sumOver r m ps

private theorem count (r m : ℕ) :
    countBits r m = ∑ x : Cells r, bit m x.val := by
  have eq : 8*2^(r+1) = 2^(r+4) :=
    (Nat.mul_comm 8 _).trans (pow_add 2 (r+1) 3).symm
  rw [countBits_eq,pop_fin,eq]

private theorem sumOver_eq (r m : ℕ) (ps : List ℕ) :
    sumOver r m ps = ∑ x : Cells r, bit m x.val * units x.val ps := by
  induction ps with
  | nil => simp [sumOver,units]
  | cons p ps ih =>
    simp only [sumOver, count, bit_intersection, units, ih, mul_add, sum_add_distrib,
      mul_left_comm (bit m _), mul_sum]

def scoreCheck (r : ℕ) (cst : Certificate) (ps : List ℕ) :=
  (List.finRange (2^(r+4))).all fun x => (units x.val ps : ℤ) == cst.top (r:=r) x

/-- Keep arithmetic out of the generated structure eliminators. -/
structure VerifiedTest (test : Bool) : Prop where
  holds : test = true

structure Ledger (r k : ℕ) where
  price : Certificate
  rates : Rates
  scores : List ℕ
  shape : VerifiedTest (ChartWalshPrice.shape r (fastColumn r k) price)
  valid : VerifiedTest (rates.all (Common.valid r k price))
  read : VerifiedTest (scoreCheck r price scores)

def Ledger.gain (a : Ledger r k) (m : ℕ) : ℤ :=
  16*(countBits r m : ℤ)*a.price.mass - 5*(sumOver r m a.scores : ℤ)

theorem Ledger.gain_eq (a : Ledger r k) (m : ℕ) :
    a.gain m = a.price.gain (r:=r) m := by
  have read (x : Cells r) : (units x.val a.scores : ℤ) = a.price.top x :=
    beq_iff_eq.mp (List.all_eq_true.mp a.read.holds x (List.mem_finRange _))
  rw [gain,count,sumOver_eq,Certificate.gain,List.sum_ofFn]
  simp only [Nat.cast_sum,Nat.cast_mul,Finset.mul_sum,Finset.sum_mul,←sum_sub_distrib]
  apply sum_congr rfl
  intro x _
  rw [read]
  cases h : m.testBit x.val <;> simp [GraphCutSpan.bit,h]

end Levine.LocalDoubleCut.Polar.Batch.Section

/-! A single packed proof pays for many different physical masks. A hint
picks a packet and a lane. The lane must have exactly the actual mask,
and its disjoint conflicts must cover the excess in the cut scores. -/

namespace Levine.LocalDoubleCut.Polar.Batch.Section

open Anchor CutSpace QuotientBridge GradientMask Finset FiniteGame
open SpaceCensus PhysicalCutMasks PhysicalCutMasks.Exterior
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot GraphCutSpan
open private distinct_sum from Levine.LocalDoublePolarSum
open private lane_and lane_zero from Levine.PolarBatchProof
open private cap read_gain from Levine.LocalDoublePolarPaid
open scoped BigOperators

set_option maxHeartbeats 1000000

variable {s r k u n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

structure Packet where
  p : ℕ
  mask : ℕ
  s : ℕ
  basis : Fin s → Cut
  claims : List (Claim s)

private def separated (w p : ℕ) : List (Claim s) → ℕ → Bool
  | [], _ => true
  | t::ts, used => ((t.support w p &&& used) == 0) && separated w p ts (t.support w p ||| used)

private def entry (r p u : ℕ) (t : Claim s) : Group r :=
  ⟨0,Fin.elim0,Fin.elim0,[],t.loss,lane (r+4) u (t.support (r+4) p)⟩

private theorem lane_or (w u x y : ℕ) :
    lane w u (x ||| y) = lane w u x ||| lane w u y := by
  apply Nat.eq_of_testBit_eq
  intro b
  simp only [lane,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,Nat.testBit_or]
  cases decide (b < 2^w) <;> simp

private theorem separate (r p u : ℕ) (ts : List (Claim s)) (used : ℕ)
    (ok : separated (r+4) p ts used = true) :
    distinct (ts.map (entry r p u)) (lane (r+4) u used) = true := by
  induction ts generalizing used with
  | nil => rfl
  | cons t ts ih =>
    obtain ⟨disj,next⟩ := Bool.and_eq_true_iff.mp ok
    have zero := congrArg (lane (r+4) u) (beq_iff_eq.mp disj)
    rw [lane_and,lane_zero] at zero
    have later := ih _ next
    rw [lane_or] at later
    exact Bool.and_eq_true_iff.mpr ⟨beq_iff_eq.mpr zero,later⟩

def Packet.valid (r k : ℕ) (a : Rates) (z : Packet) :=
  let w := r+4
  decide (z.s ≤ 2^w) &&
  (List.finRange z.s).all (fun b => cutTest r k z.p z.mask (z.basis b)) &&
  z.claims.all (Claim.test r k z.p z.mask a (fun b => (z.basis b).value)) &&
  separated w z.p z.claims 0

def Packet.price (z : Packet) := (z.claims.map Claim.loss).sum

theorem Packet.rejects (patterns : Patterns r) (a : Ledger r k)
    (z : Packet) (ok : z.valid r k a.rates = true) (hu : u < 2^z.p)
    (rep : Represents r k (lane (r+4) u z.mask) i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (budget : 0 ≤ a.gain (lane (r+4) u z.mask) + 5*(z.price : ℤ))
    (high : GraphRelabel.High i j f) : False := by
  obtain ⟨positive,bound⟩ := cap patterns a.price a.shape.holds
  obtain ⟨B,cuts,large⟩ := Price.weighted_pairs a.price positive rep chart rank high
  let T (x : Cells r) := B (signBits (cachedField k x))
  let gs := z.claims.map (entry r z.p u)
  let m := lane (r+4) u z.mask
  let slack (x : Members r m) := 2*a.price.top x.val - Price.pair a.price i j f (T x.val)
  have pos (x : Members r m) : 0 ≤ slack x := by
    apply sub_nonneg.mpr
    have h := Price.signed_loss (f:=f) a.price (D:=0) (L:=0) (bound x.val) _
      (cuts x.val x.property) (.inl rfl)
    simpa only [Nat.cast_zero,mul_zero,add_zero] using h
  simp only [Packet.valid,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨⟨⟨size,real⟩,claims⟩,disj⟩ := ok
  let values := fun b => (z.basis b).value
  have realized (b : Fin z.s) : signBits (lane (r+4) u (values b)) =
      cutMap i j (B (signBits (lane (r+4) u (values b)))) := by
    have test := cut_read patterns hu (z.basis b) (List.all_eq_true.mp real b (List.mem_finRange _))
    rw [show signBits (lane (r+4) u (values b)) = _ from test.2]
    exact cuts _ test.1
  have each (g : Group r) (hg : g ∈ gs) :
      ∃ x : Members r m, g.support.testBit x.val.val = true ∧ 2*(g.loss : ℤ) ≤ slack x := by
    obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hg
    exact Claim.earned patterns hu size rep chart rank B cuts a.valid.holds bound values realized
      t (List.all_eq_true.mp claims t ht)
  have separate' := separate r z.p u z.claims 0 disj
  rw [lane_zero] at separate'
  have cost := distinct_sum slack pos gs each 0 separate'
  have amount : (gs.map Group.loss).sum = z.price := by
    unfold gs
    rw [List.map_map]
    rfl
  simp only [amount,Nat.zero_testBit,Bool.false_eq_true,if_false,slack,
    sum_sub_distrib,←Finset.mul_sum] at cost
  rw [Ledger.gain_eq,read_gain] at budget
  dsimp only [T,m] at cost
  linarith only [cost,budget,large]

structure Block (r k : ℕ) where
  ledger : Ledger r k
  packet : Packet
  proof : VerifiedTest (packet.valid r k ledger.rates)

def guard (bank : List (Block r k)) (pointer m : ℕ) : Bool :=
  let u := pointer % 1024
  bank[pointer / 1024]?.any fun b =>
    decide (u < 2^b.packet.p) && (lane (r+4) u b.packet.mask == m) &&
      decide (0 ≤ b.ledger.gain m + 5*(b.packet.price : ℤ))

theorem safe (patterns : Patterns r) (bank : List (Block r k)) :
    Spaces.Safe r k (guard bank) := by
  intro n i j _ _ chart rank ptr m rep yes f high
  cases e : bank[ptr / 1024]? with
  | none => simp [guard,e] at yes
  | some b =>
    simp only [guard,e,Option.any_some,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at yes
    obtain ⟨⟨hu,eq⟩,budget⟩ := yes
    rw [←eq] at rep budget
    exact (b.packet.rejects patterns b.ledger b.proof.holds hu rep chart rank budget high).elim

end Levine.LocalDoubleCut.Polar.Batch.Section
