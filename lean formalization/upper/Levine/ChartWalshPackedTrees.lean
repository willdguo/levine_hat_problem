import Levine.ChartWalshPackedSearch
import Levine.ChartWalshMixed
import Levine.ChartWalshSpaces

/-! Replace only the payment calculation. The branching choices and the
handling of graphic minors and of completely determined cut spaces
agree with the original checker for every input. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.PackedSearch

open SpaceCensus PhysicalCutMasks ChartWalsh
open private force force_eq from Levine.ChartWalshSparse

variable {r : ℕ}

def walk (r : ℕ) (stop : ℕ → Bool) (leaf : State → ℕ → Bool)
    (g : Guide) (p : FourSubspaces.Index) : ℕ → State → ℕ → Bool
  | 0, m, i => force (readGuide g i) (leaf m)
  | n+1, m, i =>
    force (readGuide g i) fun j =>
      if stop j then leaf m j else
        (choices p).all fun a =>
          walk r stop leaf g p n (branch r (j%256) m a) (j/256 + (choices p).idxOf a)

def test (r : ℕ) (w : Plan) (g : Guide) (p : FourSubspaces.Index) :=
  !allowed r w.lower (FourSubspaces.basis p).length ||
    walk r (fun j => decide (j < 256)) (fastPay r w p) g p r (start r) p.val

theorem test_eq (r : ℕ) (w : Plan) (g : Guide) (p : FourSubspaces.Index) :
    test r w g p = Pivot.test r w g p := by
  have h (n : ℕ) (m : State) (i : ℕ) :
      walk r (fun j => decide (j < 256)) (fastPay r w p) g p n m i =
        Pivot.search r w g p n m i := by
    induction n generalizing m i with
    | zero => simp only [walk, Pivot.search, fastPay_eq]
    | succ n ih => simp only [walk, Pivot.search, force_eq, decide_eq_true_eq, fastPay_eq, ih]
  simp only [test, Pivot.test, h]

def check (r : ℕ) (w : Plan) (g : Guide) :=
  (List.finRange 67).all (test r w g)

theorem check_eq (r : ℕ) (w : Plan) (g : Guide) :
    check r w g = Pivot.check r w g := by
  rw [check, funext (test_eq r w g)]
  rfl

def done (j : ℕ) := decide (j < 256 ∨ j%256 = 0)

def minor (w : Plan) (xs : List (Minor r)) (p : FourSubspaces.Index) (m : State) (j : ℕ) :=
  if j < 256 then fastPay r w p m j else xs[j/256-1]?.any (fun v => v.blocks p m)

def mixedTest (w : Plan) (xs : List (Minor r)) (g : Guide) (p : FourSubspaces.Index) :=
  !allowed r w.lower (FourSubspaces.basis p).length ||
    walk r done (minor w xs p) g p r (start r) p.val

theorem mixedTest_eq (w : Plan) (xs : List (Minor r)) (g : Guide) (p : FourSubspaces.Index) :
    mixedTest w xs g p = Mixed.test w xs g p := by
  have h (n : ℕ) (m : State) (i : ℕ) :
      walk r done (minor w xs p) g p n m i = Mixed.walk w xs g p n m i := by
    induction n generalizing m i with
    | zero => simp only [walk, Mixed.walk, force_eq, minor, Mixed.leaf, fastPay_eq]
    | succ n ih =>
      simp only [walk, Mixed.walk, force_eq, done, decide_eq_true_eq, minor, Mixed.leaf, fastPay_eq, ih]
  simp only [mixedTest, Mixed.test, h]

def mixedCheck (w : Plan) (xs : List (Minor r)) (g : Guide) :=
  (List.finRange 67).all (mixedTest w xs g)

theorem mixedCheck_eq (w : Plan) (xs : List (Minor r)) (g : Guide) :
    mixedCheck w xs g = Mixed.check w xs g := by
  rw [mixedCheck, funext (mixedTest_eq w xs g)]
  rfl

def space (r : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool)
    (p : FourSubspaces.Index) (m : State) (j : ℕ) :=
  if j < 256 then fastPay r w p m j else
    resolved r p m && force (cutMask r p m) (guard (j/256-1))

def spaceTest (r : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide) (p : FourSubspaces.Index) :=
  !allowed r w.lower (FourSubspaces.basis p).length ||
    walk r done (space r w guard p) g p r (start r) p.val

theorem spaceTest_eq (r : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (p : FourSubspaces.Index) :
    spaceTest r w guard g p = Spaces.test r w guard g p := by
  have h (n : ℕ) (m : State) (i : ℕ) :
      walk r done (space r w guard p) g p n m i = Spaces.walk r w guard g p n m i := by
    induction n generalizing m i with
    | zero => simp only [walk, Spaces.walk, force_eq, space, Spaces.leaf, fastPay_eq]
    | succ n ih =>
      simp only [walk, Spaces.walk, force_eq, done, decide_eq_true_eq, space, Spaces.leaf, fastPay_eq, ih]
  simp only [spaceTest, Spaces.test, h]

def spaceCheck (r : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide) :=
  (List.finRange 67).all (spaceTest r w guard g)

theorem spaceCheck_eq (r : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide) :
    spaceCheck r w guard g = Spaces.check r w guard g := by
  rw [spaceCheck, funext (spaceTest_eq r w guard g)]
  rfl

end Levine.ChartWalshPrice.Adaptive.Pivot.PackedSearch
