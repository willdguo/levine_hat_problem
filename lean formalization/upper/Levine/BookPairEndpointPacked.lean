import Levine.BookPairEndpointFamily
import Levine.BookPairProjectedPhysical

/-! Three integer comparisons pay the pointwise hypotheses of
`EndpointFamily.supported`. Their packed vectors have one group of
sixteen sign classes for each word, independent of both endpoints. -/

namespace Levine.BookPair.PriceSearch.EndpointFamily
open Anchor CutSpace FiniteGame SevenProduct Finset Projected
open private packed_score score_bound old_bits oldWord oriented from Levine.BookPairProjectedPhysical
open scoped BigOperators Classical
set_option maxHeartbeats 1500000

def offsetPlane (m : ℕ) (axis : Fin 3) (u : Square) (plane : ℤ) (r : Fin 3) : ℤ :=
  plane + 96 * ((r.val : ℤ) - 1) * spread 16 (maskSign axis u) m

def accepts (m : ℕ) (axis : Fin 3) (u : Square) (plane : ℤ) (r : Fin 3) (x : ℕ) : Bool :=
  dominates m ((fill16 (x &&& (1048575 * sparseUnit 16 m)) : ℤ) - offsetPlane m axis u plane r)

noncomputable def decoded {m : ℕ} (x : Fin 3 → ℕ) (w : Word m) (r : Fin 3) : ℤ :=
  (Rectangular.peak 16 1048575 (x r) ((uniformWords m).symm w) : ℤ) - 262144

private theorem spread_sign (m : ℕ) (a : Fin 3) (u : Square) :
    Rectangular.matrix (fun (_ : Fin (2^m)) => Projected.phase a u) = spread 16 (maskSign a u) m := by
  simp only [Rectangular.matrix, packed_sign, Rectangular.spread_eq, Rectangular.units,
    Rectangular.sparse, Block.lanes, Nat.cast_sum,
    one_mul, Nat.cast_pow, Finset.mul_sum]

private theorem below_peak {m : ℕ} (f : Fin (2^m) → Fin 16 → ℤ) (raw : ℤ) (x : ℕ)
    (code : Rectangular.matrix f = raw) (small : ∀ w c, |f w c| ≤ 200000000)
    (checked : dominates m ((fill16 (x &&& (1048575 * sparseUnit 16 m)) : ℤ) - raw) = true)
    (w : Fin (2^m)) (c : Fin 16) : f w c ≤ (Rectangular.peak 16 1048575 x w : ℤ) := by
  let cap := Rectangular.peak (n := 2^m) 16 1048575 x
  apply Rectangular.dominates (fun v (_ : Fin 16) => (cap v : ℤ)) f _ _ w c
  · intro v j
    have lo := abs_le.mp (small v j)
    have hi := Rectangular.peak_le (n := 2^m) (k := 16) (l := 1048575) x (by decide) v
    dsimp only [cap, Packed.marker]
    omega
  · rw [Rectangular.broadcast, code, ← Rectangular.choose_repr 1048575 x (by decide),
        Packed.accepted, Rectangular.guard_eq, ← flat_eq]
    rw [Rectangular.sparseUnit_eq] at checked
    simpa only [dominates, hi, fill16_eq, Nat.cast_mul, Packed.marker, Rectangular.choose] using checked

