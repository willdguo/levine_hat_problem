import Levine.PolarSectionFast

/-! Count every packet lane at once. At stage j, each 2^j-bit block
stores the population of that block in the original input. The final
lane widths are large enough for the weighted sum of these counts. -/
namespace Levine.LocalDoubleCut.Polar.Batch.Section.Scores

open ChartWalsh.Lanes GraphCutSpan

variable {w p r u : ℕ}

private theorem lane_succ (w i x : ℕ) :
    lane w (i+1) x = lane w i (x / 2^(2^w)) := by
  rw [lane,lane,Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow,
    Nat.mul_succ,Nat.pow_add,Nat.div_div_eq_div_mul,Nat.mul_comm (2^(2^w))]

private theorem lane_add (w i x y : ℕ)
    (small : ∀ j ≤ i, lane w j x + lane w j y < 2^(2^w)) :
    lane w i (x+y) = lane w i x + lane w i y := by
  induction i generalizing x y with
  | zero =>
    have h := small 0 (by omega)
    simp only [lane,Nat.mul_zero,Nat.shiftRight_zero] at *
    rw [Nat.add_mod,Nat.mod_eq_of_lt h]
  | succ i ih =>
    let b := 2^(2^w)
    have h : x%b+y%b < b := by simpa [lane,b] using small 0 (by omega)
    have shift : (x+y)/b = x/b+y/b := by
      have sum : x+y = (x%b+y%b)+b*(x/b+y/b) := by
        rw [Nat.mul_add,Nat.add_add_add_comm,Nat.mod_add_div,Nat.mod_add_div]
      rw [sum,Nat.add_mul_div_left _ _ (show 0 < b from Nat.two_pow_pos _),
        Nat.div_eq_of_lt h,Nat.zero_add]
    rw [lane_succ,lane_succ w i x,lane_succ w i y,shift]
    exact ih _ _ fun j hj => by
      rw [←lane_succ,←lane_succ]
      exact small _ (by omega)

private theorem lane_low (w p v : ℕ) (hu : u < 2^p) :
    lane (w+1) u (v &&& tile (w+1) (2^(2^w)-1) p) = lane w (2*u) v := by
  apply Nat.eq_of_testBit_eq
  intro j
  by_cases high : j < 2^(w+1)
  · rw [read_lane _ _ _ high,Nat.testBit_and,read_tile hu high,
      Nat.testBit_two_pow_sub_one,Nat.pow_succ,Nat.mul_assoc]
    rw [lane,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight]
    exact Bool.and_comm _ _
  · have lt : ¬ j < 2^w := by rw [Nat.pow_succ] at high; omega
    simp [lane,Nat.testBit_mod_two_pow,high,lt]

private theorem lane_high (w p v : ℕ) (hu : u < 2^p) :
    lane (w+1) u ((v >>> (2^w)) &&& tile (w+1) (2^(2^w)-1) p) = lane w (2*u+1) v := by
  rw [lane_low _ _ _ hu,lane_succ,Nat.shiftRight_eq_div_pow]

private def total : ℕ → ℕ → ℕ → ℕ
  | 0,v,i => bit v i
  | n+1,v,i => total n v (2*i) + total n v (2*i+1)

private theorem total_bound (n v i : ℕ) : total n v i ≤ 2^n := by
  induction n generalizing i with
  | zero => simp [total,bit]; split <;> decide
  | succ n ih =>
    rw [total,Nat.pow_succ,Nat.mul_two]
    exact Nat.add_le_add (ih _) (ih _)

def reduce (d v : ℕ) : ℕ → ℕ
  | 0 => v
  | j+1 =>
    let t := reduce d v j
    let l := tile (j+1) (2^(2^j)-1) (d-(j+1))
    (t &&& l) + ((t >>> (2^j)) &&& l)

