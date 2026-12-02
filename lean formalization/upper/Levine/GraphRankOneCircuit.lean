import Levine.GraphRankOneOrientation
import Levine.GraphRankOnePlanes

/-! The signed price checker. A bit plane evaluates one Boolean
operation at all 1024 normalized orientations. The local maximization
still ranges over all sixteen possible labels for each visible word. -/

namespace Levine.GraphCircuit

open GraphPlanes GraphPrice FiniteGame
open scoped BigOperators

def ones : ℕ := (1 <<< 1024) - 1

set_option exponentiation.threshold 1024 in
theorem ones_bit (w : Fin 1024) : ones.testBit w.val = true := by
  rw [ones,Nat.one_shiftLeft,Nat.testBit_two_pow_sub_one,decide_eq_true w.isLt]

def digits (mask : ℕ) : ℕ → ℕ → Planes
  | 0,_ => []
  | d+1,n => (if n%2=1 then mask else 0) :: digits mask d (n/2)

theorem read_digits (w m d n : ℕ) (hn : n<2^d) :
    GraphPlanes.read w (digits m d n) = if m.testBit w then n else 0 := by
  induction d generalizing n with
  | zero =>
    have h : n = 0 := by simpa using hn
    simp [digits,GraphPlanes.read,h]
  | succ d ih =>
    have h : n/2 < 2^d := by rw [pow_succ] at hn; omega
    rw [digits,GraphPlanes.read,ih _ h]
    by_cases he : n%2=1 <;> cases hm : m.testBit w <;> simp [he,hm] <;> omega

private def planeTable : Fin 10 → ℕ :=
  ![0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa,
    0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc,
    0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0,
    0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00,
    0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000,
    0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000,
    0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000,
    0xffffffffffffffffffffffffffffffff00000000000000000000000000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000,
    0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000,
    0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000]

private theorem planeTable_eq : ∀ j : Fin 10, planeTable j = column 10 j.val := by decide

def slotPlane (v : Slot) : ℕ :=
  match freeIndex v with
  | none => 0
  | some j => planeTable j

theorem slot_bit (w : Fin 1024) (v : Slot) : (slotPlane v).testBit w.val = orientation w.val v := by
  cases h : freeIndex v with
  | none => simp [slotPlane,orientation,h]
  | some j =>
    exact (by simpa [slotPlane,orientation,h,planeTable_eq] using (column_bit j.isLt (show w.val<2^10 from w.isLt)))

def pixel (a b p : Bool) (v : Slot) (weight : ℕ) : Planes :=
  if a == b then trim (digits ones 8 weight)
  else trim (digits (if a != p then ones ^^^ slotPlane v else slotPlane v) 8 (2*weight))

theorem read_pixel (w : Fin 1024) (a b p : Bool) (v : Slot) (weight : ℕ) (hw : weight<128) :
    GraphPlanes.read w.val (pixel a b p v weight) = weight * amplitude a b (orientation w.val v) p := by
  have h : weight < 2^8 := by omega
  have h' : 2*weight < 2^8 := by omega
  cases a <;> cases b <;> cases p <;> cases ho : orientation w.val v <;>
    simp [pixel,read_trim,read_digits _ _ _ weight h,read_digits _ _ _ (2*weight) h',
      ones_bit,Nat.testBit_xor,slot_bit,ho,amplitude] <;> omega

private def direct : List Planes → Planes
  | [] => []
  | a::as => plus a (direct as)

private theorem read_direct (w : ℕ) (xs : List Planes) :
    GraphPlanes.read w (direct xs) = (xs.map (GraphPlanes.read w)).sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [direct,read_plus,ih]

private def pairs : List Planes → List Planes
  | a::b::xs => plus a b :: pairs xs
  | xs => xs

private theorem read_pairs (w : ℕ) : ∀ xs : List Planes,
    ((pairs xs).map (GraphPlanes.read w)).sum = (xs.map (GraphPlanes.read w)).sum
  | [] => rfl
  | [a] => rfl
  | a::b::xs => by simp [pairs,read_plus,read_pairs w xs,Nat.add_assoc]