theorem bounds_of_checked (D : Diagram) (ts : List Projected.Edge) (u : Square)
    (p base : ℕ) (model : Bounded D base) (hp : p ≤ 128) (len : ts.length ≤ 8)
    (x : Fin 3 → ℕ)
    (ok : ∀ r, accepts (PriceSearch.width D (ts.map numericEdge)) D.axis u
      (Projected.data D.count D.axis (baseline D.count base) ts p) r (x r) = true) :
    Bounds (core_le D (ts.map numericEdge)) (ts.map numericEdge) u p (decoded x) := by
  let m := PriceSearch.width D (ts.map numericEdge)
  intro w i r
  obtain ⟨w, rfl⟩ := (uniformWords m).surjective w
  obtain ⟨c, d, rfl⟩ := covers D.axis i
  let s : ℤ := 96 * ((r.val : ℤ) - 1)
  let f := fun (v : Fin (2^m)) (j : Fin 16) =>
    (262144 + Projected.score D ts p base v j) + s * Projected.phase D.axis u j
  have code : Rectangular.matrix f =
      offsetPlane m D.axis u (Projected.data D.count D.axis (baseline D.count base) ts p) r := by
    unfold f
    rw [Rectangular.add, packed_score D ts p base model, Rectangular.mul, spread_sign]
    rfl
  have small (v : Fin (2^m)) (j : Fin 16) : |f v j| ≤ 200000000 := by
    apply (abs_add_le _ _).trans
    have h := score_bound D ts p base hp len model v j
    have hs : |s| ≤ 96 :=
      (by decide : ∀ t : Fin 3, |96 * ((t.val : ℤ) - 1)| ≤ 96) r
    rw [abs_mul, Projected.phase, Block.sign_abs, mul_one]
    omega
  have major := below_peak f _ (x r) code small (ok r) w c
  have basic : common (core_le D (ts.map numericEdge)) (ts.map numericEdge) p
      (uniformWords m w) (state D.axis d c) ≤ Projected.score D ts p base w c := by
    change localScore D (ts.map numericEdge) p (binaryWord _ w) _ ≤ _
    unfold localScore Projected.score
    rw [old_bits]
    simp only [List.map_map, signs_equal]
    exact add_le_add_left (mul_le_mul_of_nonneg_left
      (model.dominates (oldWord D.count w) c d) (Int.natCast_nonneg p)) _
  unfold decoded
  rw [Equiv.symm_apply_apply, signs_equal, ← mul_assoc]
  dsimp only [f] at major
  exact (add_le_add_right basic (s * Projected.phase D.axis u c)).trans (by omega)

end Levine.BookPair.PriceSearch.EndpointFamily

/-! Select one of the three packed caps independently in every input
word. The ticket-specific calculation is a Boolean mask and a sum. -/

namespace Levine.BookPair.PriceSearch.EndpointFamily
open Anchor CutSpace FiniteGame SevenProduct Finset Projected Rectangular
open private sparse_mask from Levine.BookPairRectFields
open private wordSum from Levine.BookPairProjectedBudget
open scoped BigOperators Classical
set_option maxHeartbeats 1500000

def endpointMask (m a : ℕ) : ℕ := (column 16 1048575 m a).toNat

def mixCaps (z p q a b : ℕ) : ℕ :=
  z ^^^ ((((z ^^^ p) &&& a) ^^^ ((z ^^^ q) &&& b)) &&& (a ^^^ b))

def selectCaps (m a b : ℕ) (x : Fin 3 → ℕ) : ℕ :=
  mixCaps (x 1) (x 2) (x 0) (endpointMask m a) (endpointMask m b)

private theorem xor_digit (x y i : ℕ) :
    Packed.digit (x ^^^ y) i = Packed.digit x i ^^^ Packed.digit y i := by
  have e : Packed.wordBase^i = 2^(32*i) := by rw [pow_mul]; rfl
  unfold Packed.digit
  rw [e, ← Nat.shiftRight_eq_div_pow, ← Nat.shiftRight_eq_div_pow,
      ← Nat.shiftRight_eq_div_pow, Nat.shiftRight_xor_distrib]
  exact Nat.xor_mod_two_pow (n:=32)

private theorem mix_eq (x : Fin 3 → ℕ) (l : ℕ) (a b : Bool) :
    (mixCaps (x 1) (x 2) (x 0) (if a then l else 0) (if b then l else 0) &&& l) =
      (x (difference a b) &&& l) := by
  cases a <;> cases b <;>
    simp [mixCaps, difference, Nat.and_assoc, Nat.and_xor_distrib_right, ← Nat.xor_assoc]