theorem lane_reduce (n d v : ℕ) (h : n ≤ d) (hu : u < 2^(d-n)) :
    lane n u (reduce d v n) = total n v u := by
  induction n generalizing u with
  | zero =>
    rw [reduce,total,lane,bit,Nat.pow_zero,Nat.one_mul,Nat.shiftRight_eq_div_pow,
      Nat.testBit_eq_decide_div_mod_eq]
    have := Nat.mod_lt (v/2^u) (by decide : 0 < 2)
    split <;> simp_all
  | succ n ih =>
    have next : 2^(d-n) = 2^(d-(n+1))*2 := by
      rw [show d-n = d-(n+1)+1 by omega,Nat.pow_succ]
    rw [reduce,total]
    rw [lane_add,lane_low _ _ _ hu,lane_high _ _ _ hu,
      ih (by omega) (by omega),ih (by omega) (by omega)]
    intro i hi
    have le : i < 2^(d-(n+1)) := by omega
    rw [lane_low _ _ _ le,lane_high _ _ _ le,
      ih (by omega) (by omega),ih (by omega) (by omega),← total]
    exact Nat.lt_of_le_of_lt (total_bound _ _ _) Nat.lt_two_pow_self

open ChartWalshPrice.Adaptive PhysicalCutMasks
open private countBits from Levine.ChartWalshSection
open private sumOver count from Levine.PolarSectionBatch
open private force force_eq from Levine.ChartWalshSparse

set_option maxHeartbeats 600000

private theorem total_sum (n v i : ℕ) :
    total n v i = ∑ j ∈ Finset.range (2^n), bit v (2^n*i+j) := by
  induction n generalizing i with
  | zero => simp [total]
  | succ n ih =>
    rw [total,ih,ih,Nat.pow_succ,Nat.mul_two,Finset.sum_range_add]
    simp only [← Nat.mul_two,Nat.mul_assoc,Nat.mul_add,Nat.mul_one,Nat.add_assoc]

private theorem block (r p v : ℕ) (hu : u < 2^p) :
    lane (r+4) u (reduce (r+4+p) v (r+4)) = countBits r (lane (r+4) u v) := by
  rw [lane_reduce _ _ _ (by omega) (by simpa using hu),total_sum,count]
  refine Eq.trans (Fin.sum_univ_eq_sum_range (fun j => bit v (2^(r+4)*u+j)) _).symm ?_
  apply Finset.sum_congr rfl
  intro i _
  rw [bit,bit,read_lane _ _ _ i.isLt]

private theorem bounded_count (r m : ℕ) : countBits r m ≤ 2^(r+4) := by
  rw [count]
  calc
    _ ≤ ∑ _ : Cells r, (1:ℕ) := Finset.sum_le_sum fun i _ => by simp [bit]; split <;> decide
    _ = _ := by simp [Cells]

private theorem intersect (r v a : ℕ) (hu : u < 2^p) :
    countBits r (lane (r+4) u (v &&& tile (r+4) a p)) =
      countBits r (lane (r+4) u v &&& a) := by
  rw [count,count]
  apply Finset.sum_congr rfl
  intro i _
  simp only [bit,read_lane _ _ _ i.isLt,Nat.testBit_and,read_tile hu i.isLt]

private theorem sum_bound (r m : ℕ) (xs : List ℕ) :
    sumOver r m xs + 2^(r+4) ≤ 2^(r+4+xs.length) := by
  induction xs with
  | nil => simp [sumOver]
  | cons x xs ih =>
    rw [sumOver,List.length_cons,← Nat.add_assoc,Nat.pow_succ 2 (r+4+xs.length)]
    have := bounded_count r (m &&& x)
    omega

def aggregate (w p m : ℕ) : List ℕ → ℕ
  | [] => 0
  | a::as =>
    let rest := aggregate w p m as
    reduce (w+p) (m &&& tile w a p) w + (rest + rest)

