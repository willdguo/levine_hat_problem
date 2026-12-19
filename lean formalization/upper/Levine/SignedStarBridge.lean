import Levine.SignedStarFlat
import Levine.LowSignedProfileConverse
import Levine.FixedSpaceRoutes

/-! A bridge can be rerouted by changing one independent hat bit.
Keep the core hats and a fresh hat for each such edge. For each fresh
hat XOR the old parent bit and the anchor bit into its value. The
triangular change is bijective. Every edge has the same crossing bit,
and the sign can only change at one of the specified positions. -/

namespace Levine.FixedSpaces.Bridge

open Anchor CutSpace FiniteGame LowSigned LowUnsigned GradientMixture
open SevenProduct (inputCount uniformWords)
open GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed
open RankThreeLowModel
open private bits_small from Levine.RankThreeCutWords
open private uniform_spread from Levine.LowSignedUniform
open private balanced balanced_value from Levine.LowSignedUniformArithmetic
open scoped BigOperators

set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096

structure Core where
  layout : Layout
  bridges : List (Fin 15)

variable {L : Layout} {K : Core}

local instance (L : Layout) : NeZero L.count := ⟨Nat.succ_ne_zero _⟩

def parent (L : Layout) (p : ℕ) (i : Fin L.count) : Fin L.count :=
  Fin.ofNat (L.last+1) ((p >>> (4*i.val)) % 16)

def change (L : Layout) (p : ℕ) (x : Word L.count) : Word L.count :=
  fun i => x i ^^ (x (parent L p i) ^^ x 0)

def triangular (L : Layout) (p : ℕ) :=
  let q := parent L p
  q 0 == 0 && (List.finRange L.count).all (fun i => q (q (q (q i))) == 0)

private theorem permutes {p : ℕ} (ok : triangular L p = true) :
    Function.Bijective (change L p) := by
  apply (Fintype.bijective_iff_injective_and_card _).mpr
  refine ⟨?_,rfl⟩
  intro x y same
  unfold triangular at ok
  obtain ⟨zero,depth⟩ := Bool.and_eq_true_iff.mp ok
  have root : parent L p 0 = 0 := beq_iff_eq.mp zero
  have origin : x 0 = y 0 := by
    simpa [change,root] using congrFun same 0
  have step (i : Fin L.count) (agree : x (parent L p i) = y (parent L p i)) : x i = y i := by
    have eq := congrFun same i
    simp only [change,agree,origin] at eq
    exact Bool.xor_left_inj.mp eq
  funext i
  have h := beq_iff_eq.mp (List.all_eq_true.mp depth i (List.mem_finRange i))
  apply step
  apply step
  apply step
  apply step
  rw [h,origin]

def edgeOK (L : Layout) (K : Core) (p : ℕ) (sm : K.layout.count ≤ L.count) (u : Fin 15) :=
  let a := Fin.castLE sm (K.layout.hat K.layout.first u)
  let b := Fin.castLE sm (K.layout.hat K.layout.second u)
  let i := L.hat L.first u
  let j := L.hat L.second u
  ((a == i && b == j && parent L p a == 0 && parent L p b == 0) ||
   (decide (u ∈ K.bridges) && a == 0 && parent L p a == 0 &&
    ((b == j && parent L p b == i) || (b == i && parent L p b == j))))

def fits (L : Layout) (K : Core) (p : ℕ) :=
  if h : K.layout.count ≤ L.count then triangular L p &&
    (List.finRange 15).all (edgeOK L K p h) else false

