import Levine.FiveHatFirstAxes

/-! Four exterior cuts suffice for each of the five distinct normals
of the first cyclic chart. Their weights are 4, 4, 2, and 1. The
reference totals 1148 over its 32 input words, giving the shared
loss budget 1148/32 minus 11 times 16/5, or 27/40. -/

namespace Levine.FiveHats.FirstCycle

open Certificate FiniteGame Finset HiddenSigns
open Distinct (Move Mode Bin Label Payload Rule)
open scoped BigOperators

def labels (i : Head) : Label := ![0,12,5,15,1] i
def referenceLabel (x : FlipPattern) : Label := labels (cell x)
def active (x : FlipPattern) (r : Label) : Prop := referenceCell false x < 5 ∧ r ≠ referenceLabel x
instance (x : FlipPattern) (r : Label) : Decidable (active x r) :=
  inferInstanceAs (Decidable (_ ∧ _))

def normal (a : Fin 5) : Label := ![2,6,7,8,11] a

private def indexOf (r : Label) : Option Head :=
  match r.val with
  | 0 => some 0
  | 12 => some 1
  | 5 => some 2
  | 15 => some 3
  | 1 => some 4
  | _ => none

private def partner (a : Fin 5) (r : Label) : Label :=
  ⟨r.val ^^^ (normal a).val, Nat.xor_lt_two_pow
    (show r.val < 2^4 from r.isLt) (show (normal a).val < 2^4 from (normal a).isLt)⟩

def headMode (i : Head) (sg : Bool) : Mode := (⟨i.val, Nat.lt_trans i.isLt (by decide)⟩, sg)

def decodeMode (a : Fin 5) (r : Label) (outsideSign : Bool) : Mode :=
  match indexOf r with
  | some j => headMode j true
  | none =>
    match indexOf (partner a r) with
    | some j => headMode j false
    | none => (5, outsideSign)

theorem reference_mode : ∀ a i s, decodeMode a (labels i) s = headMode i true := by decide +kernel

theorem decoded_labels : ∀ a r s,
    let bs := decodeMode a r s
    if h : bs.1.val < 5 then
      (if bs.2 then r = labels ⟨bs.1.val,h⟩ else r = partner a (labels ⟨bs.1.val,h⟩))
    else ∀ j : Head, r ≠ labels j ∧ r ≠ partner a (labels j) := by decide +kernel

def ruleOfDecoder {m : ℕ} (a : Fin 5) (choose : FlipPattern → Word m → Label)
    (outsideSign : FlipPattern → Word m → Bool) : Rule m :=
  fun x h => (choose x h, decodeMode a (choose x h) (outsideSign x h))