theorem lane_aggregate (r p m : ℕ) (xs : List ℕ)
    (small : r+4+xs.length ≤ 2^(r+4)) (hu : u < 2^p) :
    lane (r+4) u (aggregate (r+4) p m xs) = sumOver r (lane (r+4) u m) xs := by
  induction xs generalizing u with
  | nil => simp [aggregate,sumOver,lane]
  | cons x xs ih =>
    have le : r+4+xs.length ≤ 2^(r+4) := by simp only [List.length_cons] at small; omega
    have capacity (i : ℕ) :
        countBits r (lane (r+4) i m &&& x) + 2 * sumOver r (lane (r+4) i m) xs < 2^(2^(r+4)) := by
      have t := (sum_bound r (lane (r+4) i m) (x::xs)).trans (Nat.pow_le_pow_right (by decide) small)
      rw [sumOver] at t
      have := Nat.two_pow_pos (r+4)
      omega
    have add (i : ℕ) (hi : i < 2^p) :
        lane (r+4) i (aggregate (r+4) p m xs + aggregate (r+4) p m xs) =
          2 * sumOver r (lane (r+4) i m) xs := by
      rw [lane_add,ih le hi,two_mul]
      intro j hj
      rw [ih le (by omega)]
      have := capacity j
      omega
    rw [aggregate,lane_add,block _ _ _ hu,intersect _ _ _ hu,add _ hu,sumOver]
    intro j hj
    have h : j < 2^p := by omega
    rw [block _ _ _ h,intersect _ _ _ h,add _ h]
    exact capacity j

variable {k : ℕ}

private def gain (a : Ledger r k) (p v u : ℕ) :=
  if 3 ≤ p ∧ r+4+a.scores.length ≤ 2^(r+4) then
    16*(lane (r+4) u (reduce (r+4+p) v (r+4)) : ℤ)*a.price.mass -
      5*(lane (r+4) u (aggregate (r+4) p v a.scores) : ℤ)
  else a.gain (lane (r+4) u v)

private theorem gain_eq (a : Ledger r k) (v : ℕ) (hu : u < 2^p) :
    gain a p v u = a.gain (lane (r+4) u v) := by
  rw [gain]
  split
  · rename_i h
    rw [block _ _ _ hu,lane_aggregate _ _ _ _ h.2 hu,Ledger.gain]
  · rfl

/-- Check each lane's price once, before a bank is used in the different
image tests. The lane count includes padding copies in the last packet. -/
def paid (b : Block r k) :=
  (List.range (2^b.packet.p)).all fun j =>
    decide (0 ≤ gain b.ledger b.packet.p b.packet.mask j + 5*(b.packet.price : ℤ))

structure Priced (r k : ℕ) where
  data : Block r k
  proof : VerifiedTest (paid data)

def guard (bank : List (Priced r k)) (pointer m : ℕ) : Bool :=
  let j := pointer % 1024
  force (pointer / 1024) fun index => bank[index]?.any fun z =>
    decide (j < 2^z.data.packet.p) && (lane (r+4) j z.data.packet.mask == m)

theorem safe (patterns : Patterns r) (bank : List (Priced r k)) :
    Pivot.Spaces.Safe r k (guard bank) := by
  intro n i j distinct odd chart rank ptr m rep ok
  apply Section.safe patterns (bank.map Priced.data) i j distinct odd chart rank ptr m rep
  rw [guard,force_eq] at ok
  cases e : bank[ptr / 1024]? with
  | none => simp [e] at ok
  | some b =>
    simp only [e,Option.any_some,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at ok
    obtain ⟨hu,eq⟩ := ok
    have bound := List.all_eq_true.mp b.proof.holds _ (List.mem_range.mpr hu)
    rw [gain_eq _ _ hu,eq] at bound
    simp only [Section.guard,List.getElem?_map,e,Option.map_some,Option.any_some,
      Bool.and_eq_true,beq_iff_eq]
    exact ⟨⟨decide_eq_true hu,eq⟩,bound⟩

end Levine.LocalDoubleCut.Polar.Batch.Section.Scores
