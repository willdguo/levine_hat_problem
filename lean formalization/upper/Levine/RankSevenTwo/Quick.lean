import Levine.PhysicalMinorRoster
import Levine.RankSevenTwo.Page

/-! Reuse the quotient section for all sixteen character shifts, then
test the roster of minors by intersections of the four witness rows. -/
namespace Levine.RankSeven.Two.Page
open SpaceCensus PhysicalCutMasks PhysicalMinorReceipt ChartWalsh LiftBatch
set_option maxRecDepth 16384
set_option maxHeartbeats 1200000

private def low (q : ℕ) : ℕ :=
  (0x26e84dc09b2136026a84d409a2134026684cc0992132026284c40982130024e849c0932126024a849409221240246848c0912122024284840902120022e845c08b2116022a845408a21140226844c0892112022284440882110020e841c0832106020a841408221040206840c0812102020284040802100006e80dc01b2036006a80d401a2034006680cc0192032006280c40182030004e809c0132026004a809401220240046808c0112022004280840102020002e805c00b2016002a805400a20140026804c0092012002280440082010000e801c0032006000a801400220040006800c00120020002800400020000 >>> (15*q)) % (2^15)

private def origin (q : Fin 128) : Cells 7 :=
  ⟨16*q.val, by change 16 * q.val < 2048; omega⟩

private theorem table : ∀ q : Fin 128,
    low q.val = Quotient.sectionMask (quotientWord 2 (origin q)).val := by decide +kernel

private def cached (x : Cells 7) :=
  (low (x.val / 16) ^^^ Quotient.simplexMask (x.val % 16)) % (2^15)

private theorem same : cached = field (r:=7) 2 := by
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
  have addr : quotientWord 2 x = quotientWord 2 (origin q) := by
    unfold quotientWord
    simp_rw [bit]
  unfold cached field CensusStars.liftMask
  rw [addr, ← table]
  rfl

def quick (q : Page) (count m : ℕ) : Bool :=
  let code := q.lookup m
  if code.testBit 0 then q.remaining[code/2]? == some m
  else (unpack count code).quick cached (Witness.chartColumns 7 2) m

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

end Levine.RankSeven.Two.Page
