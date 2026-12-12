import Levine.PhysicalMinorRoster
import Levine.RankSevenSixteen.Page

/-! Reuse the quotient section for all sixteen character shifts, then
test the roster of minors by intersections of the four witness rows. -/
namespace Levine.RankSeven.Sixteen.Page
open SpaceCensus PhysicalCutMasks PhysicalMinorReceipt ChartWalsh LiftBatch
set_option maxRecDepth 16384
set_option maxHeartbeats 1200000

private def low (q : ℕ) : ℕ :=
  (0x8ee91dc23b247608e691cc239247208ce919c233246608c6918c231246208aa915422a245408a291442282450088a91142222444088291042202440086e90dc21b2436086690cc2192432084e909c21324260846908c2112422082a905420a2414082290442082410080a9014202240408029004200240000ee81dc03b207600e681cc039207200ce819c033206600c6818c031206200aa815402a205400a281440282050008a81140222044008281040202040006e80dc01b2036006680cc0192032004e809c01320260046808c0112022002a805400a2014002280440082010000a801400220040002800400020000 >>> (15*q)) % (2^15)

private def origin (q : Fin 128) : Cells 7 :=
  ⟨16*q.val, by change 16 * q.val < 2048; omega⟩

private theorem table : ∀ q : Fin 128,
    low q.val = Quotient.sectionMask (quotientWord 16 (origin q)).val := by decide +kernel

private def cached (x : Cells 7) :=
  (low (x.val / 16) ^^^ Quotient.simplexMask (x.val % 16)) % (2^15)

private theorem same : cached = field (r:=7) 16 := by
  funext x
  have hx : x.val < 2048 := x.isLt
  let q : Fin 128 := ⟨x.val/16,by omega⟩
  have bit (j : Fin 7) : x.val.testBit (4+j.val) = (origin q).val.testBit (4+j.val) := by
    have eq : x.val = 2^4*q.val + x.val%16 := (Nat.div_add_mod x.val 16).symm
    conv_lhs => rw [eq]
    change _ = (2^4*q.val+0).testBit (4+j.val)
    rw [Nat.testBit_two_pow_mul_add _ (show x.val%16<2^4 from Nat.mod_lt _ (by decide)),
      Nat.testBit_two_pow_mul_add _ (by decide : 0<2^4)]
    simp
  have addr : quotientWord 16 x = quotientWord 16 (origin q) := by
    unfold quotientWord
    simp_rw [bit]
  unfold cached field CensusStars.liftMask
  rw [addr, ← table]
  rfl

def quick (q : Page) (count m : ℕ) : Bool :=
  let code := q.lookup m
  if code.testBit 0 then q.remaining[code/2]? == some m
  else (unpack count code).quick cached (Witness.chartColumns 7 16) m

private theorem from_quick (q : Page) (count m : ℕ) (ok : q.quick count m = true) :
    q.check count m = true := by
  simp only [quick,same] at ok
  simp only [check]
  split at ok <;> rename_i h <;> simp only [h] at *
  · exact ok
  exact Witness.packedTest_of_quick _ _ _ _ ok

theorem from_blocks (q : Page) (p : FourSubspaces.Index) (count depth : ℕ)
    (ok : Exceptions.blocks p (Exceptions.residual p (q.exceptional p)
      (atLeaf p (q.quick count)) (7-depth)) depth [] = true) :
    q.residual p count depth = true := by
  suffices ∀ (k : ℕ) (path : List ℕ),
      Exceptions.blocks p (Exceptions.residual p (q.exceptional p)
        (atLeaf p (q.quick count)) (7-depth)) k path = true →
      Exceptions.blocks p (Exceptions.residual p (q.exceptional p)
        (atLeaf p (q.check count)) (7-depth)) k path = true from this depth [] ok
  intro k
  induction k with
  | zero =>
    intro path valid
    rw [Exceptions.blocks,Exceptions.residual] at valid ⊢
    refine List.all_eq_true.mpr fun i hi => ?_
    obtain ⟨full,checked⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp valid i hi)
    exact Bool.and_eq_true_iff.mpr ⟨full, q.from_quick count _ checked⟩
  | succ k ih =>
    intro path valid
    rw [Exceptions.blocks] at valid ⊢
    exact List.all_eq_true.mpr fun a ha => ih _ (List.all_eq_true.mp valid a ha)

end Levine.RankSeven.Sixteen.Page
