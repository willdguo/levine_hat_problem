import Levine.FiberCut

/-!
The translated cut bound with three tracked edges outside the tagged graph.

There are five possible labels on either end of each such edge. The two ends
have the same label because all tag cuts vanish on the edge. The label stays
constant across all sixteen translations. Check all triples of labels before
bounding a translated sum. Every edge that is neither tagged nor one of the
three selected edges must be free in every sheet.

The original two-edge checker remains available for other charts.
-/
namespace Levine.FixedSpaces.FiberCut

open Anchor CutSpace QuotientBridge GradientMask Finset FiniteGame
open GradientOrientation GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed
open PhysicalCutMasks LowSigned GraphCutSpan GraphCutSpan.Kernel
open GraphReduction ChartWalshPrice.Adaptive.Pivot
open private covers option_mem from Levine.SignedStarBridge
open private bits_xor from Levine.GradientCutIndex
open private range_pair from Levine.GraphCoreCut
open private balanced balanced_value from Levine.LowSignedUniformArithmetic
open private total_members from Levine.PhysicalCutMaskBatch
open private sum_eq from Levine.PhysicalCutMaskPrice
open scoped BigOperators

set_option maxHeartbeats 1800000
set_option maxRecDepth 65536

open LocalDoubleCut.Polar RankSeven.Ambient
open private block labels high_translates reads changed recenter from Levine.FiberCut

variable {r k m n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}
variable {a : Shape}

structure TriplePacket where
  origin : ℕ
  free : List Edge
  first : Edge
  second : Edge
  third : Edge
  bank : Phase → Bridge.Sheet free
  bill : ℕ

def TriplePacket.side (p : TriplePacket) (a : Shape) (u v w : Color) (e : Edge) :=
  if a.used e then a.left e else if e = p.first then u else if e = p.second then v else w

def TriplePacket.shifted (p : TriplePacket) (a : Shape) (u v w : Color) (y : Phase) : Planes :=
  (p.bank y).profile.table.map (SpaceCensus.Packed.shift
    (code (GradientSyndrome.key (LowSigned.bits (fun e => y.val.testBit (p.side a u v w e).val)))))

def TriplePacket.options (p : TriplePacket) (e : Edge) : List Color :=
  if e ∈ p.free then [0] else List.finRange 5

def TriplePacket.choice (p : TriplePacket) (e : Edge) (u : Color) : Color :=
  if e ∈ p.free then 0 else u

private theorem tripleOffered (p : TriplePacket) (e : Edge) (u : Color) :
    p.choice e u ∈ p.options e := by
  by_cases h : e ∈ p.free <;> simp [TriplePacket.choice,TriplePacket.options,h]

def TriplePacket.check (p : TriplePacket) (a : Shape) :=
  ((List.finRange 15).all fun e =>
    a.used e || decide (e ∈ p.free) || (e == p.first || (e == p.second || e == p.third))) &&
  ((List.finRange 16).all fun y => (p.bank y).profile.cut == (p.origin ^^^ a.delta y)) &&
  (p.options p.first).all fun u => (p.options p.second).all fun v =>
    (p.options p.third).all fun w =>
      passes (balanced 4 (List.ofFn (p.shifted a u v w))) p.bill