def graphWord (x : FlipPattern) : FlipPattern := (#[0, 2, 8, 10, 4, 6, 12, 14, 16, 18, 24, 26, 20, 22, 28, 30, 1, 3, 9, 11, 5, 7, 13, 15, 17, 19, 25, 27, 21, 23, 29, 31] : Array FlipPattern)[x.val]!

def originalToCycle (i : Head) : Head := ![0,4,2,3,1] i

theorem graphWord_correct : ∀ x i,
    2 * Exclusions.bit (graphWord x) i - 1 = wordSign x (originalToCycle i) := by decide +kernel

def cutSlot (a : Fin 5) : Fin 4 → Exclusions.Slot :=
  match a.val with
  | 0 => ![5, 7, 6, 9]
  | 1 => ![6, 10, 1, 0]
  | 2 => ![1, 10, 7, 11]
  | 3 => ![5, 6, 10, 13]
  | _ => ![1, 7, 5, 8]

def cutPrice (i : Fin 4) : ℤ := ![4,4,2,1] i

def raw (a : Fin 5) (x : FlipPattern) (r : Label) : ℤ :=
  ∑ i, cutPrice i * Exclusions.exterior 0 (cutSlot a i) (graphWord x) r

private def edgePrices (a : Fin 5) : Array ℤ :=
  match a.val with
  | 0 => #[2, 7, 5, 6, 4, 1, 3, 5, 7, 10, 8, 11, 9, 4, 6]
  | 1 => #[9, 10, 3, 4, 5, 6, 7, 4, 5, 6, 7, 8, 1, 2, 11]
  | 2 => #[4, 8, 4, 1, 5, 9, 5, 7, 3, 7, 11, 6, 2, 6, 10]
  | 3 => #[6, 11, 5, 9, 7, 2, 4, 3, 5, 8, 6, 10, 4, 1, 7]
  | _ => #[1, 6, 7, 2, 3, 4, 5, 5, 4, 11, 10, 7, 6, 9, 8]

private def edgePrice (a : Fin 5) (v : Exclusions.Slot) : ℤ := (edgePrices a)[v.val]!

private def entry (x : FlipPattern) (r : Label) (v : Exclusions.Slot) : ℤ :=
  let e := Exclusions.edge 0 v
  (Exclusions.bit (graphWord x) e.1 - Exclusions.bit (graphWord x) e.2) * Exclusions.phase r v

private theorem edgePrices_checked : ∀ (a : Fin 5) (v : Exclusions.Slot),
    (∑ i : Fin 4, if SevenHat.oddDot ((cutSlot a i).val+1) (v.val+1) then cutPrice i else 0)
    = edgePrice a v := by decide +kernel

private theorem raw_eq (a : Fin 5) (x : FlipPattern) (r : Label) :
    raw a x r = ∑ v, edgePrice a v * entry x r v := by
  have h := sum_exterior_weights cutPrice
    (fun i : Fin 4 => fun v : Exclusions.Slot => SevenHat.oddDot ((cutSlot a i).val+1) (v.val+1))
    (entry x r)
  simpa only [edgePrices_checked, raw, Exclusions.exterior, entry] using h

/-- A byte stores one exact graph score plus 128. All values are
verified against the fifteen ordered graph edges before use. -/
private def packedRows (a : Fin 5) : Array ℕ :=
  match a.val with
  | 0 => #[
    0x80808080808080808080808080808080, 0x5f758b757f7d83857d7b8183758ba18b, 0xa48c8e82748c6e7a727e5c7492868c74, 0x838199777389717f6f795d778791ad7f,
    0x8680705e9290808a807aa290706e7680, 0x65757b53918d838f7d75a3936579978b, 0xaa8c7e60869c6e8472787e8482748274, 0x89818955859971896f737f87777fa37f,
    0x787e7ea4766c788e8a9488728882825c, 0x5773899975697b93878f89757d8da367, 0x9c8a8ca66a7866887c9264669a888e50, 0x7b7f979b6975698d798d65698f93af5b,
    0x7e7e6e82887c78988a8eaa827870785c, 0x5d73797787797b9d8789ab856d7b9967, 0xa28a7c847c8866927c8c86768a768450, 0x817f87797b856997798787797f81a55b,
    0x7f817987857b976987797987817f5ba5, 0x5e76847c84789a6e84747a8a768a7cb0, 0xa38d8789798785637977557b93856799, 0x8282927e788488687672567e889088a4,
    0x85816965978b977387739b97716d51a5, 0x6476745a96889a78846e9c9a667872b0, 0xa98d77678b97856d7971778b83735d99, 0x8882825c8a948872766c788e787e7ea4,
    0x777f77ab7b678f77918d817989815d81, 0x567482a07a64927c8e88827c7e8c7e8c, 0x9b8b85ad6f737d71838b5d6d9b876975, 0x7a8090a26e70807680865e7090928a80,
    0x7d7f67898d778f819187a389796f5381, 0x5c74727e8c7492868e82a48c6e7a748c, 0xa18b758b81837d7b83857f7d8b755f75, 0x80808080808080808080808080808080]
  | 1 => #[
    0x80808080808080808080808080808080, 0x5e7a927680708090807080906e8aa286, 0xa494768278887e728a7e5c6c828e8878, 0x828e887878787e828a6e5c7c7098aa7e,
    0x8779855b978181878779a57b7f69797f, 0x65739751977181978769a58b6d739b85, 0xab8d7b5d8f897f799177816781778177, 0x89878d538f797f89916781776f81a37d,
    0x757b7fa1837575837d8b8b7d8b85815f, 0x53759197836575937d7b8b8d798fa365, 0x998f75a37b7d7375878967698d938957, 0x778987997b6d7385877967797b9dab5d,
    0x7c74847c9a76768a8484b0788a6e7a5e, 0x5a6e96729a66769a8474b08878789c64, 0xa0887a7e927e747c8e828c648c7c8256, 0x7e828c74926e748c8e728c747a86a45c,
    0x827e748c6e928c74728e748c867a5ca4, 0x607886826e828c84727e749c74847eaa, 0xa6926a8e669a8a667c8c50788888649c, 0x848c7c84668a8a767c7c5088769286a2,
    0x8977796785938d7b79879987856355a3, 0x67718b5d85838d8b79779997736d77a9, 0xad8b6f697d9b8b6d8385757387715d9b, 0x8b85815f7d8b8b7d83757583757b7fa1,
    0x777973ad718781776f997f89917f5d83, 0x557385a3717781876f897f997f897f89, 0x9b8d69af698f7f6979975b75938d657b, 0x79877ba5697f7f7979875b8581978781,
    0x7e7278888888827e7692a48490685682, 0x5c6c8a7e8878828e7682a4947e727888, 0xa2866e8a809080708090807092765e7a, 0x80808080808080808080808080808080]
  | 2 => #[
    0x80808080808080808080808080808080, 0x5c7894787e7276828a7e828e6c88a488, 0xa597797f7987857f87815b697b818779, 0x818f8d7777797b81917f5d776789ab81,
    0x8b837b5f8b837f8b7d75a1857d757581, 0x677b8f578975758d8773a393697d9989, 0xb09a745e848a848a84767c6e78767c7a, 0x8c928856827c7a8c8e747e7c647ea082,
    0x746e7ea48e747486728c8c7a8c92825c, 0x5066929c8c666a887c8a8e88789aa664, 0x998577a3877b7985798d676387938955, 0x757d8b9b856d6f87838b6971739bad5d,
    0x7f717983997773916f81ad7f8987775d, 0x5b698d7b97696993797faf8d758f9b65, 0xa4887282927e78907682886884887e56, 0x8080867a90706e9280808a767090a25e,
    0x80807a867090926e8080768a90705ea2, 0x5c788e7e6e8288708a7e78987c7882aa, 0xa59773856997976d878151738b71659b, 0x818f877d67898d6f917f5381777989a3,
    0x8b8375657b9391797d75978f8d6553a3, 0x677b895d7985877b8773999d796d77ab, 0xb09a6e64749a96788476727888665a9c, 0x8c92825c728c8c7a8e747486746e7ea4,
    0x746e78aa7e848674728c82849c82607e, 0x50668ca27c767c767c8a8492888a8486, 0x998571a9778b8b73798d5d6d97836777, 0x757d85a1757d8175838b5f7b838b8b7f,
    0x7f7173898987857f6f81a3899977557f, 0x5b69878187797b81797fa597857f7987, 0xa4886c88828e8a7e76827e7294785c78, 0x80808080808080808080808080808080]
  | 3 => #[
    0x80808080808080808080808080808080, 0x5c748c747e7a8e92726e8286748ca48c, 0xa29280807a8a707080805e6e90908676, 0x7e868c7478847e82726e6074849caa82,
    0x88767e5c948e7e888a78a482726c7882, 0x646a8a5092888c9a7c66a68866789c8e, 0xaa887e5c8e986e788a788270827c7e78, 0x867c8a508c927c8a7c6684767688a284,
    0x798581a5796979818797877f877b7f5b, 0x55798d9977638793798589857b87a367, 0x9b9781a5737369718797656d978b8551, 0x778b8d99716d7783798567738b97a95d,
    0x817b7f818d777789918fab817967775d, 0x5d6f8b758b71859b837dad876d739b69, 0xa38d7f8187816779918f896f89777d53, 0x7f818b75857b758b837d8b757d83a15f,
    0x817f758b7b858b757d83758b837d5fa1, 0x5d73817f797f99876f717791778983ad, 0xa391758b758f7b657d835379938d6597, 0x7f85817f738989776f71557f879989a3,
    0x897573678f93897d877b998d756957a3, 0x65697f5b8d8d978f79699b9369757baf, 0xab877367899d796d877b777b85795d99, 0x877b7f5b8797877f79697981798581a5,
    0x7a8476b0746e8476849a7c8a8a785e7c, 0x567882a47268928876887e907e848288, 0x9c9676b06e787466849a5a789a886472, 0x788a82a46c72827876885c7e8e94887e,
    0x827a748c887c827e8e92a08c7c64567e, 0x5e6e8080867690908080a29270707a8a, 0xa48c748c8286726e8e927e7a8c745c74, 0x80808080808080808080808080808080]
  | _ => #[
    0x80808080808080808080808080808080, 0x5b799779817f797b87857f816987a587, 0xa18b8381758b7b7d7d7f5f7585838b75, 0x7c849a7a768a747884845e766e8ab07c,
    0x8c8e6e5c8c867e8c7274a4927a747482, 0x678785558d8577877979a393637b9989, 0xad99715d819179896f7383877f777f77, 0x889288568290728476788288687ea47e,
    0x767080a2806e7a90809286708a90805e, 0x5169979b816d738b879785717397a565, 0x977b83a37579758d7d9165658f938b53, 0x72749a9c76786e8884966466789ab05a,
    0x827e6e7e8c74789c7286aa8284847460, 0x5d7785778d737197798ba9836d8b9967, 0xa389717f817f73996f85897789877f55, 0x7e828878827e6c94768a8878728ea45c,
    0x827e78887e82946c8a7678888e725ca4, 0x5d778f817f818d67917b7789777981ab, 0xa3897b89738d8f698775577d93756799, 0x7e829282748c88648e7a567e7c7c8ca0,
    0x8e8c66648a8892787c6a9c9a886650a6, 0x69857d5d8b878b73836f9b9b716d75ad, 0xaf9769657f938d7579697b8f8d695b9b, 0x8a90805e80928670806e7a90767080a2,
    0x786e78aa7e708e7c8a887e7898825c82, 0x53678fa37f6f8777918d7d7981898189, 0x99797bab737b897987875d6d9d856777, 0x747292a4747a82748e8c5c6e868c8c7e,
    0x847c66868a768c887c7ca28a92765084, 0x5f757d7f8b7585838381a18b7b7d758b, 0xa58769877f818785797b817f97795b79, 0x80808080808080808080808080808080]

