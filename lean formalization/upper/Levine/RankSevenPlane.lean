import Levine.GraphReduction
import Levine.Quotient.Archive.Bases

/-! If every physical cut on a set of seven edges has weight divisible
by four, counting those edges at their two endpoints gives a contradiction.
The twenty-second rank-seven representative has precisely this obstruction. -/

namespace Levine.RankSeven

open Anchor CutSpace QuotientBridge GraphReduction SpaceCensus Finset
open scoped BigOperators Classical
set_option maxRecDepth 8192

def weightOn (E : Finset Point) (c : Point → Bit) : ℤ :=
  ∑ v ∈ E, indicator (bits c v)

theorem star_handshake {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (E : Finset Point) :
    (∑ k, weightOn E (cutMap i j (vertex k))) = 2 * (E.card : ℤ) := by
  have entry (k : Fin n) (v : Point) :
      indicator (bits (cutMap i j (vertex k)) v) =
      (if k=i v then 1 else 0) + (if k=j v then 1 else 0) := by
    unfold bits
    rw [star_value]
    by_cases a : k=i v
    · subst k; simp [distinct v,indicator]
    · by_cases b : k=j v
      · subst k; simp [a,indicator]
      · simp [a,b,indicator]
  simp only [weightOn,entry]
  rw [sum_comm]
  simp [sum_add_distrib, mul_comm]

theorem divisible_cut_obstruction {n : ℕ} (i j : Point → Fin n)
    (distinct : ∀ v, i v ≠ j v) (E : Finset Point) (d : ℤ)
    (bad : ¬d ∣ 2*(E.card : ℤ)) :
    ¬∀ c ∈ LinearMap.range (cutMap i j), d ∣ weightOn E c := by
  intro all
  apply bad
  rw [←star_handshake i j distinct]
  exact dvd_sum fun k _ => all _ (LinearMap.mem_range_self _ (vertex k))

def evenPlane : Finset Point := univ.filter (fun v => v.val.1 0=0)

private theorem plane_size : evenPlane.card=7 := by decide

private theorem plane_simplex :
    ∀ t : Four, (4 : ℤ) ∣ ∑ v ∈ evenPlane, indicator (member t v) := by decide

private theorem basis_zero :
    ∀ v ∈ evenPlane, ∀ w ∈ Archive.basis 7 21,
      zeroSection (vector w) v = 0 := by
  have table : Archive.basis 7 21=[1,2,8,16,64,256,1024] := by decide
  have one (w : Code) (h : w∈([1,2,8,16,64,256,1024] : List Code)) :
      ∀ v ∈ evenPlane, zeroSection (vector w) v=0 := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  intro v hv w hw
  exact one w (table ▸ hw) v hv

theorem decode_le {T : Space} (b : SpaceCensus.Basis)
    (h : ∀ w∈b, vector w∈T) : decode b ≤ T := by
  induction b with
  | nil => exact bot_le
  | cons w b ih =>
    apply sup_le
    · exact ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    · exact Submodule.span_le.mpr (Set.singleton_subset_iff.mpr (h w List.mem_cons_self))

theorem row21 {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v) :
    ¬ LinearMap.range (projected i j) ≤ decode (Archive.basis 7 21) := by
  intro image
  apply divisible_cut_obstruction i j distinct evenPlane 4 (by rw [plane_size]; decide)
  rintro _ ⟨x,rfl⟩
  let c := cutMap i j x
  have hc : coordinates c ∈ decode (Archive.basis 7 21) :=
    image (LinearMap.mem_range_self _ x)
  have term (v) (hv : v∈evenPlane) : bits c v=member (axisValues c) v := by
    let ev := (LinearMap.proj v : (Point → Bit) →ₗ[Bit] Bit).comp QuotientSymmetry.sectionLinear
    have hle : decode (Archive.basis 7 21) ≤ LinearMap.ker ev :=
      decode_le _ (fun w hw => basis_zero v hv w hw)
    have zero : zeroSection (coordinates c) v=0 := hle hc
    rw [zeroSection_coordinates] at zero
    exact (by decide : ∀ a b : Bit, a+b=0 → decide (a≠0)=decide (b≠0)) _ _ zero
  change (4 : ℤ) ∣ ∑ v ∈ evenPlane, indicator (bits c v)
  rw [sum_congr rfl fun v hv => congrArg indicator (term v hv)]
  exact plane_simplex _

end Levine.RankSeven