private theorem tripleEntry (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (p : TriplePacket) (a : Shape) (u v w : Color) (y : Phase) (o : Edge → Bool)
    (X : Observations n)
    (eq : cutBits (p.bank y).profile.cut = active i j (physicalWord n X))
    (agree : ∀ e ∉ p.free, (p.bank y).profile.cut.testBit e.val = true →
      (physicalWord n X (i (numbered e)) ^^ o e) = y.val.testBit (p.side a u v w e).val) :
    paired i j f X ≤ 2 * (SpaceCensus.Packed.value (p.shifted a u v w y)
        (code (GradientSyndrome.key (LowSigned.bits o))) : ℤ) := by
  let c := (p.bank y).profile.cut
  let z := GradientSyndrome.key (LowSigned.bits o)
  let raw (e : Edge) := physicalWord n X (i (numbered e))
  let signs (e : Edge) := y.val.testBit (p.side a u v w e).val
  let tweak (e : Edge) := if e ∈ p.free then raw e ^^ o e else signs e
  have good (e : Edge) (hit : c.testBit e.val = true) : tweak e = (raw e ^^ o e) := by
    by_cases free : e ∈ p.free
    · simp [tweak,free]
    rw [show tweak e = signs e by simp [tweak,free]]
    exact (agree e free hit).symm
  have options : LowSigned.bits tweak ∈ Bridge.options p.free (LowSigned.bits signs) :=
    option_mem _ _ _ (fun e h => by simp [tweak,h])
  have same : distanceRange c (LowSigned.bits raw) =
      distanceRange c (orientation z.val ^^^ LowSigned.bits tweak) := by
    obtain ⟨t,d,phaseOK⟩ := GradientSyndrome.key_equivalent c (LowSigned.bits o)
    apply GradientColumn.same_syndrome _ _ _ t d
    intro w hit
    obtain ⟨e,rfl⟩ := numbered.surjective w
    have actual : c.testBit e.val = true := by simpa [cutBits] using hit
    have d1 := phaseOK (numbered e) hit
    rw [bits_xor,orientation_eq,read_pack]
    change signBits (LowSigned.bits o) (numbered e) =
      CensusOrientation.bitRepresentative z (numbered e) + phase t d (numbered e) at d1
    simp only [phase,signBits,cutBits,bits_read,numbered.symm_apply_apply,good e actual] at d1 ⊢
    have xor : ∀ p q : Bool, (if p ^^ q then (1:Bit) else 0) =
        (if p then (1:Bit) else 0) + (if q then 1 else 0) := by decide
    simp only [xor,d1]
    generalize CensusOrientation.bitRepresentative z (numbered e) = a0
    generalize dot t (numbered e).val = a1
    generalize (if raw e then (1:Bit) else 0) = a2
    exact (by decide : ∀ a b c d : Bit, c = a + (c + (a + (b + d))) + (b + d)) _ _ _ _
  refine le_trans (range_pair i j f X c eq) ?_
  apply mul_le_mul_of_nonneg_left _ (by decide)
  rw [same,TriplePacket.shifted,value_shift]
  exact covers (p.bank y).profile _ (p.bank y).stable _ _ options z

private theorem tripleUpper {L : Fin n → Color} (aligned : Aligned a i j L)
    (p : TriplePacket) (ok : p.check a = true) (X : Observations n)
    (eq : cutBits p.origin = active i j (physicalWord n X)) :
    block i j f (move L) X ≤ 2 * (p.bill : ℤ) := by
  let S (e : Edge) := i (numbered e)
  let T (e : Edge) := j (numbered e)
  let u := p.choice p.first (L (S p.first))
  let v := p.choice p.second (L (S p.second))
  let w := p.choice p.third (L (S p.third))
  let rev (e : Edge) := a.used e && decide (L (S e) ≠ a.left e)
  let endpt (e : Edge) := if rev e then T e else S e
  let o (e : Edge) := physicalWord n X (endpt e) ^^ rev e
  let z := GradientSyndrome.key (LowSigned.bits o)
  obtain ⟨head,prices⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨allEdges,allCuts⟩ := Bool.and_eq_true_iff.mp head
  have side (e : Edge) (h : e ∉ p.free) : L (endpt e) = p.side a u v w e := by
    cases use : a.used e with
    | false =>
      have which := List.all_eq_true.mp allEdges e (List.mem_finRange _)
      simp only [use,decide_eq_false h,Bool.false_or,Bool.or_eq_true,beq_iff_eq] at which
      simp only [endpt,rev,use,Bool.false_and,Bool.false_eq_true,if_false,TriplePacket.side]
      by_cases q : e = p.first
      · subst e
        simp [u,TriplePacket.choice,h]
      by_cases r : e = p.second
      · subst e
        simp [q,v,TriplePacket.choice,h]
      have s : e = p.third := (which.resolve_left q).resolve_left r
      subst e
      simp [q,r,w,TriplePacket.choice,h]
    | true =>
      have order : (L (S e) = a.left e ∧ L (T e) = a.right e) ∨
          (L (T e) = a.left e ∧ L (S e) = a.right e) := (aligned e).1 use
      simp only [endpt,rev,use,Bool.true_and,decide_eq_true_eq,TriplePacket.side,if_true]
      split <;> grind
  have each (y : Phase) : paired i j f (X + move L y) ≤
      2 * (SpaceCensus.Packed.value (p.shifted a u v w y) (code z) : ℤ) := by
    have cut : cutBits (p.bank y).profile.cut = active i j (physicalWord n (X + move L y)) := by
      rw [beq_iff_eq.mp (List.all_eq_true.mp allCuts y (List.mem_finRange _))]
      exact changed aligned X y _ eq
    apply tripleEntry i j f p a u v w y o _ cut
    intro e keep hit
    have bit : (physicalWord n (X + move L y) (S e) != physicalWord n (X + move L y) (T e)) = true := by
      simpa only [cutBits,active,numbered.symm_apply_apply,S,T,hit] using (congrFun cut (numbered e)).symm
    have first : (physicalWord n (X + move L y) (S e) ^^ rev e) =
        physicalWord n (X + move L y) (endpt e) := by
      unfold endpt
      rw [apply_ite (physicalWord n _)]
      exact (by decide : ∀ b c r : Bool, (b != c) = true →
        (b ^^ r) = (if r then c else b)) _ _ _ bit
    have second := reads L y X (endpt e)
    rw [side e keep] at second
    change (physicalWord n (X + move L y) (S e) ^^ (physicalWord n X (endpt e) ^^ rev e)) = _
    rw [Bool.xor_comm (physicalWord n X (endpt e)),←Bool.xor_assoc,first,second]
    exact (by decide : ∀ b c : Bool, ((b ^^ c) ^^ b) = c) _ _
  have bill := passes_at _ _ (List.all_eq_true.mp
      (List.all_eq_true.mp (List.all_eq_true.mp prices u (tripleOffered p p.first _))
        v (tripleOffered p p.second _)) w (tripleOffered p p.third _)) z
  rw [balanced_value,List.map_ofFn,List.sum_ofFn] at bill
  have costs := Finset.sum_le_sum (s:=univ) fun y _ => each y
  rw [←Finset.mul_sum,←Nat.cast_sum] at costs
  exact costs.trans (mul_le_mul_of_nonneg_left (Int.ofNat_le.mpr bill) (by decide))

structure TripleTicket (a : Shape) where
  packet : TriplePacket
  good : packet.check a = true

def checkedTriple (k m : ℕ) (which : Cells r → TripleTicket a) (offset : Cells r → Phase) :=
  ((List.finRange (2^(r+4))).all fun x =>
    !m.testBit x.val || ((which x).packet.origin ^^^ a.delta (offset x)) == cachedField k x) &&
  decide ((List.ofFn fun x : Cells r => if m.testBit x.val then (which x).packet.bill else 0).sum ≤
    96 * CoreCut.count r m)

private theorem tripleBudget {which : Cells r → TripleTicket a} {offset : Cells r → Phase}
    (check : checkedTriple k m which offset = true) :
    (∑ x : Members r m, ((which x.val).packet.bill : ℤ)) ≤ 96 * (Fintype.card (Members r m) : ℤ) := by
  have size : (CoreCut.count r m : ℤ) = Fintype.card (Members r m) := by
    have h := total_members (r:=r) m (fun _ => (1:ℤ))
    simp only [PhysicalCutMasks.total,one_mul,sum_const,card_univ,nsmul_eq_mul,mul_one] at h
    rw [←h,CoreCut.count,List.sum_ofFn,Nat.cast_sum]
    apply sum_congr rfl
    intro x _
    simp [switch]
  rw [←size,←total_members (r:=r) m (fun x => ((which x).packet.bill : ℤ))]
  have bill := of_decide_eq_true (Bool.and_eq_true_iff.mp check).2
  rw [List.sum_ofFn] at bill
  have casted := Int.ofNat_le.mpr bill
  rw [Nat.cast_mul,Nat.cast_sum] at casted
  apply le_trans _ (by simpa only [Nat.cast_ofNat] using casted)
  apply sum_le_sum
  intro x _
  cases h : m.testBit x.val <;> simp [switch,h]

theorem safeTriple {which : Cells r → TripleTicket a} {offset : Cells r → Phase}
    {ix : Fin 4 → Cells r} (fit : fits a r k m ix = true)
    (ok : a.check = true) (check : checkedTriple k m which offset = true) :
    Spaces.Safe r k (Fixed.gate m) := by
  intro n i j _ _ chart rank _ b rep picked f high
  have eq : b = m := beq_iff_eq.mp picked
  subst b
  obtain ⟨L,aligned⟩ := labels rep chart rank fit ok
  obtain ⟨T,cuts,large⟩ := high_translates (move L) rep chart rank high
  have each (x : Members r m) :
      block i j f (move L) (T x.val) ≤ 2 * ((which x.val).packet.bill : ℤ) := by
    let p := (which x.val).packet
    let y := offset x.val
    have h := List.all_eq_true.mp (Bool.and_eq_true_iff.mp check).1 x.val (List.mem_finRange _)
    have read : (p.origin ^^^ a.delta y) = cachedField k x.val := by
      simpa only [x.property,Bool.not_true,Bool.false_or,beq_iff_eq] using h
    have activeX : cutBits (p.origin ^^^ a.delta y) = active i j (physicalWord n (T x.val)) := by
      rw [read,←bits_cutMap,←cuts x.val x.property]
      funext v
      simp only [QuotientBridge.bits,signBits]
      exact (by decide : ∀ q : Bool, q = decide ((if q then (1:Bit) else 0) ≠ 0)) _
    have shifted := changed (a:=a) (L:=L) aligned (T x.val) y _ activeX
    rw [Nat.xor_assoc,Nat.xor_self,Nat.xor_zero] at shifted
    rw [recenter L _ y]
    exact tripleUpper (a:=a) (L:=L) aligned p (which x.val).good _ shifted
  have total := Finset.sum_le_sum (s:=univ) (fun x _ => each x)
  rw [←Finset.mul_sum] at total
  have bill := tripleBudget check
  exact (not_lt_of_ge (total.trans ((mul_le_mul_of_nonneg_left bill (by decide : (0:ℤ) ≤ 2)).trans_eq
    (by ring)))) large |>.elim

end Levine.FixedSpaces.FiberCut