private def cached (a : Fin 5) (x : FlipPattern) (r : Label) : ℤ :=
  ((((packedRows a)[x.val]! >>> (8*r.val)) &&& 255 : ℕ) : ℤ) - 128

set_option maxHeartbeats 0 in
set_option maxRecDepth 32768 in
private theorem cached_checked : ∀ (a : Fin 5) (x : FlipPattern) (r : Label),
    (∑ v, edgePrice a v * entry x r v) = cached a x r := by
  intro a
  fin_cases a <;> decide +kernel

private theorem raw_cached (a : Fin 5) (x : FlipPattern) (r : Label) :
    raw a x r = cached a x r := (raw_eq a x r).trans (cached_checked a x r)

private theorem cached_total : ∀ a, (∑ x, cached a x (referenceLabel x)) = 1148 := by decide +kernel

theorem reference_total (a : Fin 5) : (∑ x, raw a x (referenceLabel x)) = 1148 := by
  simpa only [raw_cached] using cached_total a

set_option maxHeartbeats 0 in
set_option maxRecDepth 32768 in
private theorem charges_checked : ∀ (a : Fin 5) (x : FlipPattern) (r : Label) (s : Bool),
    27 * (if active x r then denom (x, decodeMode a r s) else 0) ≤
      40 * (cached a x (referenceLabel x) - cached a x r) := by
  intro a
  fin_cases a <;> decide +kernel

theorem loss_pays (a : Fin 5) (x : FlipPattern) (r : Label) (s : Bool) :
    27 * (if active x r then denom (x, decodeMode a r s) else 0) ≤
      40 * (raw a x (referenceLabel x) - raw a x r) := by
  simpa only [raw_cached] using charges_checked a x r s

end Levine.FiveHats.FirstCycle