private theorem compareHats {p : ℕ} (sm : K.layout.count ≤ L.count)
    (ok : (List.finRange 15).all (edgeOK L K p sm) = true) (x : Word L.count) :
    let y : Word K.layout.count := fun i => change L p x (Fin.castLE sm i)
    L.crossing x = K.layout.crossing y ∧
    ∀ u ∉ K.bridges, x (L.hat L.second u) = y (K.layout.hat K.layout.second u) := by
  let y : Word K.layout.count := fun i => change L p x (Fin.castLE sm i)
  have check (u : Fin 15) := List.all_eq_true.mp ok u (List.mem_finRange u)
  dsimp only
  constructor
  · unfold Layout.crossing
    congr 1
    funext u
    have hu := check u
    simp only [edgeOK, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hu
    simp only [change]
    rcases hu with ⟨⟨⟨a,b⟩,c⟩,d⟩ | ⟨⟨⟨_,a⟩,c⟩,d⟩
    · rw [c,d,a,b]
      simp
    · rcases d with ⟨b,e⟩ | ⟨b,e⟩ <;>
        rw [c,e,a,b] <;> generalize x 0 = z <;>
        cases x (L.hat L.first u) <;> cases x (L.hat L.second u) <;> cases z <;> decide
  · intro u hu
    have h := check u
    simp only [edgeOK, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq,hu,
      false_and,or_false] at h
    simp only [change]
    rw [h.2,h.1.1.2]
    simp

/-- All ways of changing the signs on a short list of edges. -/
def options : List (Fin 15) → ℕ → List ℕ
  | [], n => [n]
  | i :: bs, n => options bs n ++ options bs (n ^^^ 2^i.val)

private theorem option_mem (bs : List (Fin 15)) (f g : Fin 15 → Bool)
    (agree : ∀ i ∉ bs, f i = g i) : bits f ∈ options bs (bits g) := by
  induction bs generalizing g with
  | nil =>
    have eq := funext (fun i => agree i (by simp))
    simp [options,eq]
  | cons i bs ih =>
    rw [options, List.mem_append]
    by_cases same : f i = g i
    · left
      apply ih
      intro j hj
      by_cases h : j = i
      · simpa [h] using same
      · exact agree j (by simp [hj,h])
    · right
      let g' (j : Fin 15) := g j ^^ decide (i = j)
      have eq : bits g' = bits g ^^^ 2^i.val := by
        apply Nat.eq_of_testBit_eq
        intro j
        rw [Nat.testBit_xor, Nat.testBit_two_pow]
        by_cases h : j < 15
        · let a : Fin 15 := ⟨j,h⟩
          change (bits g').testBit a.val = ((bits g).testBit a.val ^^ decide (i.val = a.val))
          rw [bits_read,bits_read]
          simp [g', Fin.val_inj]
        · have lt : 2^15 ≤ (2:ℕ)^j := Nat.pow_le_pow_right (by decide) (by omega)
          rw [Nat.testBit_lt_two_pow ((bits_small g').trans_le lt),
              Nat.testBit_lt_two_pow ((bits_small g).trans_le lt)]
          simp [show i.val ≠ j by omega]
      rw [← eq]
      apply ih
      intro j hj
      by_cases h : j = i
      · subst j
        unfold g'
        revert same
        cases f i <;> cases g i <;> simp
      · simpa [g',Ne.symm h] using agree j (by simp [h,hj])


open GradientMask (distanceRange read_pack)
open private bits_xor from Levine.GradientCutIndex
open private position_add from Levine.GradientPackedTable
open private translate translate_eq from Levine.RankThreeSparseFast

/-- A widened table is invariant under each individual bridge sign flip.
Its validity as an upper bound is already part of the profile. -/
def invariant (edges : List (Fin 15)) (t : Planes) :=
  edges.all fun i =>
    let k := GradientSyndrome.key (2^i.val)
    (t.map fun x => translate k.val x 11) == t

structure Sheet (edges : List (Fin 15)) where
  profile : Profile
  stable : invariant edges profile.table = true

def widen (edges : List (Fin 15)) (p : Profile) (t : Planes)
    (ok : (leTables p.table t && invariant edges t) = true) : Sheet edges := by
  refine ⟨⟨p.cut,t,verifies_of_upper _ _ ?_⟩,(Bool.and_eq_true_iff.mp ok).2⟩
  have larger := (Bool.and_eq_true_iff.mp ok).1
  intro z
  exact (table_bound _ _ p.checked z).trans (Int.ofNat_le.mpr (le_at _ _ larger z))

private theorem toggle (c n d : ℕ) (z : Fin 1024) :
    distanceRange c (orientation z.val ^^^ (n ^^^ d)) =
    distanceRange c (orientation (xorIndex z (GradientSyndrome.key d)).val ^^^ n) := by
  obtain ⟨t,b,h⟩ := GradientSyndrome.key_equivalent c d
  rw [orientation_eq,orientation_eq]
  apply GradientColumn.same_syndrome _ _ _ t b
  intro v hv
  rw [bits_xor,bits_xor,bits_xor,read_pack,read_pack,h v hv,position_add]
  abel

private theorem covers (q : Profile) (bs : List (Fin 15))
    (stable : invariant bs q.table = true) (n m : ℕ) (mem : m ∈ options bs n) (z : Fin 1024) :
    distanceRange q.cut (orientation z.val ^^^ m) ≤
      (value q.table (code (xorIndex z (GradientSyndrome.key n))) : ℤ) := by
  let k := GradientSyndrome.key n
  have base (u : Fin 1024) :
      distanceRange q.cut (orientation u.val ^^^ n) ≤ (value q.table (code (xorIndex u k)) : ℤ) := by
    rw [orientation_eq,translated_range _ _ _ _ (GradientSyndrome.key_equivalent _ _)]
    exact table_bound _ _ q.checked _
  suffices ∀ (cs : List (Fin 15)) (a : ℕ), invariant cs q.table = true →
      m ∈ options cs a →
      (∀ u : Fin 1024, distanceRange q.cut (orientation u.val ^^^ a) ≤
        (value q.table (code (xorIndex u k)) : ℤ)) →
      distanceRange q.cut (orientation z.val ^^^ m) ≤ (value q.table (code (xorIndex z k)) : ℤ)
    from this bs n stable mem base
  intro cs
  induction cs with
  | nil =>
    intro a _ h lower
    have eq : m = a := by simpa [options] using h
    rw [eq]
    exact lower _
  | cons i cs ih =>
    intro a safe hm lower
    rw [options,List.mem_append] at hm
    unfold invariant at safe
    rw [List.all_cons,Bool.and_eq_true,beq_iff_eq] at safe
    rcases hm with left | right
    · exact ih a safe.2 left lower
    · apply ih _ safe.2 right
      intro u
      rw [toggle]
      let t := GradientSyndrome.key (2^i.val)
      have eq : q.table.map (shift (code t)) = q.table := by
        refine Eq.trans ?_ safe.1
        congr 1
        funext x
        exact (translate_eq (code t) x 11).symm
      have same := congrArg (fun a => value a (code (xorIndex u k))) eq
      dsimp only at same
      rw [value_shift] at same
      have comm : wordXor (code (xorIndex u k)) (code t) =
          code (xorIndex (xorIndex u t) k) := by
        apply Fin.ext
        change (u.val ^^^ k.val) ^^^ t.val = (u.val ^^^ t.val) ^^^ k.val
        rw [Nat.xor_assoc,Nat.xor_assoc,Nat.xor_comm k.val t.val]
      rw [comm] at same
      exact (lower (xorIndex u t)).trans_eq (congrArg (fun x : ℕ => (x:ℤ)) same)

def PaidCore (K : Core) : Prop :=
  ∀ (L : Layout) (p : ℕ), fits L K p = true →
    ∀ z : Fin 1024, L.Paid (fun _ => 1) z

theorem certified (K : Core) (bank : ℕ → Profile) (tags : Array ℕ)
    (stable : ∀ i, invariant K.bridges (bank i).table = true)
    (checked : K.layout.uniformOK bank tags 0 = true) : PaidCore K := by
  obtain ⟨labels,pass⟩ := Bool.and_eq_true_iff.mp checked
  intro L p fit z
  unfold fits at fit
  split at fit
  case isFalse => contradiction
  rename_i sm
  obtain ⟨tri,edges⟩ := Bool.and_eq_true_iff.mp fit
  let e : Fin K.layout.count ↪ Fin L.count := ⟨Fin.castLE sm, fun _ _ h => Fin.ext (congrArg (fun v : Fin L.count => v.val) h)⟩
  let π := Equiv.ofBijective _ (permutes tri)
  let cap (y : Word K.layout.count) : ℤ :=
    value (K.layout.rowTable bank tags ((uniformWords _).symm y)) (code z)
  have each (x : Word L.count) :
      L.oscillation (fun _ => 1) z x ≤ 8*cap (fun j => π x (e j)) := by
    let y : Word K.layout.count := fun j => π x (e j)
    obtain ⟨cuts,agree⟩ := compareHats sm edges x
    let r := (uniformWords _).symm y
    let q := bank tags[r.val]!
    have label : q.cut = K.layout.crossing y := by
      have eq : q.cut = K.layout.cutAt r.val :=
        beq_iff_eq.mp (List.all_eq_true.mp labels r (List.mem_finRange r))
      change q.cut = K.layout.crossing (uniformWords _ r) at eq
      simpa only [r,Equiv.apply_symm_apply] using eq
    have choices : L.negative x ∈ options K.bridges (K.layout.negAt r.val) := by
      change _ ∈ options K.bridges (K.layout.negative (uniformWords _ r))
      simp only [r, Equiv.apply_symm_apply]
      exact option_mem _ _ _ agree
    change L.crossing x = K.layout.crossing y at cuts
    rw [Layout.oscillation,uniform_spread,cuts,←label]
    apply mul_le_mul_of_nonneg_left _ (by decide)
    change _ ≤ (value (K.layout.rowTable bank tags r) (code z) : ℤ)
    rw [Layout.rowTable,value_shift]
    exact covers q K.bridges (stable _) _ _ choices z
  have clean : passes (K.layout.totalTable bank tags) (6*2^K.layout.count) = true := by
    simpa only [passes,Nat.or_zero] using pass
  have price := passes_at _ _ clean z
  rw [Layout.totalTable,balanced_value,List.map_ofFn,List.sum_ofFn] at price
  have total : (∑ y,cap y) ≤ 6*(inputCount K.layout.count:ℤ) := by
    rw [← (uniformWords _).sum_comp cap]
    simp only [cap,Equiv.symm_apply_apply,inputCount]
    exact_mod_cast price
  have all := Finset.sum_le_sum (s:=Finset.univ) (fun x _ => each x)
  let g (x : Word L.count) := cap (fun j => x (e j))
  rw [← Finset.mul_sum, π.sum_comp g] at all
  have mean : (∑ x,g x)*(inputCount K.layout.count:ℤ) =
      (∑ y,cap y)*(inputCount L.count:ℤ) := BookPair.sum_visible e false cap
  have pos (m : ℕ) : 0 < (inputCount m:ℤ) := by unfold inputCount; positivity
  have fair : (∑ x,g x) ≤ 6*(inputCount L.count:ℤ) := by
    apply le_of_mul_le_mul_right _ (pos K.layout.count)
    rw [mean]
    exact (mul_le_mul_of_nonneg_right total (pos _).le).trans_eq (by ring)
  have reindex := (uniformWords L.count).sum_comp (L.oscillation (fun _ => 1) z)
  unfold Layout.Paid
  change 5*(∑ r,L.oscillation (fun _ => 1) z (uniformWords _ r)) ≤
    16*(inputCount L.count:ℤ)*(∑ _ : Fin 15,((1:ℕ):ℤ))
  rw [reindex]
  simp only [Nat.cast_one,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one]
  norm_num
  linarith only [all,fair]

structure Certificate where
  core : Core
  paid : PaidCore core

open SignedStarTerminal

def checked {bs : List (Fin 15)} (sheets : ℕ → Sheet bs)
    {b : Flat.Book} (valid : b.valid (fun i => (sheets i).profile) = true)
    (L : Layout) (stars : List ℕ) (tags : Array ℕ) (mask : ℕ)
    (ok : (shapeOK L stars && Flat.run ⟨0,stars,L,tags,[],[]⟩ b mask) = true) :
    Certificate := by
  refine ⟨⟨L,bs⟩, ?_⟩
  let r : Row := ⟨0,stars,L,tags,[],[]⟩
  obtain ⟨shape,run⟩ := Bool.and_eq_true_iff.mp ok
  have normal := uniform_of_paired r _ (facts_of_check shape) (Flat.accepted valid r _ run)
  exact certified ⟨L,bs⟩ _ tags (fun i => (sheets (b.tag i)).stable) normal

theorem terminal (c : Certificate) (L : Layout) (p : ℕ) (stars : List ℕ)
    (sh : shapeOK L stars = true) (fit : fits L c.core p = true) :
    ∀ {s}, GraphRankOne.Transport s stars →
    ∀ {n : ℕ} {i j : Point → Fin n}, GraphRankOne.Carries s i j →
    ∀ f : Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f → VisibleCensus.Listed i j := by
  intro s move n i j carried f high
  have shape := facts_of_check sh
  obtain ⟨z,t,real⟩ := normalize_of_transport move L shape i j carried
  have reject := L.rejects_signature (fun _ => 1) z ⟨0,by decide⟩
    (c.paid L p fit z) stars (reads_of_shape shape) real (t.selector f)
  exact (reject (GraphRelabel.high_change t i j f high)).elim


def attachment (c : Certificate) (L : Layout) (p : ℕ) (stars : List ℕ)
    (ok : (shapeOK L stars && fits L c.core p) = true) : Destination :=
  ⟨stars, terminal c L p stars (Bool.and_eq_true_iff.mp ok).1 (Bool.and_eq_true_iff.mp ok).2⟩

end Levine.FixedSpaces.Bridge