private theorem read_mask (m a : ℕ) (w : Fin (2^m)) :
    Packed.digit (endpointMask m a) (16 * w.val) = if w.val.testBit a then 1048575 else 0 := by
  let f := fun i : Fin (2^m) => if i.val.testBit a then (1048575 : ℕ) else 0
  have enc : column 16 1048575 m a = (sparse 16 f : ℤ) := by
    rw [column_series]
    simp [series, sparse, Block.lanes, f]
  rw [endpointMask, enc, Int.toNat_natCast, sparse_flat]
  let i := finProdFinEquiv (w,(0 : Fin 16))
  have low : i.modNat = 0 := congrArg Prod.snd (finProdFinEquiv.symm_apply_apply (w,(0:Fin 16)))
  have high : i.divNat = w := congrArg Prod.fst (finProdFinEquiv.symm_apply_apply (w,(0:Fin 16)))
  have atWord : i.val = 16 * w.val := by change (0:Fin 16).val+16*w.val=_; simp
  rw [← atWord, Block.digit_lanes _ _ i, if_pos low, high]
  intro j
  dsimp only [f]
  split_ifs <;> decide

theorem select_peak {m : ℕ} (x : Fin 3 → ℕ) (a b : Fin m) (w : Fin (2^m)) :
    peak 16 1048575 (selectCaps m a.val b.val x) w =
    peak 16 1048575 (x (difference (binaryWord m w a) (binaryWord m w b))) w := by
  let i := finProdFinEquiv (w,(0 : Fin 16))
  have low : i.modNat = 0 := congrArg Prod.snd (finProdFinEquiv.symm_apply_apply (w,(0:Fin 16)))
  have atWord : i.val = 16 * w.val := by change (0:Fin 16).val+16*w.val=_; simp
  have mask : Packed.digit (1048575 * units 16 (2^m)) (16*w.val) = 1048575 := by
    rw [← atWord, sparse_mask _ _ (by decide) i, if_pos low]
  simp only [peak, Rectangular.choose, Block.digit_and, mask]
  simp only [selectCaps, mixCaps, xor_digit, Block.digit_and, read_mask]
  exact mix_eq (fun j => Packed.digit (x j) (16*w.val)) 1048575 (w.val.testBit a.val) (w.val.testBit b.val)

def totalCeiling (m a b : ℕ) (x : Fin 3 → ℕ) : ℤ :=
  (fold m (selectCaps m a b x &&& (1048575 * sparseUnit 16 m)) : ℤ) - 262144 * inputCount m

theorem twiceCost_le {m : ℕ} (hm : m ≤ 16) (x : Fin 3 → ℕ) (a b : Fin m) :
    twiceCost (decoded x) a b ≤ 2 * totalCeiling m a.val b.val x := by
  rw [twiceCost_eq]
  apply mul_le_mul_of_nonneg_left _ (by decide : (0 : ℤ) ≤ 2)
  rw [← (uniformWords m).sum_comp]
  simp only [decoded,Equiv.symm_apply_apply]
  rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  have bound := wordSum hm (selectCaps m a.val b.val x)
  simp only [select_peak] at bound
  unfold totalCeiling
  rw [sparseUnit_eq, mul_comm (262144 : ℤ)]
  apply sub_le_sub <;> try exact le_rfl
  exact_mod_cast bound

def approved (m p : ℕ) (x : Fin 3 → ℕ) (a b : ℕ) (ceiling : ℤ) : Bool :=
  decide (unit * (5 * totalCeiling m (a%m) (b%m) x - 1344 * (p : ℤ) * inputCount m) ≤
    ceiling * inputCount m)

theorem supported_of_approved {m : ℕ} (D : Diagram) (h : D.count ≤ m) (hm : m ≤ 16)
    (pre post : List Books.EdgeSearch.PrefixEdge) (u : Square)
    (p : ℕ) (hp : 2 ≤ p) (x : Fin 3 → ℕ)
    (bounds : Bounds h (pre ++ post) u p (decoded x))
    (a b : ℕ) (ceiling : ℤ) (dim : PriceSearch.width D (pre ++ ⟨u,a,b⟩ :: post) = m)
    (ok : approved m p x a b ceiling = true) :
    PriceSearch.Supported D (pre ++ ⟨u,a,b⟩ :: post) p ceiling := by
  apply supported h pre post u p hp (decoded x) bounds a b ceiling dim
  have upper := twiceCost_le hm x (index h a) (index h b)
  have paid := of_decide_eq_true ok
  change unit * (5 * totalCeiling m (index h a).val (index h b).val x -
      1344 * (p : ℤ) * inputCount m) ≤ ceiling * inputCount m at paid
  unfold unit at paid ⊢
  linarith only [paid,upper]

end Levine.BookPair.PriceSearch.EndpointFamily