/-- Four pairwise summation rounds keep every local addition tree short. -/
def total (xs : List Planes) : Planes := direct (pairs (pairs (pairs (pairs xs))))

theorem read_total (w : ℕ) (xs : List Planes) :
    GraphPlanes.read w (total xs) = (xs.map (GraphPlanes.read w)).sum := by
  simp only [total,read_direct,read_pairs]

def formal {k : ℕ} (R : Row k) (x : ℕ) (r : Label) : Planes :=
  total (List.ofFn fun v => pixel (x.testBit (R.edge v).1.val) (x.testBit (R.edge v).2.val)
    (SevenHat.oddDot r.val (v.val+1)) v (R.weight v))

theorem read_formal {k : ℕ} (R : Row k) (hw : ∀ v, R.weight v<128) (w : Fin 1024) (x : ℕ) (r : Label) :
    GraphPlanes.read w.val (formal R x r) = R.score (orientation w.val) (fun i => x.testBit i.val) r := by
  simp only [formal,read_total,List.map_ofFn,Function.comp_def,read_pixel w _ _ _ _ _ (hw _),
    List.sum_ofFn,Row.score]

structure Signed {k : ℕ} (R : Row k) where
  bound : ℕ
  boundSmall : bound < 2^16
  weightSmall : ∀ v, R.weight v < 128
  cap : Fin (2^k) → Planes
  wordBound : ∀ (x : Fin (2^k)) r, leMask ones (formal R x.val r) (cap x) = ones
  totalLE : leMask ones (total (List.ofFn cap)) (digits ones 16 bound) = ones
  budget : 5*bound ≤ (16*R.normalSum+5*R.weightSum)*2^k

theorem Signed.excludes {k n : ℕ} (R : Row k) (s : Signed R) (hp : 0<R.normalSum) (hw : R.correct)
    (e : Fin k ↪ Fin n) (i j : CutSpace.Point → Fin n) (o : Slot → Bool) (h : R.realized e i j o)
    (f : Word n → Anchor.Four →ₗ[Anchor.Bit] Anchor.Bit) : ¬ GraphRelabel.High i j f := by
  intro hh
  obtain ⟨w,a,b,g,hreal,hhigh⟩ := normalize_orientation R e i j o h f hh
  let cap (x : Word k) := GraphPlanes.read w.val (s.cap (visible k x))
  have boundAt (x : Word k) (r : Label) : R.score (orientation w.val) x r ≤ cap x := by
    have ht : (leMask ones (formal R (visible k x).val r) (s.cap (visible k x))).testBit w.val = true := by
      rw [s.wordBound]
      exact ones_bit w
    have hh := (leMask_bit _ _ (ones_bit w) _ _).mp ht
    rw [read_formal R s.weightSmall] at hh
    simpa only [visible,Equiv.coe_fn_mk,binary_bit,cap] using hh
  have hcert : (leMask ones (total (List.ofFn s.cap)) (digits ones 16 s.bound)).testBit w.val = true := by
    rw [s.totalLE]
    exact ones_bit w
  have hsum := (leMask_bit _ _ (ones_bit w) _ _).mp hcert
  rw [read_total,List.map_ofFn,List.sum_ofFn,read_digits _ _ _ _ s.boundSmall,ones_bit] at hsum
  have hb : 5*(∑ x, cap x) ≤ (16*R.normalSum+5*R.weightSum)*wordCount k := by
    have hx : (∑ x, cap x) = ∑ u : Fin (2^k), GraphPlanes.read w.val (s.cap u) :=
      (visible k).sum_comp (fun u => GraphPlanes.read w.val (s.cap u))
    rw [hx]
    simpa only [wordCount,Word,Fintype.card_fun,Fintype.card_bool,Fintype.card_fin] using
      (Nat.mul_le_mul_left 5 hsum).trans s.budget
  exact not_high_of_caps R hp hw _ cap boundAt hb e a b hreal g hhigh

end Levine.GraphCircuit
