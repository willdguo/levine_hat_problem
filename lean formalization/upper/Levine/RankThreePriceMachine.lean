import Levine.RankThreePriceData
import Levine.LowUnsignedShapeMachine
import Levine.RankThreeLowTargets.Prices
import Levine.RankThreeLowTargetData
import Levine.RankThreeSparseData
import Levine.GraphSpanKernelRoots

/-! Core-only price evaluation. A separate bridge checks the entire
width table and identifies this test with the geometric proof's test. -/
namespace Levine.RankThreePriceMachine
open LowSigned RankThreeLowModel RankThreeSparse

set_option exponentiation.threshold 4096

abbrev Planes := List Nat

private def nativeMask : Nat := 2^1024-1
private def fullMask : Nat := 2^2048-1

private def swap (j : Fin 11) (x : Nat) : Nat :=
  ((x <<< (2^j.val)) &&& GraphCutSpan.Kernel.highMask j.val) |||
  ((x >>> (2^j.val)) &&& (fullMask ^^^ GraphCutSpan.Kernel.highMask j.val))

private def low : Nat := 0xc01188230846308c1118a230c46388c09189230a46348c1918b230e463c8c05188a30946328c1518aa30d463a8c0d189a30b46368c1d18ba30f463e8c031886308c6318c1318a630cc6398c0b189630ac6358c1b18b630ec63d8c07188e309c6338c1718ae30dc63b8c0f189e30bc6378c1f18be30fc63f807f007e017c00f806f005e013c0078077006e015c00b8067004e011c003807b0076016c00d806b0056012c00580730066014c00980630046010c001807d007a017400e806d005a01340068075006a015400a8065004a011400280790072016400c8069005201240048071006201440088061004201040008c00188030806300c1018a030c06380c08189030a06340c1818b030e063c0c04188830906320c1418a830d063a0c0c189830b06360c1c18b830f063e0c02188430886310c1218a430c86390c0a189430a86350c1a18b430e863d0c06188c30986330c1618ac30d863b0c0e189c30b86370c1e18bc30f863f007e007c017800f006e005c01380070076006c015800b0066004c0118003007a0074016800d006a00540128005007200640148009006200440108001007c0078017000e006c0058013000600740068015000a00640048011000200780070016000c0068005001200040070006001400080060004001000000

private def high : Nat := 0x40108031005200ee70dce0b9c2738040128035005a00fe70fce0f9c2f381d4cba987533ea6373d6e7bdcf4b9edd4c9a9835336a6273d4e7b9cf439eccaa7955f2a8e5556dbadb65b6fb6dbcaa5955b2a865546db8db61b6f36da5e7cbce979e2f38f961f2d3e597cb65e7ebced79eaf39f963f2d7e59fcb7b97f72eee5edcb91e623cd47998f37b97d72eae5e5cb81e603cd07990f362da45b58b6816d48ab915622af455a2da65b5cb6896d58abb15662afc55b33c86780cf319e294d529ba5344a6c33ca6784cf399e394d729be534ca6da7134e369c5d38f000e000c0028001a7114e329c5538e000c00080020000

private def fragment (raw i : Nat) := ((raw >>> (15*i)) % 32768) % 1024

private def key (n : Nat) :=
  fragment low (n%256) ^^^ fragment high ((n >>> 8)%128)

private def pad (l : Planes) (n : Nat) := l ++ List.replicate (n-l.length) 0

private def addPlanes : List Nat → List Nat → Nat → List Nat
  | [],[],c => [c]
  | x::xs,y::ys,c => (x ^^^ y ^^^ c) :: addPlanes xs ys ((x &&& y) ||| ((x ^^^ y) &&& c))
  | _,_,_ => []

private def plus (a b : Planes) : Planes :=
  let n := max a.length b.length
  addPlanes (pad a n) (pad b n) 0

private def total (xs : List Planes) := xs.foldr plus []

private def belowAux : List Nat → Nat → Nat → Nat
  | [],n,c => if n=0 then c else fullMask
  | x::xs,n,c => let nx := fullMask ^^^ x
    belowAux xs (n/2) (if n%2=1 then nx ||| c else nx &&& c)

private def below (xs : List Nat) (n : Nat) := belowAux xs n 0

private def scanConstant (tags : Array Nat) (mask : Nat) :=
  ((tags.toList.zipIdx.filter (fun p => !mask.testBit p.2)).map (fun p => cap p.1)).sum

private def force {α : Type} (n : Nat) (k : Nat → α) : α :=
  match n with | 0 => k 0 | t+1 => k (t+1)

private def translate (x m : Nat) : Nat → Nat
  | 0 => m
  | j+1 =>
    if h : j < 11 then
      if x.testBit j then force (translate x m j) (swap ⟨j,h⟩)
      else translate x m j
    else translate x m j

private def rotated (L : Layout) (bank : Nat → Planes) (p : Nat × Nat) :=
  force (key (L.negAt p.2)) fun x =>
    force p.1 fun c => (bank c).map (fun y => translate x y 11)

private def add : Planes → Planes → Nat → Planes
  | [], [], c => [c]
  | x :: xs, y :: ys, c =>
    force x fun a => force y fun b => force (a ^^^ b) fun s =>
      (s ^^^ c) :: force ((a &&& b) ||| (s &&& c)) (add xs ys)
  | _,_,_ => []

private def pairs : List Planes → List Planes
  | a :: b :: xs =>
    let n := max a.length b.length
    add (pad a n) (pad b n) 0 :: pairs xs
  | xs => xs

private def sumPairs : Nat → List Planes → Planes
  | 0, xs => total xs
  | n+1, xs => sumPairs n (pairs xs)

private def mirror (L : Layout) (p : Nat × Nat) := (p.1, p.2 ^^^ (2^L.count-1))

private def paidPairs (L : Layout) (bank : Nat → Planes) (half : List (Nat × Nat)) : Planes :=
  0 :: sumPairs L.count (half.map (rotated L bank))

def paired (L : Layout) (bank : Nat → Planes) (tags : Array Nat) (mask exception : Nat) :=
  let price := scanConstant tags mask
  let xs := tags.toList.zipIdx.filter (fun p => mask.testBit p.2)
  let half := xs.take (xs.length/2)
  ((tags.toList.all (fun c => decide (cap c < 15) && decide (c < 32768)) &&
    decide (price ≤ 6*2^L.count)) &&
    (xs == half ++ half.reverse.map (mirror L))) &&
    (((below (paidPairs L bank half) (6*2^L.count-price+1) ||| exception) &&&
      nativeMask) == nativeMask)

private def words (s : List Nat) :=
  s.foldl (fun cs v => cs ++ cs.map (fun c => c ^^^ v)) [0]

private def cuts (s : List Nat) := (words s).toArray

private def marked : List (Fin 1024) → Nat
  | [] => 0
  | a::as => 2^a.val ||| marked as

def testWith (bank : Nat → Planes) (i : Nat) :=
  let v := code i
  let s := RankThreeLowData.unpackStars v
  let entry := extra (v >>> 274)
  let layout : Layout := ⟨v%16-1, (v >>> 154)%2^60, (v >>> 214)%2^60⟩
  let exception := marked (entry.1.map Prod.fst ++ entry.2)
  LowUnsigned.shapeOK layout s &&
    ((paired layout bank (cuts s) (mask i) exception &&
      entry.1.all (fun a => (cost a.2).raw.fits layout a.1)) &&
      entry.2.all (fun z => decide ((i,z.val) ∈ links)))

def test (i : Nat) := testWith RankThreePriceData.width i

end Levine.RankThreePriceMachine
