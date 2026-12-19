import Levine.ChartWalshRoute
import Levine.PhysicalFourierBounds

/-! A packed index specifies one lift of each chosen syndrome. Every
actual annihilator supplies such an index. Adding any selection of the
chosen lifts stays in that annihilator. -/

namespace Levine.LocalDoubleCut.Grid

open Anchor Quotient QuotientBridge RankSeven RankSeven.Ambient RankEight.Fourier
open ChartWalsh GraphicMinor PhysicalCutMasks
open GraphicMinor.Codes (Code xor word vector fromNat)
open private cell_val from Levine.LocalDoubleGrid
open scoped Classical

variable {r d : ℕ} (T : Submodule Bit (Cube (r+4)))

def labelAt (ss : List Label) (j : ℕ) := ss[j]?.getD (fromNat 4 0)

def labelSum (ss : List Label) : List ℕ → Label
  | [] => fromNat 4 0
  | j :: js => xor (labelAt ss j) (labelSum ss js)

def Models (ss : List Label) (x : ℕ) :=
  ∀ j, vector (cell (labelAt ss j) (fromNat r (x >>> (j*r)))) ∈ orthogonal T

private theorem trivial_cell :
    vector (cell (fromNat 4 0) (fromNat r 0)) ∈ orthogonal T := by
  have e : vector (cell (fromNat 4 0) (fromNat r 0)) = 0 := by
    funext j
    simp [vector, cell_val, fromNat]
  rw [e]
  exact (orthogonal T).zero_mem

theorem computed_normal {ss : List Label} {i : Code d} (h : Models T ss i.val)
    (js : List ℕ) :
    vector (cell (labelSum ss js) (combine r i js)) ∈ orthogonal T := by
  induction js with
  | nil => exact trivial_cell T
  | cons j js ih =>
    rw [labelSum,combine,←xor_cell,Codes.vector_xor]
    exact (orthogonal T).add_mem (h j) ih

theorem cell_low (s : Label) (a : Code r) :
    syndrome (r:=r) (vector (cell s a)) = s := by
  apply Fin.ext
  rw [← syndrome_code, ← word_val, Codes.word_vector, cell_val, Nat.add_comm, Nat.mul_add_mod,
    Nat.mod_eq_of_lt (show s.val < 16 from s.isLt)]

private theorem choose_cell {p : FourSubspaces.Index} (image : PhysicalFourierBounds.Image T p)
    {s : Label} (hs : s ∈ Spectrum.syndromes p) :
    ∃ a : Code r, vector (cell s a) ∈ orthogonal T := by
  rw [← image] at hs
  obtain ⟨z,_,rfl⟩ := Finset.mem_image.mp hs
  have small : (word z.val).val / 16 < 2^r := by
    rw [Nat.div_lt_iff_lt_mul (by decide)]
    exact (word z.val).isLt.trans_eq (pow_add 2 r 4)
  let a : Code r := ⟨(word z.val).val / 16, small⟩
  have eq : cell (syndrome (r:=r) z.val) a = word z.val := by
    apply Fin.ext
    rw [cell_val, ← syndrome_code, ← word_val]
    exact Nat.mod_add_div _ _
  exact ⟨a, by rw [eq, Codes.vector_word]; exact z.property⟩

private theorem build {p : FourSubspaces.Index} (image : PhysicalFourierBounds.Image T p)
    (ss : List Label) (hs : ∀ s ∈ ss, s ∈ Spectrum.syndromes p) :
    ∃ x < 2^(ss.length*r), Models T ss x := by
  induction ss with
  | nil =>
    refine ⟨0, Nat.two_pow_pos _, ?_⟩
    intro j
    simpa [labelAt] using trivial_cell T
  | cons s ss ih =>
    obtain ⟨a,ha⟩ := choose_cell T image (hs s List.mem_cons_self)
    obtain ⟨x,lt,hx⟩ := ih (fun t ht => hs t (List.mem_cons_of_mem _ ht))
    refine ⟨2^r*x+a.val, ?_, ?_⟩
    · rw [List.length_cons, Nat.succ_mul, Nat.add_comm (ss.length*r) r, pow_add]
      exact (Nat.add_lt_add_left a.isLt (2^r*x)).trans_le
        (by rw [← Nat.mul_succ]; exact Nat.mul_le_mul_left (2^r) lt)
    intro j
    have div : (2^r*x+a.val) / 2^r = x := by
      rw [Nat.add_comm, Nat.add_mul_div_left _ _ (Nat.two_pow_pos _),
        Nat.div_eq_of_lt a.isLt, Nat.zero_add]
    cases j with
    | zero =>
      have e : fromNat r (2^r*x+a.val) = a := by
        apply Fin.ext
        exact (Nat.mul_add_mod _ _ _).trans (Nat.mod_eq_of_lt a.isLt)
      simpa only [labelAt, List.getElem?_cons_zero, Option.getD_some, zero_mul,
        Nat.shiftRight_zero, e] using ha
    | succ j =>
      have shift : (2^r*x+a.val) >>> ((j+1)*r) = x >>> (j*r) := by
        rw [Nat.succ_mul,Nat.add_comm (j*r), Nat.shiftRight_add,
          Nat.shiftRight_eq_div_pow (2^r*x+a.val) r, div]
      rw [shift]
      exact hx j

theorem has_index {p : FourSubspaces.Index} (image : PhysicalFourierBounds.Image T p)
    (ss : List Label) (hs : ∀ s ∈ ss, s ∈ Spectrum.syndromes p)
    (hd : ss.length*r ≤ d) : ∃ i : Code d, Models T ss i.val := by
  obtain ⟨x,lt,h⟩ := build T image ss hs
  exact ⟨⟨x,lt.trans_le (Nat.pow_le_pow_right (by decide) hd)⟩,h⟩

end Levine.LocalDoubleCut.Grid
