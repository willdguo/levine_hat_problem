import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow0004_00

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0004_0448 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,5),(1,0,10)],[0,2,5,6,7],597983232⟩

theorem verified0004_0448 : state0004_0448.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0448 (by kernel_check_true)

def state0004_0449 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,5),(1,0,5)],[0,2,5,6,7],583729152⟩

theorem verified0004_0449 : state0004_0449.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0449 (by kernel_check_true)

def state0004_0450 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,5),(1,0,4)],[0,2,5,6,7],579305472⟩

theorem verified0004_0450 : state0004_0450.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0450 (by kernel_check_true)

def state0004_0451 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,6),(1,0,2),(2,1,2),(5,0,4),(6,1,4)],[0,7],1325727744⟩

theorem verified0004_0451 : state0004_0451.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0451 (by kernel_check_true)

def state0004_0452 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,6),(1,0,2),(2,1,2),(5,0,4)],[0,6,7],1100120064⟩

private def saved0004_0452 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0451 verified0004_0451 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0452 : state0004_0452.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0452 state0004_0452 (by kernel_check_true)

def state0004_0453 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,6),(1,0,2),(2,1,2),(5,0,11)],[0,6,7],1037205504⟩

theorem verified0004_0453 : state0004_0453.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0453 (by kernel_check_true)

def state0004_0454 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,6),(1,0,2),(2,1,2),(5,0,3)],[0,6,7],1029341184⟩

theorem verified0004_0454 : state0004_0454.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0454 (by kernel_check_true)

def state0004_0455 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,6),(1,0,2),(2,1,2),(5,0,7)],[0,6,7],1033764864⟩

theorem verified0004_0455 : state0004_0455.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0455 (by kernel_check_true)

def state0004_0456 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,6),(1,0,2),(2,1,2)],[0,5,6,7],886898688⟩

private def saved0004_0456 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0452 verified0004_0452 (
    PriceSearch.Saved.insert state0004_0453 verified0004_0453 (
    PriceSearch.Saved.insert state0004_0454 verified0004_0454 (
    PriceSearch.Saved.insert state0004_0455 verified0004_0455 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))

theorem verified0004_0456 : state0004_0456.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0456 state0004_0456 (by kernel_check_true)

def state0004_0457 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,6),(1,0,2),(2,1,11)],[0,5,6,7],811548672⟩

theorem verified0004_0457 : state0004_0457.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0457 (by kernel_check_true)

def state0004_0458 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,6),(1,0,2),(2,1,8)],[0,5,6,7],807862272⟩

theorem verified0004_0458 : state0004_0458.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0458 (by kernel_check_true)

def state0004_0459 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,6),(1,0,2),(2,1,10)],[0,5,6,7],807862272⟩

theorem verified0004_0459 : state0004_0459.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0459 (by kernel_check_true)

def state0004_0460 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,6),(1,0,2),(2,1,3)],[0,5,6,7],813760512⟩

theorem verified0004_0460 : state0004_0460.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0460 (by kernel_check_true)

def state0004_0461 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,6),(1,0,2),(2,1,7)],[0,5,6,7],809336832⟩

theorem verified0004_0461 : state0004_0461.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0461 (by kernel_check_true)

def state0004_0462 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,6),(1,0,2),(2,1,9)],[0,5,6,7],809336832⟩

theorem verified0004_0462 : state0004_0462.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0462 (by kernel_check_true)

def state0004_0463 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,6),(1,0,2)],[0,2,5,6,7],652541952⟩

private def saved0004_0463 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0456 verified0004_0456 (
    PriceSearch.Saved.insert state0004_0457 verified0004_0457 (
    PriceSearch.Saved.insert state0004_0458 verified0004_0458 (
    PriceSearch.Saved.insert state0004_0459 verified0004_0459 (
    PriceSearch.Saved.insert state0004_0460 verified0004_0460 (
    PriceSearch.Saved.insert state0004_0461 verified0004_0461 (
    PriceSearch.Saved.insert state0004_0462 verified0004_0462 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))

theorem verified0004_0463 : state0004_0463.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0463 state0004_0463 (by kernel_check_true)

def state0004_0464 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,6),(1,0,3)],[0,2,5,6,7],609288192⟩

theorem verified0004_0464 : state0004_0464.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0464 (by kernel_check_true)

def state0004_0465 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,6),(1,0,1)],[0,2,5,6,7],596508672⟩

theorem verified0004_0465 : state0004_0465.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0465 (by kernel_check_true)

def state0004_0466 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,6),(1,0,11)],[0,2,5,6,7],601915392⟩

theorem verified0004_0466 : state0004_0466.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0466 (by kernel_check_true)

def state0004_0467 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,6),(1,0,8)],[0,2,5,6,7],597491712⟩

theorem verified0004_0467 : state0004_0467.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0467 (by kernel_check_true)

def state0004_0468 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,6),(1,0,10)],[0,2,5,6,7],597491712⟩

theorem verified0004_0468 : state0004_0468.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0468 (by kernel_check_true)

def state0004_0469 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,6),(1,0,5)],[0,2,5,6,7],599457792⟩

theorem verified0004_0469 : state0004_0469.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0469 (by kernel_check_true)

def state0004_0470 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,6),(1,0,7)],[0,2,5,6,7],597983232⟩

theorem verified0004_0470 : state0004_0470.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0470 (by kernel_check_true)

def state0004_0471 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,6),(1,0,9)],[0,2,5,6,7],597983232⟩

theorem verified0004_0471 : state0004_0471.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0471 (by kernel_check_true)

def state0004_0472 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,6),(1,0,6)],[0,2,5,6,7],583729152⟩

theorem verified0004_0472 : state0004_0472.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0472 (by kernel_check_true)

def state0004_0473 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,6),(1,0,4)],[0,2,5,6,7],579305472⟩

theorem verified0004_0473 : state0004_0473.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0473 (by kernel_check_true)

def state0004_0474 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,11,3),(5,0,4)],[0,1,2,6,7],613711872⟩

theorem verified0004_0474 : state0004_0474.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0474 (by kernel_check_true)

def state0004_0475 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,4,3),(1,0,2)],[0,2,5,6,7],603881472⟩

theorem verified0004_0475 : state0004_0475.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0475 (by kernel_check_true)

def state0004_0476 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,1,5)],[0,1,2,5,6,7],438239232⟩

private def saved0004_0476 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0440 verified0004_0440 (
    PriceSearch.Saved.insert state0004_0441 verified0004_0441 (
    PriceSearch.Saved.insert state0004_0442 verified0004_0442 (
    PriceSearch.Saved.insert state0004_0443 verified0004_0443 (
    PriceSearch.Saved.insert state0004_0444 verified0004_0444 (
    PriceSearch.Saved.insert state0004_0445 verified0004_0445 (
    PriceSearch.Saved.insert state0004_0446 verified0004_0446 (
    PriceSearch.Saved.insert state0004_0447 verified0004_0447 (
    PriceSearch.Saved.insert state0004_0448 verified0004_0448 (
    PriceSearch.Saved.insert state0004_0449 verified0004_0449 (
    PriceSearch.Saved.insert state0004_0450 verified0004_0450 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))))))

theorem verified0004_0476 : state0004_0476.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0476 state0004_0476 (by kernel_check_true)

def state0004_0477 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,1,6)],[0,1,2,5,6,7],438239232⟩

private def saved0004_0477 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0463 verified0004_0463 (
    PriceSearch.Saved.insert state0004_0464 verified0004_0464 (
    PriceSearch.Saved.insert state0004_0465 verified0004_0465 (
    PriceSearch.Saved.insert state0004_0466 verified0004_0466 (
    PriceSearch.Saved.insert state0004_0467 verified0004_0467 (
    PriceSearch.Saved.insert state0004_0468 verified0004_0468 (
    PriceSearch.Saved.insert state0004_0469 verified0004_0469 (
    PriceSearch.Saved.insert state0004_0470 verified0004_0470 (
    PriceSearch.Saved.insert state0004_0471 verified0004_0471 (
    PriceSearch.Saved.insert state0004_0472 verified0004_0472 (
    PriceSearch.Saved.insert state0004_0473 verified0004_0473 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))))))

theorem verified0004_0477 : state0004_0477.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0477 state0004_0477 (by kernel_check_true)

def state0004_0478 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],500662272⟩

private def saved0004_0478 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0164 verified0004_0164 (
    PriceSearch.Saved.insert state0004_0165 verified0004_0165 (
    PriceSearch.Saved.insert state0004_0166 verified0004_0166 (
    PriceSearch.Saved.insert state0004_0167 verified0004_0167 (
    PriceSearch.Saved.insert state0004_0168 verified0004_0168 (
    PriceSearch.Saved.insert state0004_0169 verified0004_0169 (
    PriceSearch.Saved.insert state0004_0170 verified0004_0170 (
    PriceSearch.Saved.insert state0004_0171 verified0004_0171 (
    PriceSearch.Saved.insert state0004_0172 verified0004_0172 (
    PriceSearch.Saved.insert state0004_0173 verified0004_0173 (
    PriceSearch.Saved.insert state0004_0174 verified0004_0174 (
    PriceSearch.Saved.insert state0004_0175 verified0004_0175 (
    PriceSearch.Saved.insert state0004_0176 verified0004_0176 (
    PriceSearch.Saved.insert state0004_0177 verified0004_0177 (
    PriceSearch.Saved.insert state0004_0178 verified0004_0178 (
    PriceSearch.Saved.insert state0004_0179 verified0004_0179 (
    PriceSearch.Saved.insert state0004_0180 verified0004_0180 (
    PriceSearch.Saved.insert state0004_0181 verified0004_0181 (
    PriceSearch.Saved.insert state0004_0182 verified0004_0182 (
    PriceSearch.Saved.insert state0004_0183 verified0004_0183 (
    PriceSearch.Saved.insert state0004_0184 verified0004_0184 (
    PriceSearch.Saved.insert state0004_0185 verified0004_0185 (
    PriceSearch.Saved.insert state0004_0186 verified0004_0186 (
    PriceSearch.Saved.insert state0004_0187 verified0004_0187 (
    PriceSearch.Saved.insert state0004_0188 verified0004_0188 (
    PriceSearch.Saved.insert state0004_0189 verified0004_0189 (
    PriceSearch.Saved.insert state0004_0190 verified0004_0190 (
    PriceSearch.Saved.insert state0004_0191 verified0004_0191 (
    PriceSearch.Saved.insert state0004_0192 verified0004_0192 (
    PriceSearch.Saved.insert state0004_0193 verified0004_0193 (
    PriceSearch.Saved.insert state0004_0194 verified0004_0194 (
    PriceSearch.Saved.insert state0004_0195 verified0004_0195 (
    PriceSearch.Saved.insert state0004_0196 verified0004_0196 (
    PriceSearch.Saved.insert state0004_0197 verified0004_0197 (
    PriceSearch.Saved.insert state0004_0198 verified0004_0198 (
    PriceSearch.Saved.insert state0004_0199 verified0004_0199 (
    PriceSearch.Saved.insert state0004_0200 verified0004_0200 (
    PriceSearch.Saved.insert state0004_0201 verified0004_0201 (
    PriceSearch.Saved.insert state0004_0202 verified0004_0202 (
    PriceSearch.Saved.insert state0004_0203 verified0004_0203 (
    PriceSearch.Saved.insert state0004_0204 verified0004_0204 (
    PriceSearch.Saved.insert state0004_0205 verified0004_0205 (
    PriceSearch.Saved.insert state0004_0206 verified0004_0206 (
    PriceSearch.Saved.insert state0004_0207 verified0004_0207 (
    PriceSearch.Saved.insert state0004_0208 verified0004_0208 (
    PriceSearch.Saved.insert state0004_0209 verified0004_0209 (
    PriceSearch.Saved.insert state0004_0210 verified0004_0210 (
    PriceSearch.Saved.insert state0004_0211 verified0004_0211 (
    PriceSearch.Saved.insert state0004_0212 verified0004_0212 (
    PriceSearch.Saved.insert state0004_0213 verified0004_0213 (
    PriceSearch.Saved.insert state0004_0214 verified0004_0214 (
    PriceSearch.Saved.insert state0004_0215 verified0004_0215 (
    PriceSearch.Saved.insert state0004_0216 verified0004_0216 (
    PriceSearch.Saved.insert state0004_0217 verified0004_0217 (
    PriceSearch.Saved.insert state0004_0218 verified0004_0218 (
    PriceSearch.Saved.insert state0004_0219 verified0004_0219 (
    PriceSearch.Saved.insert state0004_0220 verified0004_0220 (
    PriceSearch.Saved.insert state0004_0221 verified0004_0221 (
    PriceSearch.Saved.insert state0004_0222 verified0004_0222 (
    PriceSearch.Saved.insert state0004_0223 verified0004_0223 (
    PriceSearch.Saved.insert state0004_0224 verified0004_0224 (
    PriceSearch.Saved.insert state0004_0225 verified0004_0225 (
    PriceSearch.Saved.insert state0004_0226 verified0004_0226 (
    PriceSearch.Saved.insert state0004_0227 verified0004_0227 (
    PriceSearch.Saved.insert state0004_0228 verified0004_0228 (
    PriceSearch.Saved.insert state0004_0229 verified0004_0229 (
    PriceSearch.Saved.insert state0004_0230 verified0004_0230 (
    PriceSearch.Saved.insert state0004_0231 verified0004_0231 (
    PriceSearch.Saved.insert state0004_0232 verified0004_0232 (
    PriceSearch.Saved.insert state0004_0233 verified0004_0233 (
    PriceSearch.Saved.insert state0004_0234 verified0004_0234 (
    PriceSearch.Saved.insert state0004_0235 verified0004_0235 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0004_0478 : state0004_0478.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0478 state0004_0478 (by kernel_check_true)

def state0004_0479 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,1,11)],[0,1,2,5,6,7],446103552⟩

private def saved0004_0479 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0308 verified0004_0308 (
    PriceSearch.Saved.insert state0004_0309 verified0004_0309 (
    PriceSearch.Saved.insert state0004_0310 verified0004_0310 (
    PriceSearch.Saved.insert state0004_0311 verified0004_0311 (
    PriceSearch.Saved.insert state0004_0312 verified0004_0312 (
    PriceSearch.Saved.insert state0004_0313 verified0004_0313 (
    PriceSearch.Saved.insert state0004_0314 verified0004_0314 (
    PriceSearch.Saved.insert state0004_0315 verified0004_0315 (
    PriceSearch.Saved.insert state0004_0316 verified0004_0316 (
    PriceSearch.Saved.insert state0004_0317 verified0004_0317 (
    PriceSearch.Saved.insert state0004_0318 verified0004_0318 (
    PriceSearch.Saved.insert state0004_0319 verified0004_0319 (
    PriceSearch.Saved.insert state0004_0320 verified0004_0320 (
    PriceSearch.Saved.insert state0004_0321 verified0004_0321 (
    PriceSearch.Saved.insert state0004_0322 verified0004_0322 (
    PriceSearch.Saved.insert state0004_0323 verified0004_0323 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))))))))

theorem verified0004_0479 : state0004_0479.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0479 state0004_0479 (by kernel_check_true)

def state0004_0480 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,1,7)],[0,1,2,5,6,7],442662912⟩

private def saved0004_0480 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0338 verified0004_0338 (
    PriceSearch.Saved.insert state0004_0339 verified0004_0339 (
    PriceSearch.Saved.insert state0004_0340 verified0004_0340 (
    PriceSearch.Saved.insert state0004_0341 verified0004_0341 (
    PriceSearch.Saved.insert state0004_0342 verified0004_0342 (
    PriceSearch.Saved.insert state0004_0343 verified0004_0343 (
    PriceSearch.Saved.insert state0004_0344 verified0004_0344 (
    PriceSearch.Saved.insert state0004_0345 verified0004_0345 (
    PriceSearch.Saved.insert state0004_0346 verified0004_0346 (
    PriceSearch.Saved.insert state0004_0347 verified0004_0347 (
    PriceSearch.Saved.insert state0004_0348 verified0004_0348 (
    PriceSearch.Saved.insert state0004_0349 verified0004_0349 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))))

theorem verified0004_0480 : state0004_0480.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0480 state0004_0480 (by kernel_check_true)

def state0004_0481 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,1,8)],[0,1,2,5,6,7],442662912⟩

private def saved0004_0481 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0364 verified0004_0364 (
    PriceSearch.Saved.insert state0004_0365 verified0004_0365 (
    PriceSearch.Saved.insert state0004_0366 verified0004_0366 (
    PriceSearch.Saved.insert state0004_0367 verified0004_0367 (
    PriceSearch.Saved.insert state0004_0368 verified0004_0368 (
    PriceSearch.Saved.insert state0004_0369 verified0004_0369 (
    PriceSearch.Saved.insert state0004_0370 verified0004_0370 (
    PriceSearch.Saved.insert state0004_0371 verified0004_0371 (
    PriceSearch.Saved.insert state0004_0372 verified0004_0372 (
    PriceSearch.Saved.insert state0004_0373 verified0004_0373 (
    PriceSearch.Saved.insert state0004_0374 verified0004_0374 (
    PriceSearch.Saved.insert state0004_0375 verified0004_0375 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))))

theorem verified0004_0481 : state0004_0481.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0481 state0004_0481 (by kernel_check_true)

def state0004_0482 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,1,9)],[0,1,2,5,6,7],442662912⟩

private def saved0004_0482 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0390 verified0004_0390 (
    PriceSearch.Saved.insert state0004_0391 verified0004_0391 (
    PriceSearch.Saved.insert state0004_0392 verified0004_0392 (
    PriceSearch.Saved.insert state0004_0393 verified0004_0393 (
    PriceSearch.Saved.insert state0004_0394 verified0004_0394 (
    PriceSearch.Saved.insert state0004_0395 verified0004_0395 (
    PriceSearch.Saved.insert state0004_0396 verified0004_0396 (
    PriceSearch.Saved.insert state0004_0397 verified0004_0397 (
    PriceSearch.Saved.insert state0004_0398 verified0004_0398 (
    PriceSearch.Saved.insert state0004_0399 verified0004_0399 (
    PriceSearch.Saved.insert state0004_0400 verified0004_0400 (
    PriceSearch.Saved.insert state0004_0401 verified0004_0401 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))))

theorem verified0004_0482 : state0004_0482.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0482 state0004_0482 (by kernel_check_true)

def state0004_0483 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,1,10)],[0,1,2,5,6,7],442662912⟩

private def saved0004_0483 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0416 verified0004_0416 (
    PriceSearch.Saved.insert state0004_0417 verified0004_0417 (
    PriceSearch.Saved.insert state0004_0418 verified0004_0418 (
    PriceSearch.Saved.insert state0004_0419 verified0004_0419 (
    PriceSearch.Saved.insert state0004_0420 verified0004_0420 (
    PriceSearch.Saved.insert state0004_0421 verified0004_0421 (
    PriceSearch.Saved.insert state0004_0422 verified0004_0422 (
    PriceSearch.Saved.insert state0004_0423 verified0004_0423 (
    PriceSearch.Saved.insert state0004_0424 verified0004_0424 (
    PriceSearch.Saved.insert state0004_0425 verified0004_0425 (
    PriceSearch.Saved.insert state0004_0426 verified0004_0426 (
    PriceSearch.Saved.insert state0004_0427 verified0004_0427 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))))

theorem verified0004_0483 : state0004_0483.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0483 state0004_0483 (by kernel_check_true)

def state0004_0484 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,1,0)],[0,1,2,5,6,7],429391872⟩

private def saved0004_0484 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0276 verified0004_0276 (
    PriceSearch.Saved.insert state0004_0277 verified0004_0277 (
    PriceSearch.Saved.insert state0004_0278 verified0004_0278 (
    PriceSearch.Saved.insert state0004_0279 verified0004_0279 (
    PriceSearch.Saved.insert state0004_0280 verified0004_0280 (
    PriceSearch.Saved.insert state0004_0281 verified0004_0281 (
    PriceSearch.Saved.insert state0004_0282 verified0004_0282 (
    PriceSearch.Saved.insert state0004_0283 verified0004_0283 (
    PriceSearch.Saved.insert state0004_0284 verified0004_0284 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))))

theorem verified0004_0484 : state0004_0484.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0484 state0004_0484 (by kernel_check_true)

def state0004_0485 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,1,4)],[0,1,2,5,6,7],448561152⟩

private def saved0004_0485 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0259 verified0004_0259 (
    PriceSearch.Saved.insert state0004_0260 verified0004_0260 (
    PriceSearch.Saved.insert state0004_0261 verified0004_0261 (
    PriceSearch.Saved.insert state0004_0262 verified0004_0262 (
    PriceSearch.Saved.insert state0004_0263 verified0004_0263 (
    PriceSearch.Saved.insert state0004_0264 verified0004_0264 (
    PriceSearch.Saved.insert state0004_0265 verified0004_0265 (
    PriceSearch.Saved.insert state0004_0266 verified0004_0266 (
    PriceSearch.Saved.insert state0004_0267 verified0004_0267 (
    PriceSearch.Saved.insert state0004_0268 verified0004_0268 (
    PriceSearch.Saved.insert state0004_0269 verified0004_0269 (
    PriceSearch.Saved.insert state0004_0270 verified0004_0270 (
    PriceSearch.Saved.insert state0004_0271 verified0004_0271 (
    PriceSearch.Saved.insert state0004_0272 verified0004_0272 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))))))

theorem verified0004_0485 : state0004_0485.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0485 state0004_0485 (by kernel_check_true)

def state0004_0486 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,7,3)],[0,1,2,5,6,7],387121152⟩

theorem verified0004_0486 : state0004_0486.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0486 (by kernel_check_true)

def state0004_0487 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,8,3)],[0,1,2,5,6,7],387121152⟩

theorem verified0004_0487 : state0004_0487.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0487 (by kernel_check_true)

def state0004_0488 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,9,3)],[0,1,2,5,6,7],387121152⟩

theorem verified0004_0488 : state0004_0488.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0488 (by kernel_check_true)

def state0004_0489 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,3)],[0,1,2,5,6,7],387121152⟩

theorem verified0004_0489 : state0004_0489.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0489 (by kernel_check_true)

def state0004_0490 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,1,2)],[0,1,2,5,6,7],449544192⟩

private def saved0004_0490 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0243 verified0004_0243 (
    PriceSearch.Saved.insert state0004_0244 verified0004_0244 (
    PriceSearch.Saved.insert state0004_0245 verified0004_0245 (
    PriceSearch.Saved.insert state0004_0246 verified0004_0246 (
    PriceSearch.Saved.insert state0004_0247 verified0004_0247 (
    PriceSearch.Saved.insert state0004_0248 verified0004_0248 (
    PriceSearch.Saved.insert state0004_0249 verified0004_0249 (
    PriceSearch.Saved.insert state0004_0250 verified0004_0250 (
    PriceSearch.Saved.insert state0004_0251 verified0004_0251 (
    PriceSearch.Saved.insert state0004_0252 verified0004_0252 (
    PriceSearch.Saved.insert state0004_0253 verified0004_0253 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))))))

theorem verified0004_0490 : state0004_0490.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0490 state0004_0490 (by kernel_check_true)

def state0004_0491 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,11,3)],[0,1,2,5,6,7],390807552⟩

private def saved0004_0491 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0474 verified0004_0474 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0491 : state0004_0491.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0491 state0004_0491 (by kernel_check_true)

def state0004_0492 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,2,3)],[0,1,2,5,6,7],387612672⟩

theorem verified0004_0492 : state0004_0492.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0492 (by kernel_check_true)

def state0004_0493 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,4,3)],[0,1,2,5,6,7],385646592⟩

private def saved0004_0493 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0475 verified0004_0475 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0493 : state0004_0493.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0493 state0004_0493 (by kernel_check_true)

def state0004_0494 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,5,3)],[0,1,2,5,6,7],381222912⟩

theorem verified0004_0494 : state0004_0494.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0494 (by kernel_check_true)

def state0004_0495 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,6,3)],[0,1,2,5,6,7],381222912⟩

theorem verified0004_0495 : state0004_0495.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0495 (by kernel_check_true)

def state0004_0496 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,0,3)],[0,1,2,5,6,7],374833152⟩

theorem verified0004_0496 : state0004_0496.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0496 (by kernel_check_true)

def state0004_0497 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,11,4)],[0,1,2,5,6,7],337231872⟩

theorem verified0004_0497 : state0004_0497.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0497 (by kernel_check_true)

def state0004_0498 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,11,0)],[0,1,2,5,6,7],345833472⟩

theorem verified0004_0498 : state0004_0498.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0498 (by kernel_check_true)

def state0004_0499 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,2,4)],[0,1,2,5,6,7],335511552⟩

theorem verified0004_0499 : state0004_0499.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0499 (by kernel_check_true)

def state0004_0500 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,7,4)],[0,1,2,5,6,7],335020032⟩

theorem verified0004_0500 : state0004_0500.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0500 (by kernel_check_true)

def state0004_0501 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,8,4)],[0,1,2,5,6,7],335020032⟩

theorem verified0004_0501 : state0004_0501.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0501 (by kernel_check_true)

def state0004_0502 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,9,4)],[0,1,2,5,6,7],335020032⟩

theorem verified0004_0502 : state0004_0502.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0502 (by kernel_check_true)

def state0004_0503 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,4)],[0,1,2,5,6,7],335020032⟩

theorem verified0004_0503 : state0004_0503.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0503 (by kernel_check_true)

def state0004_0504 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,2,0)],[0,1,2,5,6,7],341901312⟩

theorem verified0004_0504 : state0004_0504.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0504 (by kernel_check_true)

def state0004_0505 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,7,0)],[0,1,2,5,6,7],338952192⟩

theorem verified0004_0505 : state0004_0505.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0505 (by kernel_check_true)

def state0004_0506 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,8,0)],[0,1,2,5,6,7],338952192⟩

theorem verified0004_0506 : state0004_0506.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0506 (by kernel_check_true)

def state0004_0507 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,9,0)],[0,1,2,5,6,7],338952192⟩

theorem verified0004_0507 : state0004_0507.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0507 (by kernel_check_true)

def state0004_0508 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,0)],[0,1,2,5,6,7],338952192⟩

theorem verified0004_0508 : state0004_0508.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0508 (by kernel_check_true)

def state0004_0509 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,11,5)],[0,1,2,5,6,7],337969152⟩

theorem verified0004_0509 : state0004_0509.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0509 (by kernel_check_true)

def state0004_0510 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,11,6)],[0,1,2,5,6,7],337969152⟩

theorem verified0004_0510 : state0004_0510.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0510 (by kernel_check_true)

def state0004_0511 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,11,2)],[0,1,2,5,6,7],336740352⟩

theorem verified0004_0511 : state0004_0511.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0511 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0004_0512 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,2,11)],[0,1,2,5,6,7],329367552⟩

theorem verified0004_0512 : state0004_0512.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0512 (by kernel_check_true)

def state0004_0513 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,4,5)],[0,1,2,5,6,7],329121792⟩

theorem verified0004_0513 : state0004_0513.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0513 (by kernel_check_true)

def state0004_0514 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,4,6)],[0,1,2,5,6,7],329121792⟩

theorem verified0004_0514 : state0004_0514.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0514 (by kernel_check_true)

def state0004_0515 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,1),(4,11,12)],[0,1,2,5,6,7],333053952⟩

theorem verified0004_0515 : state0004_0515.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0515 (by kernel_check_true)

def state0004_0516 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,0,7)],[0,1,2,5,6,7],316833792⟩

theorem verified0004_0516 : state0004_0516.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0516 (by kernel_check_true)

def state0004_0517 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,0,8)],[0,1,2,5,6,7],316833792⟩

theorem verified0004_0517 : state0004_0517.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0517 (by kernel_check_true)

def state0004_0518 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,0,9)],[0,1,2,5,6,7],316833792⟩

theorem verified0004_0518 : state0004_0518.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0518 (by kernel_check_true)

def state0004_0519 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,0,10)],[0,1,2,5,6,7],316833792⟩

theorem verified0004_0519 : state0004_0519.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0519 (by kernel_check_true)

def state0004_0520 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,7,5)],[0,1,2,5,6,7],334036992⟩

theorem verified0004_0520 : state0004_0520.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0520 (by kernel_check_true)

def state0004_0521 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,8,6)],[0,1,2,5,6,7],334036992⟩

theorem verified0004_0521 : state0004_0521.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0521 (by kernel_check_true)

def state0004_0522 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,9,5)],[0,1,2,5,6,7],334036992⟩

theorem verified0004_0522 : state0004_0522.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0522 (by kernel_check_true)

def state0004_0523 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,6)],[0,1,2,5,6,7],334036992⟩

theorem verified0004_0523 : state0004_0523.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0523 (by kernel_check_true)

def state0004_0524 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,11,7)],[0,1,2,5,6,7],334774272⟩

theorem verified0004_0524 : state0004_0524.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0524 (by kernel_check_true)

def state0004_0525 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,11,8)],[0,1,2,5,6,7],334774272⟩

theorem verified0004_0525 : state0004_0525.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0525 (by kernel_check_true)

def state0004_0526 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,11,9)],[0,1,2,5,6,7],334774272⟩

theorem verified0004_0526 : state0004_0526.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0526 (by kernel_check_true)

def state0004_0527 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,11,10)],[0,1,2,5,6,7],334774272⟩

theorem verified0004_0527 : state0004_0527.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0527 (by kernel_check_true)

def state0004_0528 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,2,5)],[0,1,2,5,6,7],332070912⟩

theorem verified0004_0528 : state0004_0528.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0528 (by kernel_check_true)

def state0004_0529 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,2,6)],[0,1,2,5,6,7],332070912⟩

theorem verified0004_0529 : state0004_0529.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0529 (by kernel_check_true)

def state0004_0530 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,2,7)],[0,1,2,5,6,7],329613312⟩

theorem verified0004_0530 : state0004_0530.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0530 (by kernel_check_true)

def state0004_0531 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,2,8)],[0,1,2,5,6,7],329613312⟩

theorem verified0004_0531 : state0004_0531.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0531 (by kernel_check_true)

def state0004_0532 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,2,9)],[0,1,2,5,6,7],329613312⟩

theorem verified0004_0532 : state0004_0532.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0532 (by kernel_check_true)

def state0004_0533 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,2,10)],[0,1,2,5,6,7],329613312⟩

theorem verified0004_0533 : state0004_0533.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0533 (by kernel_check_true)

def state0004_0534 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,7,11)],[0,1,2,5,6,7],331333632⟩

theorem verified0004_0534 : state0004_0534.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0534 (by kernel_check_true)

def state0004_0535 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,8,11)],[0,1,2,5,6,7],331333632⟩

theorem verified0004_0535 : state0004_0535.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0535 (by kernel_check_true)

def state0004_0536 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,9,11)],[0,1,2,5,6,7],331333632⟩

theorem verified0004_0536 : state0004_0536.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0536 (by kernel_check_true)

def state0004_0537 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,10,11)],[0,1,2,5,6,7],331333632⟩

theorem verified0004_0537 : state0004_0537.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0537 (by kernel_check_true)

def state0004_0538 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,5,11)],[0,1,2,5,6,7],328138752⟩

theorem verified0004_0538 : state0004_0538.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0538 (by kernel_check_true)

def state0004_0539 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,6,11)],[0,1,2,5,6,7],328138752⟩

theorem verified0004_0539 : state0004_0539.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0539 (by kernel_check_true)

def state0004_0540 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,0,4)],[0,1,2,5,6,7],322732032⟩

theorem verified0004_0540 : state0004_0540.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0540 (by kernel_check_true)

def state0004_0541 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,0,5)],[0,1,2,5,6,7],312410112⟩

theorem verified0004_0541 : state0004_0541.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0541 (by kernel_check_true)

def state0004_0542 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,0,6)],[0,1,2,5,6,7],312410112⟩

theorem verified0004_0542 : state0004_0542.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0542 (by kernel_check_true)

def state0004_0543 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,4,2)],[0,1,2,5,6,7],334528512⟩

theorem verified0004_0543 : state0004_0543.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0543 (by kernel_check_true)

def state0004_0544 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,7,10)],[0,1,2,5,6,7],332070912⟩

theorem verified0004_0544 : state0004_0544.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0544 (by kernel_check_true)

def state0004_0545 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,8,9)],[0,1,2,5,6,7],332070912⟩

theorem verified0004_0545 : state0004_0545.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0545 (by kernel_check_true)

def state0004_0546 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,9,8)],[0,1,2,5,6,7],332070912⟩

theorem verified0004_0546 : state0004_0546.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0546 (by kernel_check_true)

def state0004_0547 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,7)],[0,1,2,5,6,7],332070912⟩

theorem verified0004_0547 : state0004_0547.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0547 (by kernel_check_true)

def state0004_0548 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,7,6)],[0,1,2,5,6,7],331087872⟩

theorem verified0004_0548 : state0004_0548.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0548 (by kernel_check_true)

def state0004_0549 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,8,5)],[0,1,2,5,6,7],331087872⟩

theorem verified0004_0549 : state0004_0549.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0549 (by kernel_check_true)

def state0004_0550 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,9,6)],[0,1,2,5,6,7],331087872⟩

theorem verified0004_0550 : state0004_0550.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0550 (by kernel_check_true)

def state0004_0551 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,5)],[0,1,2,5,6,7],331087872⟩

theorem verified0004_0551 : state0004_0551.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0551 (by kernel_check_true)

def state0004_0552 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,7,8)],[0,1,2,5,6,7],330596352⟩

theorem verified0004_0552 : state0004_0552.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0552 (by kernel_check_true)

def state0004_0553 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,8,7)],[0,1,2,5,6,7],330596352⟩

theorem verified0004_0553 : state0004_0553.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0553 (by kernel_check_true)

def state0004_0554 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,9,10)],[0,1,2,5,6,7],330596352⟩

theorem verified0004_0554 : state0004_0554.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0554 (by kernel_check_true)

def state0004_0555 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,9)],[0,1,2,5,6,7],330596352⟩

theorem verified0004_0555 : state0004_0555.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0555 (by kernel_check_true)

def state0004_0556 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,5,7)],[0,1,2,5,6,7],327647232⟩

theorem verified0004_0556 : state0004_0556.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0556 (by kernel_check_true)

def state0004_0557 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,5,9)],[0,1,2,5,6,7],327647232⟩

theorem verified0004_0557 : state0004_0557.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0557 (by kernel_check_true)

def state0004_0558 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,6,8)],[0,1,2,5,6,7],327647232⟩

theorem verified0004_0558 : state0004_0558.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0558 (by kernel_check_true)

def state0004_0559 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,6,10)],[0,1,2,5,6,7],327647232⟩

theorem verified0004_0559 : state0004_0559.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0559 (by kernel_check_true)

def state0004_0560 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,0,2)],[0,1,2,5,6,7],323715072⟩

theorem verified0004_0560 : state0004_0560.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0560 (by kernel_check_true)

def state0004_0561 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,5,0)],[0,1,2,5,6,7],328138752⟩

theorem verified0004_0561 : state0004_0561.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0561 (by kernel_check_true)

def state0004_0562 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,6,0)],[0,1,2,5,6,7],328138752⟩

theorem verified0004_0562 : state0004_0562.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0562 (by kernel_check_true)

def state0004_0563 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,7,9)],[0,1,2,5,6,7],333545472⟩

theorem verified0004_0563 : state0004_0563.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0563 (by kernel_check_true)

def state0004_0564 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,8,10)],[0,1,2,5,6,7],333545472⟩

theorem verified0004_0564 : state0004_0564.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0564 (by kernel_check_true)

def state0004_0565 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,9,7)],[0,1,2,5,6,7],333545472⟩

theorem verified0004_0565 : state0004_0565.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0565 (by kernel_check_true)

def state0004_0566 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,8)],[0,1,2,5,6,7],333545472⟩

theorem verified0004_0566 : state0004_0566.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0566 (by kernel_check_true)

def state0004_0567 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,7,2)],[0,1,2,5,6,7],333545472⟩

theorem verified0004_0567 : state0004_0567.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0567 (by kernel_check_true)

def state0004_0568 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,8,2)],[0,1,2,5,6,7],333545472⟩

theorem verified0004_0568 : state0004_0568.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0568 (by kernel_check_true)

def state0004_0569 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,9,2)],[0,1,2,5,6,7],333545472⟩

theorem verified0004_0569 : state0004_0569.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0569 (by kernel_check_true)

def state0004_0570 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,2)],[0,1,2,5,6,7],333545472⟩

theorem verified0004_0570 : state0004_0570.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0570 (by kernel_check_true)

def state0004_0571 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(4,4,11)],[0,1,2,5,6,7],328876032⟩

theorem verified0004_0571 : state0004_0571.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0571 (by kernel_check_true)

def state0004_0572 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,5,4)],[0,1,2,5,6,7],327647232⟩

theorem verified0004_0572 : state0004_0572.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0572 (by kernel_check_true)

def state0004_0573 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,6,4)],[0,1,2,5,6,7],327647232⟩

theorem verified0004_0573 : state0004_0573.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0573 (by kernel_check_true)

def state0004_0574 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,5,8)],[0,1,2,5,6,7],324698112⟩

theorem verified0004_0574 : state0004_0574.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0574 (by kernel_check_true)

def state0004_0575 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,5,10)],[0,1,2,5,6,7],324698112⟩

theorem verified0004_0575 : state0004_0575.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0575 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0004_0576 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,6,7)],[0,1,2,5,6,7],324698112⟩

theorem verified0004_0576 : state0004_0576.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0576 (by kernel_check_true)

def state0004_0577 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,6,9)],[0,1,2,5,6,7],324698112⟩

theorem verified0004_0577 : state0004_0577.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0577 (by kernel_check_true)

def state0004_0578 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,3),(1,0,2),(4,1,3)],[0,2,5,6,7],598474752⟩

theorem verified0004_0578 : state0004_0578.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0578 (by kernel_check_true)

def state0004_0579 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,0,2)],[0,2,4,5,6,7],418578432⟩

private def saved0004_0579 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0578 verified0004_0578 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0579 : state0004_0579.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0579 state0004_0579 (by kernel_check_true)

def state0004_0580 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,0,4)],[0,2,4,5,6,7],420544512⟩

theorem verified0004_0580 : state0004_0580.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0580 (by kernel_check_true)

def state0004_0581 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,0,3)],[0,2,4,5,6,7],387121152⟩

theorem verified0004_0581 : state0004_0581.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0581 (by kernel_check_true)

def state0004_0582 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,0,11)],[0,2,4,5,6,7],394002432⟩

theorem verified0004_0582 : state0004_0582.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0582 (by kernel_check_true)

def state0004_0583 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,0,1)],[0,2,4,5,6,7],387612672⟩

theorem verified0004_0583 : state0004_0583.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0583 (by kernel_check_true)

def state0004_0584 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,0,7)],[0,2,4,5,6,7],390070272⟩

theorem verified0004_0584 : state0004_0584.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0584 (by kernel_check_true)

def state0004_0585 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,0,8)],[0,2,4,5,6,7],390070272⟩

theorem verified0004_0585 : state0004_0585.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0585 (by kernel_check_true)

def state0004_0586 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,0,9)],[0,2,4,5,6,7],390070272⟩

theorem verified0004_0586 : state0004_0586.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0586 (by kernel_check_true)

def state0004_0587 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,0,10)],[0,2,4,5,6,7],390070272⟩

theorem verified0004_0587 : state0004_0587.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0587 (by kernel_check_true)

def state0004_0588 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,0,5)],[0,2,4,5,6,7],388595712⟩

theorem verified0004_0588 : state0004_0588.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0588 (by kernel_check_true)

def state0004_0589 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,0,6)],[0,2,4,5,6,7],388595712⟩

theorem verified0004_0589 : state0004_0589.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0589 (by kernel_check_true)

def state0004_0590 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,11,2)],[0,2,4,5,6,7],307986432⟩

theorem verified0004_0590 : state0004_0590.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0590 (by kernel_check_true)

def state0004_0591 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,11,4)],[0,2,4,5,6,7],306020352⟩

theorem verified0004_0591 : state0004_0591.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0591 (by kernel_check_true)

def state0004_0592 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,3,2)],[0,2,4,5,6,7],300122112⟩

theorem verified0004_0592 : state0004_0592.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0592 (by kernel_check_true)

def state0004_0593 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,7,2)],[0,2,4,5,6,7],303071232⟩

theorem verified0004_0593 : state0004_0593.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0593 (by kernel_check_true)

def state0004_0594 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,8,2)],[0,2,4,5,6,7],303071232⟩

theorem verified0004_0594 : state0004_0594.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0594 (by kernel_check_true)

def state0004_0595 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,9,2)],[0,2,4,5,6,7],303071232⟩

theorem verified0004_0595 : state0004_0595.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0595 (by kernel_check_true)

def state0004_0596 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,2),(4,1,3)],[0,2,5,6,7],619610112⟩

theorem verified0004_0596 : state0004_0596.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0596 (by kernel_check_true)

def state0004_0597 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,2),(4,1,2)],[0,2,5,6,7],606830592⟩

theorem verified0004_0597 : state0004_0597.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0597 (by kernel_check_true)

def state0004_0598 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,2),(4,1,4)],[0,2,5,6,7],594051072⟩

theorem verified0004_0598 : state0004_0598.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0598 (by kernel_check_true)

def state0004_0599 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,4),(1,0,2),(4,1,11)],[0,2,5,6,7],594051072⟩

theorem verified0004_0599 : state0004_0599.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0599 (by kernel_check_true)

def state0004_0600 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,2),(4,1,0)],[0,2,5,6,7],599457792⟩

theorem verified0004_0600 : state0004_0600.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0600 (by kernel_check_true)

def state0004_0601 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,2),(4,1,7)],[0,2,5,6,7],591593472⟩

theorem verified0004_0601 : state0004_0601.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0601 (by kernel_check_true)

def state0004_0602 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,3),(4,1,3)],[0,2,5,6,7],609779712⟩

theorem verified0004_0602 : state0004_0602.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0602 (by kernel_check_true)

def state0004_0603 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,4),(1,0,3),(4,1,11)],[0,2,5,6,7],594542592⟩

theorem verified0004_0603 : state0004_0603.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0603 (by kernel_check_true)

def state0004_0604 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,3),(4,1,2)],[0,2,5,6,7],608600064⟩

theorem verified0004_0604 : state0004_0604.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0604 (by kernel_check_true)

def state0004_0605 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,3),(4,1,4)],[0,2,5,6,7],598769664⟩

theorem verified0004_0605 : state0004_0605.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0605 (by kernel_check_true)

def state0004_0606 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,3),(4,1,0)],[0,2,5,6,7],598278144⟩

theorem verified0004_0606 : state0004_0606.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0606 (by kernel_check_true)

def state0004_0607 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,0,2)],[0,2,4,5,6,7],418578432⟩

private def saved0004_0607 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0596 verified0004_0596 (
    PriceSearch.Saved.insert state0004_0597 verified0004_0597 (
    PriceSearch.Saved.insert state0004_0598 verified0004_0598 (
    PriceSearch.Saved.insert state0004_0599 verified0004_0599 (
    PriceSearch.Saved.insert state0004_0600 verified0004_0600 (
    PriceSearch.Saved.insert state0004_0601 verified0004_0601 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))

theorem verified0004_0607 : state0004_0607.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0607 state0004_0607 (by kernel_check_true)

def state0004_0608 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,0,3)],[0,2,4,5,6,7],420544512⟩

private def saved0004_0608 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0602 verified0004_0602 (
    PriceSearch.Saved.insert state0004_0603 verified0004_0603 (
    PriceSearch.Saved.insert state0004_0604 verified0004_0604 (
    PriceSearch.Saved.insert state0004_0605 verified0004_0605 (
    PriceSearch.Saved.insert state0004_0606 verified0004_0606 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))

theorem verified0004_0608 : state0004_0608.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0608 state0004_0608 (by kernel_check_true)

def state0004_0609 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,0,1)],[0,2,4,5,6,7],387612672⟩

theorem verified0004_0609 : state0004_0609.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0609 (by kernel_check_true)

def state0004_0610 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,4),(1,0,11)],[0,2,4,5,6,7],394002432⟩

theorem verified0004_0610 : state0004_0610.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0610 (by kernel_check_true)

def state0004_0611 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,0,7)],[0,2,4,5,6,7],390070272⟩

theorem verified0004_0611 : state0004_0611.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0611 (by kernel_check_true)

def state0004_0612 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,0,8)],[0,2,4,5,6,7],390070272⟩

theorem verified0004_0612 : state0004_0612.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0612 (by kernel_check_true)

def state0004_0613 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,0,9)],[0,2,4,5,6,7],390070272⟩

theorem verified0004_0613 : state0004_0613.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0613 (by kernel_check_true)

def state0004_0614 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,0,10)],[0,2,4,5,6,7],390070272⟩

theorem verified0004_0614 : state0004_0614.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0614 (by kernel_check_true)

def state0004_0615 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,0,5)],[0,2,4,5,6,7],388595712⟩

theorem verified0004_0615 : state0004_0615.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0615 (by kernel_check_true)

def state0004_0616 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,0,6)],[0,2,4,5,6,7],388595712⟩

theorem verified0004_0616 : state0004_0616.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0616 (by kernel_check_true)

def state0004_0617 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,0,4)],[0,2,4,5,6,7],387121152⟩

theorem verified0004_0617 : state0004_0617.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0617 (by kernel_check_true)

def state0004_0618 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,4),(1,11,2)],[0,2,4,5,6,7],307986432⟩

theorem verified0004_0618 : state0004_0618.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0618 (by kernel_check_true)

def state0004_0619 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,4,2)],[0,2,4,5,6,7],300122112⟩

theorem verified0004_0619 : state0004_0619.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0619 (by kernel_check_true)

def state0004_0620 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,4,3)],[0,2,4,5,6,7],302088192⟩

theorem verified0004_0620 : state0004_0620.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0620 (by kernel_check_true)

def state0004_0621 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,7,2)],[0,2,4,5,6,7],303071232⟩

theorem verified0004_0621 : state0004_0621.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0621 (by kernel_check_true)

def state0004_0622 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,8,2)],[0,2,4,5,6,7],303071232⟩

theorem verified0004_0622 : state0004_0622.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0622 (by kernel_check_true)

def state0004_0623 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,9,2)],[0,2,4,5,6,7],303071232⟩

theorem verified0004_0623 : state0004_0623.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0623 (by kernel_check_true)

def state0004_0624 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,2),(1,0,2),(4,1,3)],[0,2,5,6,7],602406912⟩

theorem verified0004_0624 : state0004_0624.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0624 (by kernel_check_true)

def state0004_0625 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,0,2)],[0,2,4,5,6,7],386629632⟩

private def saved0004_0625 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0624 verified0004_0624 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0625 : state0004_0625.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0625 state0004_0625 (by kernel_check_true)

def state0004_0626 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,0,3)],[0,2,4,5,6,7],389087232⟩

theorem verified0004_0626 : state0004_0626.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0626 (by kernel_check_true)

def state0004_0627 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,2),(1,0,11)],[0,2,4,5,6,7],379011072⟩

theorem verified0004_0627 : state0004_0627.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0627 (by kernel_check_true)

def state0004_0628 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,0,7)],[0,2,4,5,6,7],375324672⟩

theorem verified0004_0628 : state0004_0628.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0628 (by kernel_check_true)

def state0004_0629 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,0,8)],[0,2,4,5,6,7],375324672⟩

theorem verified0004_0629 : state0004_0629.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0629 (by kernel_check_true)

def state0004_0630 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,0,9)],[0,2,4,5,6,7],375324672⟩

theorem verified0004_0630 : state0004_0630.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0630 (by kernel_check_true)

def state0004_0631 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,0,10)],[0,2,4,5,6,7],375324672⟩

theorem verified0004_0631 : state0004_0631.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0631 (by kernel_check_true)

def state0004_0632 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,0,5)],[0,2,4,5,6,7],374341632⟩

theorem verified0004_0632 : state0004_0632.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0632 (by kernel_check_true)

def state0004_0633 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,0,6)],[0,2,4,5,6,7],374341632⟩

theorem verified0004_0633 : state0004_0633.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0633 (by kernel_check_true)

def state0004_0634 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,0,1)],[0,2,4,5,6,7],403341312⟩

theorem verified0004_0634 : state0004_0634.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0634 (by kernel_check_true)

def state0004_0635 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,0,4)],[0,2,4,5,6,7],389087232⟩

theorem verified0004_0635 : state0004_0635.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0635 (by kernel_check_true)

def state0004_0636 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,2),(1,11,2)],[0,2,4,5,6,7],302579712⟩

theorem verified0004_0636 : state0004_0636.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0636 (by kernel_check_true)

def state0004_0637 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,2),(1,11,1)],[0,2,4,5,6,7],311918592⟩

theorem verified0004_0637 : state0004_0637.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0637 (by kernel_check_true)

def state0004_0638 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,4,1)],[0,2,4,5,6,7],305037312⟩

theorem verified0004_0638 : state0004_0638.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0638 (by kernel_check_true)

def state0004_0639 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,11),(1,0,2),(4,1,3)],[0,2,5,6,7],609288192⟩

theorem verified0004_0639 : state0004_0639.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0639 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0004_0640 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,11),(1,0,2),(4,1,2)],[0,2,5,6,7],580534272⟩

theorem verified0004_0640 : state0004_0640.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0640 (by kernel_check_true)

def state0004_0641 : PriceSearch.SearchPosition := ⟨5,13,[(3,0,11),(1,0,2),(4,1,12)],[0,2,5,6,7],575004672⟩

theorem verified0004_0641 : state0004_0641.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0641 (by kernel_check_true)

def state0004_0642 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,11),(1,0,2)],[0,2,4,5,6,7],404078592⟩

private def saved0004_0642 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0639 verified0004_0639 (
    PriceSearch.Saved.insert state0004_0640 verified0004_0640 (
    PriceSearch.Saved.insert state0004_0641 verified0004_0641 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))

theorem verified0004_0642 : state0004_0642.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0642 state0004_0642 (by kernel_check_true)

def state0004_0643 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,11),(1,0,1)],[0,2,4,5,6,7],379256832⟩

theorem verified0004_0643 : state0004_0643.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0643 (by kernel_check_true)

def state0004_0644 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,11),(1,0,3)],[0,2,4,5,6,7],389578752⟩

theorem verified0004_0644 : state0004_0644.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0644 (by kernel_check_true)

def state0004_0645 : PriceSearch.SearchPosition := ⟨6,13,[(3,0,11),(1,0,12)],[0,2,4,5,6,7],381100032⟩

theorem verified0004_0645 : state0004_0645.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0645 (by kernel_check_true)

def state0004_0646 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,11),(1,0,7)],[0,2,4,5,6,7],377782272⟩

theorem verified0004_0646 : state0004_0646.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0646 (by kernel_check_true)

def state0004_0647 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,11),(1,0,8)],[0,2,4,5,6,7],377782272⟩

theorem verified0004_0647 : state0004_0647.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0647 (by kernel_check_true)

def state0004_0648 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,11),(1,0,9)],[0,2,4,5,6,7],377782272⟩

theorem verified0004_0648 : state0004_0648.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0648 (by kernel_check_true)

def state0004_0649 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,11),(1,0,10)],[0,2,4,5,6,7],377782272⟩

theorem verified0004_0649 : state0004_0649.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0649 (by kernel_check_true)

def state0004_0650 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,11),(1,0,5)],[0,2,4,5,6,7],376061952⟩

theorem verified0004_0650 : state0004_0650.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0650 (by kernel_check_true)

def state0004_0651 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,11),(1,0,6)],[0,2,4,5,6,7],376061952⟩

theorem verified0004_0651 : state0004_0651.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0651 (by kernel_check_true)

def state0004_0652 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,11),(1,0,11)],[0,2,4,5,6,7],365740032⟩

theorem verified0004_0652 : state0004_0652.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0652 (by kernel_check_true)

def state0004_0653 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,11),(1,0,4)],[0,2,4,5,6,7],389578752⟩

theorem verified0004_0653 : state0004_0653.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0653 (by kernel_check_true)

def state0004_0654 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,7),(4,1,3),(1,0,2)],[0,2,5,6,7],607813632⟩

theorem verified0004_0654 : state0004_0654.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0654 (by kernel_check_true)

def state0004_0655 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(4,1,3)],[0,1,2,5,6,7],409239552⟩

private def saved0004_0655 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0654 verified0004_0654 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0655 : state0004_0655.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0655 state0004_0655 (by kernel_check_true)

def state0004_0656 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(4,1,4)],[0,1,2,5,6,7],392036352⟩

theorem verified0004_0656 : state0004_0656.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0656 (by kernel_check_true)

def state0004_0657 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(4,1,0)],[0,1,2,5,6,7],384172032⟩

theorem verified0004_0657 : state0004_0657.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0657 (by kernel_check_true)

def state0004_0658 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,7),(4,1,11)],[0,1,2,5,6,7],385646592⟩

theorem verified0004_0658 : state0004_0658.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0658 (by kernel_check_true)

def state0004_0659 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(4,1,2)],[0,1,2,5,6,7],394493952⟩

theorem verified0004_0659 : state0004_0659.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0659 (by kernel_check_true)

def state0004_0660 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(4,1,10)],[0,1,2,5,6,7],383680512⟩

theorem verified0004_0660 : state0004_0660.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0660 (by kernel_check_true)

def state0004_0661 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(4,1,9)],[0,1,2,5,6,7],383188992⟩

theorem verified0004_0661 : state0004_0661.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0661 (by kernel_check_true)

def state0004_0662 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(4,1,7)],[0,1,2,5,6,7],385646592⟩

theorem verified0004_0662 : state0004_0662.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0662 (by kernel_check_true)

def state0004_0663 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(4,1,8)],[0,1,2,5,6,7],382205952⟩

theorem verified0004_0663 : state0004_0663.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0663 (by kernel_check_true)

def state0004_0664 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(4,1,5)],[0,1,2,5,6,7],379256832⟩

theorem verified0004_0664 : state0004_0664.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0664 (by kernel_check_true)

def state0004_0665 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,8),(4,1,3),(1,0,2)],[0,2,5,6,7],607813632⟩

theorem verified0004_0665 : state0004_0665.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0665 (by kernel_check_true)

def state0004_0666 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(4,1,3)],[0,1,2,5,6,7],409239552⟩

private def saved0004_0666 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0665 verified0004_0665 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0666 : state0004_0666.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0666 state0004_0666 (by kernel_check_true)

def state0004_0667 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(4,1,4)],[0,1,2,5,6,7],392036352⟩

theorem verified0004_0667 : state0004_0667.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0667 (by kernel_check_true)

def state0004_0668 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(4,1,0)],[0,1,2,5,6,7],384172032⟩

theorem verified0004_0668 : state0004_0668.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0668 (by kernel_check_true)

def state0004_0669 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,8),(4,1,11)],[0,1,2,5,6,7],385646592⟩

theorem verified0004_0669 : state0004_0669.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0669 (by kernel_check_true)

def state0004_0670 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(4,1,2)],[0,1,2,5,6,7],394493952⟩

theorem verified0004_0670 : state0004_0670.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0670 (by kernel_check_true)

def state0004_0671 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(4,1,9)],[0,1,2,5,6,7],383680512⟩

theorem verified0004_0671 : state0004_0671.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0671 (by kernel_check_true)

def state0004_0672 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(4,1,10)],[0,1,2,5,6,7],383188992⟩

theorem verified0004_0672 : state0004_0672.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0672 (by kernel_check_true)

def state0004_0673 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(4,1,8)],[0,1,2,5,6,7],385646592⟩

theorem verified0004_0673 : state0004_0673.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0673 (by kernel_check_true)

def state0004_0674 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(4,1,7)],[0,1,2,5,6,7],382205952⟩

theorem verified0004_0674 : state0004_0674.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0674 (by kernel_check_true)

def state0004_0675 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(4,1,6)],[0,1,2,5,6,7],379256832⟩

theorem verified0004_0675 : state0004_0675.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0675 (by kernel_check_true)

def state0004_0676 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,9),(4,1,3),(1,0,2)],[0,2,5,6,7],607813632⟩

theorem verified0004_0676 : state0004_0676.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0676 (by kernel_check_true)

def state0004_0677 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(4,1,3)],[0,1,2,5,6,7],409239552⟩

private def saved0004_0677 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0676 verified0004_0676 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0677 : state0004_0677.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0677 state0004_0677 (by kernel_check_true)

def state0004_0678 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(4,1,4)],[0,1,2,5,6,7],392036352⟩

theorem verified0004_0678 : state0004_0678.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0678 (by kernel_check_true)

def state0004_0679 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(4,1,0)],[0,1,2,5,6,7],384172032⟩

theorem verified0004_0679 : state0004_0679.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0679 (by kernel_check_true)

def state0004_0680 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,9),(4,1,11)],[0,1,2,5,6,7],385646592⟩

theorem verified0004_0680 : state0004_0680.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0680 (by kernel_check_true)

def state0004_0681 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(4,1,2)],[0,1,2,5,6,7],394493952⟩

theorem verified0004_0681 : state0004_0681.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0681 (by kernel_check_true)

def state0004_0682 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(4,1,8)],[0,1,2,5,6,7],383680512⟩

theorem verified0004_0682 : state0004_0682.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0682 (by kernel_check_true)

def state0004_0683 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(4,1,7)],[0,1,2,5,6,7],383188992⟩

theorem verified0004_0683 : state0004_0683.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0683 (by kernel_check_true)

def state0004_0684 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(4,1,9)],[0,1,2,5,6,7],385646592⟩

theorem verified0004_0684 : state0004_0684.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0684 (by kernel_check_true)

def state0004_0685 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(4,1,10)],[0,1,2,5,6,7],382205952⟩

theorem verified0004_0685 : state0004_0685.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0685 (by kernel_check_true)

def state0004_0686 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(4,1,5)],[0,1,2,5,6,7],379256832⟩

theorem verified0004_0686 : state0004_0686.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0686 (by kernel_check_true)

def state0004_0687 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(4,1,3),(1,0,2)],[0,2,5,6,7],607813632⟩

theorem verified0004_0687 : state0004_0687.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0687 (by kernel_check_true)

def state0004_0688 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(4,1,3)],[0,1,2,5,6,7],409239552⟩

private def saved0004_0688 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0687 verified0004_0687 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0688 : state0004_0688.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0688 state0004_0688 (by kernel_check_true)

def state0004_0689 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(4,1,4)],[0,1,2,5,6,7],392036352⟩

theorem verified0004_0689 : state0004_0689.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0689 (by kernel_check_true)

def state0004_0690 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(4,1,0)],[0,1,2,5,6,7],384172032⟩

theorem verified0004_0690 : state0004_0690.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0690 (by kernel_check_true)

def state0004_0691 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(4,1,11)],[0,1,2,5,6,7],385646592⟩

theorem verified0004_0691 : state0004_0691.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0691 (by kernel_check_true)

def state0004_0692 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(4,1,2)],[0,1,2,5,6,7],394493952⟩

theorem verified0004_0692 : state0004_0692.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0692 (by kernel_check_true)

def state0004_0693 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(4,1,7)],[0,1,2,5,6,7],383680512⟩

theorem verified0004_0693 : state0004_0693.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0693 (by kernel_check_true)

def state0004_0694 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(4,1,8)],[0,1,2,5,6,7],383188992⟩

theorem verified0004_0694 : state0004_0694.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0694 (by kernel_check_true)

def state0004_0695 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(4,1,10)],[0,1,2,5,6,7],385646592⟩

theorem verified0004_0695 : state0004_0695.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0695 (by kernel_check_true)

def state0004_0696 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(4,1,9)],[0,1,2,5,6,7],382205952⟩

theorem verified0004_0696 : state0004_0696.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0696 (by kernel_check_true)

def state0004_0697 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(4,1,6)],[0,1,2,5,6,7],379256832⟩

theorem verified0004_0697 : state0004_0697.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0697 (by kernel_check_true)

def state0004_0698 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(4,1,3)],[0,1,2,5,6,7],406290432⟩

theorem verified0004_0698 : state0004_0698.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0698 (by kernel_check_true)

def state0004_0699 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(4,1,4)],[0,1,2,5,6,7],389087232⟩

theorem verified0004_0699 : state0004_0699.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0699 (by kernel_check_true)

def state0004_0700 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(4,1,0)],[0,1,2,5,6,7],380731392⟩

theorem verified0004_0700 : state0004_0700.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0700 (by kernel_check_true)

def state0004_0701 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(4,1,2)],[0,1,2,5,6,7],392036352⟩

theorem verified0004_0701 : state0004_0701.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0701 (by kernel_check_true)

def state0004_0702 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,5),(4,1,11)],[0,1,2,5,6,7],383434752⟩

theorem verified0004_0702 : state0004_0702.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0702 (by kernel_check_true)

def state0004_0703 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(4,1,7)],[0,1,2,5,6,7],380239872⟩

theorem verified0004_0703 : state0004_0703.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0703 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0004_0704 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(4,1,9)],[0,1,2,5,6,7],380239872⟩

theorem verified0004_0704 : state0004_0704.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0704 (by kernel_check_true)

def state0004_0705 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(4,1,8)],[0,1,2,5,6,7],379256832⟩

theorem verified0004_0705 : state0004_0705.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0705 (by kernel_check_true)

def state0004_0706 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(4,1,10)],[0,1,2,5,6,7],379256832⟩

theorem verified0004_0706 : state0004_0706.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0706 (by kernel_check_true)

def state0004_0707 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(4,1,5)],[0,1,2,5,6,7],380239872⟩

theorem verified0004_0707 : state0004_0707.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0707 (by kernel_check_true)

def state0004_0708 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(4,1,3)],[0,1,2,5,6,7],406290432⟩

theorem verified0004_0708 : state0004_0708.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0708 (by kernel_check_true)

def state0004_0709 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(4,1,4)],[0,1,2,5,6,7],389087232⟩

theorem verified0004_0709 : state0004_0709.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0709 (by kernel_check_true)

def state0004_0710 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(4,1,0)],[0,1,2,5,6,7],380731392⟩

theorem verified0004_0710 : state0004_0710.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0710 (by kernel_check_true)

def state0004_0711 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(4,1,2)],[0,1,2,5,6,7],392036352⟩

theorem verified0004_0711 : state0004_0711.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0711 (by kernel_check_true)

def state0004_0712 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,6),(4,1,11)],[0,1,2,5,6,7],383434752⟩

theorem verified0004_0712 : state0004_0712.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0712 (by kernel_check_true)

def state0004_0713 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(4,1,8)],[0,1,2,5,6,7],380239872⟩

theorem verified0004_0713 : state0004_0713.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0713 (by kernel_check_true)

def state0004_0714 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(4,1,10)],[0,1,2,5,6,7],380239872⟩

theorem verified0004_0714 : state0004_0714.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0714 (by kernel_check_true)

def state0004_0715 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(4,1,7)],[0,1,2,5,6,7],379256832⟩

theorem verified0004_0715 : state0004_0715.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0715 (by kernel_check_true)

def state0004_0716 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(4,1,9)],[0,1,2,5,6,7],379256832⟩

theorem verified0004_0716 : state0004_0716.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0716 (by kernel_check_true)

def state0004_0717 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(4,1,6)],[0,1,2,5,6,7],380239872⟩

theorem verified0004_0717 : state0004_0717.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0717 (by kernel_check_true)

def state0004_0718 : PriceSearch.SearchPosition := ⟨5,12,[(3,11,1),(1,0,2),(4,1,3)],[0,2,5,6,7],598966272⟩

theorem verified0004_0718 : state0004_0718.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0718 (by kernel_check_true)

def state0004_0719 : PriceSearch.SearchPosition := ⟨6,12,[(3,11,1),(1,0,2)],[0,2,4,5,6,7],372375552⟩

private def saved0004_0719 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0718 verified0004_0718 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0719 : state0004_0719.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0719 state0004_0719 (by kernel_check_true)

def state0004_0720 : PriceSearch.SearchPosition := ⟨6,11,[(3,3,1),(1,0,2)],[0,2,4,5,6,7],369917952⟩

theorem verified0004_0720 : state0004_0720.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0720 (by kernel_check_true)

def state0004_0721 : PriceSearch.SearchPosition := ⟨6,11,[(3,4,1),(1,0,2)],[0,2,4,5,6,7],369917952⟩

theorem verified0004_0721 : state0004_0721.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0721 (by kernel_check_true)

def state0004_0722 : PriceSearch.SearchPosition := ⟨6,11,[(3,7,1),(1,0,2)],[0,2,4,5,6,7],369426432⟩

theorem verified0004_0722 : state0004_0722.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0722 (by kernel_check_true)

def state0004_0723 : PriceSearch.SearchPosition := ⟨6,11,[(3,8,1),(1,0,2)],[0,2,4,5,6,7],369426432⟩

theorem verified0004_0723 : state0004_0723.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0723 (by kernel_check_true)

def state0004_0724 : PriceSearch.SearchPosition := ⟨6,11,[(3,9,1),(1,0,2)],[0,2,4,5,6,7],369426432⟩

theorem verified0004_0724 : state0004_0724.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0724 (by kernel_check_true)

def state0004_0725 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,0,2)],[0,2,4,5,6,7],369426432⟩

theorem verified0004_0725 : state0004_0725.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0725 (by kernel_check_true)

def state0004_0726 : PriceSearch.SearchPosition := ⟨6,11,[(3,5,1),(1,0,2)],[0,2,4,5,6,7],364019712⟩

theorem verified0004_0726 : state0004_0726.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0726 (by kernel_check_true)

def state0004_0727 : PriceSearch.SearchPosition := ⟨6,11,[(3,6,1),(1,0,2)],[0,2,4,5,6,7],364019712⟩

theorem verified0004_0727 : state0004_0727.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0727 (by kernel_check_true)

def state0004_0728 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,7)],[0,1,2,4,5,6,7],206241792⟩

private def saved0004_0728 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0655 verified0004_0655 (
    PriceSearch.Saved.insert state0004_0656 verified0004_0656 (
    PriceSearch.Saved.insert state0004_0657 verified0004_0657 (
    PriceSearch.Saved.insert state0004_0658 verified0004_0658 (
    PriceSearch.Saved.insert state0004_0659 verified0004_0659 (
    PriceSearch.Saved.insert state0004_0660 verified0004_0660 (
    PriceSearch.Saved.insert state0004_0661 verified0004_0661 (
    PriceSearch.Saved.insert state0004_0662 verified0004_0662 (
    PriceSearch.Saved.insert state0004_0663 verified0004_0663 (
    PriceSearch.Saved.insert state0004_0664 verified0004_0664 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))

theorem verified0004_0728 : state0004_0728.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0728 state0004_0728 (by kernel_check_true)

def state0004_0729 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,8)],[0,1,2,4,5,6,7],206241792⟩

private def saved0004_0729 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0666 verified0004_0666 (
    PriceSearch.Saved.insert state0004_0667 verified0004_0667 (
    PriceSearch.Saved.insert state0004_0668 verified0004_0668 (
    PriceSearch.Saved.insert state0004_0669 verified0004_0669 (
    PriceSearch.Saved.insert state0004_0670 verified0004_0670 (
    PriceSearch.Saved.insert state0004_0671 verified0004_0671 (
    PriceSearch.Saved.insert state0004_0672 verified0004_0672 (
    PriceSearch.Saved.insert state0004_0673 verified0004_0673 (
    PriceSearch.Saved.insert state0004_0674 verified0004_0674 (
    PriceSearch.Saved.insert state0004_0675 verified0004_0675 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))

theorem verified0004_0729 : state0004_0729.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0729 state0004_0729 (by kernel_check_true)

def state0004_0730 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,9)],[0,1,2,4,5,6,7],206241792⟩

private def saved0004_0730 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0677 verified0004_0677 (
    PriceSearch.Saved.insert state0004_0678 verified0004_0678 (
    PriceSearch.Saved.insert state0004_0679 verified0004_0679 (
    PriceSearch.Saved.insert state0004_0680 verified0004_0680 (
    PriceSearch.Saved.insert state0004_0681 verified0004_0681 (
    PriceSearch.Saved.insert state0004_0682 verified0004_0682 (
    PriceSearch.Saved.insert state0004_0683 verified0004_0683 (
    PriceSearch.Saved.insert state0004_0684 verified0004_0684 (
    PriceSearch.Saved.insert state0004_0685 verified0004_0685 (
    PriceSearch.Saved.insert state0004_0686 verified0004_0686 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))

theorem verified0004_0730 : state0004_0730.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0730 state0004_0730 (by kernel_check_true)

def state0004_0731 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],206241792⟩

private def saved0004_0731 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0688 verified0004_0688 (
    PriceSearch.Saved.insert state0004_0689 verified0004_0689 (
    PriceSearch.Saved.insert state0004_0690 verified0004_0690 (
    PriceSearch.Saved.insert state0004_0691 verified0004_0691 (
    PriceSearch.Saved.insert state0004_0692 verified0004_0692 (
    PriceSearch.Saved.insert state0004_0693 verified0004_0693 (
    PriceSearch.Saved.insert state0004_0694 verified0004_0694 (
    PriceSearch.Saved.insert state0004_0695 verified0004_0695 (
    PriceSearch.Saved.insert state0004_0696 verified0004_0696 (
    PriceSearch.Saved.insert state0004_0697 verified0004_0697 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))

theorem verified0004_0731 : state0004_0731.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0731 state0004_0731 (by kernel_check_true)

def state0004_0732 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,4)],[0,1,2,4,5,6,7],217546752⟩

private def saved0004_0732 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0607 verified0004_0607 (
    PriceSearch.Saved.insert state0004_0608 verified0004_0608 (
    PriceSearch.Saved.insert state0004_0609 verified0004_0609 (
    PriceSearch.Saved.insert state0004_0610 verified0004_0610 (
    PriceSearch.Saved.insert state0004_0611 verified0004_0611 (
    PriceSearch.Saved.insert state0004_0612 verified0004_0612 (
    PriceSearch.Saved.insert state0004_0613 verified0004_0613 (
    PriceSearch.Saved.insert state0004_0614 verified0004_0614 (
    PriceSearch.Saved.insert state0004_0615 verified0004_0615 (
    PriceSearch.Saved.insert state0004_0616 verified0004_0616 (
    PriceSearch.Saved.insert state0004_0617 verified0004_0617 (
    PriceSearch.Saved.insert state0004_0618 verified0004_0618 (
    PriceSearch.Saved.insert state0004_0619 verified0004_0619 (
    PriceSearch.Saved.insert state0004_0620 verified0004_0620 (
    PriceSearch.Saved.insert state0004_0621 verified0004_0621 (
    PriceSearch.Saved.insert state0004_0622 verified0004_0622 (
    PriceSearch.Saved.insert state0004_0623 verified0004_0623 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))))))))))))

theorem verified0004_0732 : state0004_0732.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0732 state0004_0732 (by kernel_check_true)

def state0004_0733 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,3)],[0,1,2,4,5,6,7],217546752⟩

private def saved0004_0733 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0579 verified0004_0579 (
    PriceSearch.Saved.insert state0004_0580 verified0004_0580 (
    PriceSearch.Saved.insert state0004_0581 verified0004_0581 (
    PriceSearch.Saved.insert state0004_0582 verified0004_0582 (
    PriceSearch.Saved.insert state0004_0583 verified0004_0583 (
    PriceSearch.Saved.insert state0004_0584 verified0004_0584 (
    PriceSearch.Saved.insert state0004_0585 verified0004_0585 (
    PriceSearch.Saved.insert state0004_0586 verified0004_0586 (
    PriceSearch.Saved.insert state0004_0587 verified0004_0587 (
    PriceSearch.Saved.insert state0004_0588 verified0004_0588 (
    PriceSearch.Saved.insert state0004_0589 verified0004_0589 (
    PriceSearch.Saved.insert state0004_0590 verified0004_0590 (
    PriceSearch.Saved.insert state0004_0591 verified0004_0591 (
    PriceSearch.Saved.insert state0004_0592 verified0004_0592 (
    PriceSearch.Saved.insert state0004_0593 verified0004_0593 (
    PriceSearch.Saved.insert state0004_0594 verified0004_0594 (
    PriceSearch.Saved.insert state0004_0595 verified0004_0595 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))))))))))))

theorem verified0004_0733 : state0004_0733.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0733 state0004_0733 (by kernel_check_true)

def state0004_0734 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,2)],[0,1,2,4,5,6,7],214597632⟩

private def saved0004_0734 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0625 verified0004_0625 (
    PriceSearch.Saved.insert state0004_0626 verified0004_0626 (
    PriceSearch.Saved.insert state0004_0627 verified0004_0627 (
    PriceSearch.Saved.insert state0004_0628 verified0004_0628 (
    PriceSearch.Saved.insert state0004_0629 verified0004_0629 (
    PriceSearch.Saved.insert state0004_0630 verified0004_0630 (
    PriceSearch.Saved.insert state0004_0631 verified0004_0631 (
    PriceSearch.Saved.insert state0004_0632 verified0004_0632 (
    PriceSearch.Saved.insert state0004_0633 verified0004_0633 (
    PriceSearch.Saved.insert state0004_0634 verified0004_0634 (
    PriceSearch.Saved.insert state0004_0635 verified0004_0635 (
    PriceSearch.Saved.insert state0004_0636 verified0004_0636 (
    PriceSearch.Saved.insert state0004_0637 verified0004_0637 (
    PriceSearch.Saved.insert state0004_0638 verified0004_0638 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))))))

theorem verified0004_0734 : state0004_0734.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0734 state0004_0734 (by kernel_check_true)

def state0004_0735 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,1)],[0,1,2,4,5,6,7],270139392⟩

private def saved0004_0735 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0476 verified0004_0476 (
    PriceSearch.Saved.insert state0004_0477 verified0004_0477 (
    PriceSearch.Saved.insert state0004_0478 verified0004_0478 (
    PriceSearch.Saved.insert state0004_0479 verified0004_0479 (
    PriceSearch.Saved.insert state0004_0480 verified0004_0480 (
    PriceSearch.Saved.insert state0004_0481 verified0004_0481 (
    PriceSearch.Saved.insert state0004_0482 verified0004_0482 (
    PriceSearch.Saved.insert state0004_0483 verified0004_0483 (
    PriceSearch.Saved.insert state0004_0484 verified0004_0484 (
    PriceSearch.Saved.insert state0004_0485 verified0004_0485 (
    PriceSearch.Saved.insert state0004_0486 verified0004_0486 (
    PriceSearch.Saved.insert state0004_0487 verified0004_0487 (
    PriceSearch.Saved.insert state0004_0488 verified0004_0488 (
    PriceSearch.Saved.insert state0004_0489 verified0004_0489 (
    PriceSearch.Saved.insert state0004_0490 verified0004_0490 (
    PriceSearch.Saved.insert state0004_0491 verified0004_0491 (
    PriceSearch.Saved.insert state0004_0492 verified0004_0492 (
    PriceSearch.Saved.insert state0004_0493 verified0004_0493 (
    PriceSearch.Saved.insert state0004_0494 verified0004_0494 (
    PriceSearch.Saved.insert state0004_0495 verified0004_0495 (
    PriceSearch.Saved.insert state0004_0496 verified0004_0496 (
    PriceSearch.Saved.insert state0004_0497 verified0004_0497 (
    PriceSearch.Saved.insert state0004_0498 verified0004_0498 (
    PriceSearch.Saved.insert state0004_0499 verified0004_0499 (
    PriceSearch.Saved.insert state0004_0500 verified0004_0500 (
    PriceSearch.Saved.insert state0004_0501 verified0004_0501 (
    PriceSearch.Saved.insert state0004_0502 verified0004_0502 (
    PriceSearch.Saved.insert state0004_0503 verified0004_0503 (
    PriceSearch.Saved.insert state0004_0504 verified0004_0504 (
    PriceSearch.Saved.insert state0004_0505 verified0004_0505 (
    PriceSearch.Saved.insert state0004_0506 verified0004_0506 (
    PriceSearch.Saved.insert state0004_0507 verified0004_0507 (
    PriceSearch.Saved.insert state0004_0508 verified0004_0508 (
    PriceSearch.Saved.insert state0004_0509 verified0004_0509 (
    PriceSearch.Saved.insert state0004_0510 verified0004_0510 (
    PriceSearch.Saved.insert state0004_0511 verified0004_0511 (
    PriceSearch.Saved.insert state0004_0512 verified0004_0512 (
    PriceSearch.Saved.insert state0004_0513 verified0004_0513 (
    PriceSearch.Saved.insert state0004_0514 verified0004_0514 (
    PriceSearch.Saved.insert state0004_0515 verified0004_0515 (
    PriceSearch.Saved.insert state0004_0516 verified0004_0516 (
    PriceSearch.Saved.insert state0004_0517 verified0004_0517 (
    PriceSearch.Saved.insert state0004_0518 verified0004_0518 (
    PriceSearch.Saved.insert state0004_0519 verified0004_0519 (
    PriceSearch.Saved.insert state0004_0520 verified0004_0520 (
    PriceSearch.Saved.insert state0004_0521 verified0004_0521 (
    PriceSearch.Saved.insert state0004_0522 verified0004_0522 (
    PriceSearch.Saved.insert state0004_0523 verified0004_0523 (
    PriceSearch.Saved.insert state0004_0524 verified0004_0524 (
    PriceSearch.Saved.insert state0004_0525 verified0004_0525 (
    PriceSearch.Saved.insert state0004_0526 verified0004_0526 (
    PriceSearch.Saved.insert state0004_0527 verified0004_0527 (
    PriceSearch.Saved.insert state0004_0528 verified0004_0528 (
    PriceSearch.Saved.insert state0004_0529 verified0004_0529 (
    PriceSearch.Saved.insert state0004_0530 verified0004_0530 (
    PriceSearch.Saved.insert state0004_0531 verified0004_0531 (
    PriceSearch.Saved.insert state0004_0532 verified0004_0532 (
    PriceSearch.Saved.insert state0004_0533 verified0004_0533 (
    PriceSearch.Saved.insert state0004_0534 verified0004_0534 (
    PriceSearch.Saved.insert state0004_0535 verified0004_0535 (
    PriceSearch.Saved.insert state0004_0536 verified0004_0536 (
    PriceSearch.Saved.insert state0004_0537 verified0004_0537 (
    PriceSearch.Saved.insert state0004_0538 verified0004_0538 (
    PriceSearch.Saved.insert state0004_0539 verified0004_0539 (
    PriceSearch.Saved.insert state0004_0540 verified0004_0540 (
    PriceSearch.Saved.insert state0004_0541 verified0004_0541 (
    PriceSearch.Saved.insert state0004_0542 verified0004_0542 (
    PriceSearch.Saved.insert state0004_0543 verified0004_0543 (
    PriceSearch.Saved.insert state0004_0544 verified0004_0544 (
    PriceSearch.Saved.insert state0004_0545 verified0004_0545 (
    PriceSearch.Saved.insert state0004_0546 verified0004_0546 (
    PriceSearch.Saved.insert state0004_0547 verified0004_0547 (
    PriceSearch.Saved.insert state0004_0548 verified0004_0548 (
    PriceSearch.Saved.insert state0004_0549 verified0004_0549 (
    PriceSearch.Saved.insert state0004_0550 verified0004_0550 (
    PriceSearch.Saved.insert state0004_0551 verified0004_0551 (
    PriceSearch.Saved.insert state0004_0552 verified0004_0552 (
    PriceSearch.Saved.insert state0004_0553 verified0004_0553 (
    PriceSearch.Saved.insert state0004_0554 verified0004_0554 (
    PriceSearch.Saved.insert state0004_0555 verified0004_0555 (
    PriceSearch.Saved.insert state0004_0556 verified0004_0556 (
    PriceSearch.Saved.insert state0004_0557 verified0004_0557 (
    PriceSearch.Saved.insert state0004_0558 verified0004_0558 (
    PriceSearch.Saved.insert state0004_0559 verified0004_0559 (
    PriceSearch.Saved.insert state0004_0560 verified0004_0560 (
    PriceSearch.Saved.insert state0004_0561 verified0004_0561 (
    PriceSearch.Saved.insert state0004_0562 verified0004_0562 (
    PriceSearch.Saved.insert state0004_0563 verified0004_0563 (
    PriceSearch.Saved.insert state0004_0564 verified0004_0564 (
    PriceSearch.Saved.insert state0004_0565 verified0004_0565 (
    PriceSearch.Saved.insert state0004_0566 verified0004_0566 (
    PriceSearch.Saved.insert state0004_0567 verified0004_0567 (
    PriceSearch.Saved.insert state0004_0568 verified0004_0568 (
    PriceSearch.Saved.insert state0004_0569 verified0004_0569 (
    PriceSearch.Saved.insert state0004_0570 verified0004_0570 (
    PriceSearch.Saved.insert state0004_0571 verified0004_0571 (
    PriceSearch.Saved.insert state0004_0572 verified0004_0572 (
    PriceSearch.Saved.insert state0004_0573 verified0004_0573 (
    PriceSearch.Saved.insert state0004_0574 verified0004_0574 (
    PriceSearch.Saved.insert state0004_0575 verified0004_0575 (
    PriceSearch.Saved.insert state0004_0576 verified0004_0576 (
    PriceSearch.Saved.insert state0004_0577 verified0004_0577 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0004_0735 : state0004_0735.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0735 state0004_0735 (by kernel_check_true)

def state0004_0736 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,11)],[0,1,2,4,5,6,7],209190912⟩

private def saved0004_0736 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0642 verified0004_0642 (
    PriceSearch.Saved.insert state0004_0643 verified0004_0643 (
    PriceSearch.Saved.insert state0004_0644 verified0004_0644 (
    PriceSearch.Saved.insert state0004_0645 verified0004_0645 (
    PriceSearch.Saved.insert state0004_0646 verified0004_0646 (
    PriceSearch.Saved.insert state0004_0647 verified0004_0647 (
    PriceSearch.Saved.insert state0004_0648 verified0004_0648 (
    PriceSearch.Saved.insert state0004_0649 verified0004_0649 (
    PriceSearch.Saved.insert state0004_0650 verified0004_0650 (
    PriceSearch.Saved.insert state0004_0651 verified0004_0651 (
    PriceSearch.Saved.insert state0004_0652 verified0004_0652 (
    PriceSearch.Saved.insert state0004_0653 verified0004_0653 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))))

theorem verified0004_0736 : state0004_0736.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0736 state0004_0736 (by kernel_check_true)

def state0004_0737 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,1)],[0,1,2,4,5,6,7],159055872⟩

private def saved0004_0737 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0720 verified0004_0720 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0737 : state0004_0737.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0737 state0004_0737 (by kernel_check_true)

def state0004_0738 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,1)],[0,1,2,4,5,6,7],160038912⟩

private def saved0004_0738 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0719 verified0004_0719 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0738 : state0004_0738.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0738 state0004_0738 (by kernel_check_true)

def state0004_0739 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,1)],[0,1,2,4,5,6,7],157089792⟩

theorem verified0004_0739 : state0004_0739.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0739 (by kernel_check_true)

def state0004_0740 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,5)],[0,1,2,4,5,6,7],202801152⟩

private def saved0004_0740 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0698 verified0004_0698 (
    PriceSearch.Saved.insert state0004_0699 verified0004_0699 (
    PriceSearch.Saved.insert state0004_0700 verified0004_0700 (
    PriceSearch.Saved.insert state0004_0701 verified0004_0701 (
    PriceSearch.Saved.insert state0004_0702 verified0004_0702 (
    PriceSearch.Saved.insert state0004_0703 verified0004_0703 (
    PriceSearch.Saved.insert state0004_0704 verified0004_0704 (
    PriceSearch.Saved.insert state0004_0705 verified0004_0705 (
    PriceSearch.Saved.insert state0004_0706 verified0004_0706 (
    PriceSearch.Saved.insert state0004_0707 verified0004_0707 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))

theorem verified0004_0740 : state0004_0740.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0740 state0004_0740 (by kernel_check_true)

def state0004_0741 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,6)],[0,1,2,4,5,6,7],202801152⟩

private def saved0004_0741 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0708 verified0004_0708 (
    PriceSearch.Saved.insert state0004_0709 verified0004_0709 (
    PriceSearch.Saved.insert state0004_0710 verified0004_0710 (
    PriceSearch.Saved.insert state0004_0711 verified0004_0711 (
    PriceSearch.Saved.insert state0004_0712 verified0004_0712 (
    PriceSearch.Saved.insert state0004_0713 verified0004_0713 (
    PriceSearch.Saved.insert state0004_0714 verified0004_0714 (
    PriceSearch.Saved.insert state0004_0715 verified0004_0715 (
    PriceSearch.Saved.insert state0004_0716 verified0004_0716 (
    PriceSearch.Saved.insert state0004_0717 verified0004_0717 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))

theorem verified0004_0741 : state0004_0741.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0741 state0004_0741 (by kernel_check_true)

def state0004_0742 : PriceSearch.SearchPosition := ⟨7,11,[(3,7,1)],[0,1,2,4,5,6,7],154140672⟩

private def saved0004_0742 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0722 verified0004_0722 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0742 : state0004_0742.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0742 state0004_0742 (by kernel_check_true)

def state0004_0743 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,1)],[0,1,2,4,5,6,7],154140672⟩

private def saved0004_0743 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0723 verified0004_0723 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0743 : state0004_0743.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0743 state0004_0743 (by kernel_check_true)

def state0004_0744 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,1)],[0,1,2,4,5,6,7],154140672⟩

private def saved0004_0744 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0724 verified0004_0724 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0744 : state0004_0744.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0744 state0004_0744 (by kernel_check_true)

def state0004_0745 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],154140672⟩

private def saved0004_0745 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0725 verified0004_0725 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0745 : state0004_0745.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0745 state0004_0745 (by kernel_check_true)

def state0004_0746 : PriceSearch.SearchPosition := ⟨7,11,[(3,4,1)],[0,1,2,4,5,6,7],159055872⟩

private def saved0004_0746 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0721 verified0004_0721 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0746 : state0004_0746.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0746 state0004_0746 (by kernel_check_true)

def state0004_0747 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,1)],[0,1,2,4,5,6,7],145293312⟩

private def saved0004_0747 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0726 verified0004_0726 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0747 : state0004_0747.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0747 state0004_0747 (by kernel_check_true)

def state0004_0748 : PriceSearch.SearchPosition := ⟨7,11,[(3,6,1)],[0,1,2,4,5,6,7],145293312⟩

private def saved0004_0748 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0727 verified0004_0727 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0748 : state0004_0748.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0748 state0004_0748 (by kernel_check_true)

def state0004_0749 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,4)],[0,1,2,4,5,6,7],102531072⟩

theorem verified0004_0749 : state0004_0749.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0749 (by kernel_check_true)

def state0004_0750 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,2)],[0,1,2,4,5,6,7],99581952⟩

theorem verified0004_0750 : state0004_0750.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0750 (by kernel_check_true)

def state0004_0751 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,5)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0751 : state0004_0751.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0751 (by kernel_check_true)

def state0004_0752 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,6)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0752 : state0004_0752.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0752 (by kernel_check_true)

def state0004_0753 : PriceSearch.SearchPosition := ⟨7,12,[(3,3,11)],[0,1,2,4,5,6,7],92454912⟩

theorem verified0004_0753 : state0004_0753.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0753 (by kernel_check_true)

def state0004_0754 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,7)],[0,1,2,4,5,6,7],93192192⟩

theorem verified0004_0754 : state0004_0754.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0754 (by kernel_check_true)

def state0004_0755 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,8)],[0,1,2,4,5,6,7],93192192⟩

theorem verified0004_0755 : state0004_0755.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0755 (by kernel_check_true)

def state0004_0756 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,9)],[0,1,2,4,5,6,7],93192192⟩

theorem verified0004_0756 : state0004_0756.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0756 (by kernel_check_true)

def state0004_0757 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,10)],[0,1,2,4,5,6,7],93192192⟩

theorem verified0004_0757 : state0004_0757.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0757 (by kernel_check_true)

def state0004_0758 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,4)],[0,1,2,4,5,6,7],101793792⟩

theorem verified0004_0758 : state0004_0758.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0758 (by kernel_check_true)

def state0004_0759 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,2)],[0,1,2,4,5,6,7],101302272⟩

theorem verified0004_0759 : state0004_0759.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0759 (by kernel_check_true)

def state0004_0760 : PriceSearch.SearchPosition := ⟨7,11,[(3,7,4)],[0,1,2,4,5,6,7],99581952⟩

theorem verified0004_0760 : state0004_0760.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0760 (by kernel_check_true)

def state0004_0761 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,4)],[0,1,2,4,5,6,7],99581952⟩

theorem verified0004_0761 : state0004_0761.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0761 (by kernel_check_true)

def state0004_0762 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,4)],[0,1,2,4,5,6,7],99581952⟩

theorem verified0004_0762 : state0004_0762.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0762 (by kernel_check_true)

def state0004_0763 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,4)],[0,1,2,4,5,6,7],99581952⟩

theorem verified0004_0763 : state0004_0763.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0763 (by kernel_check_true)

def state0004_0764 : PriceSearch.SearchPosition := ⟨7,11,[(3,7,2)],[0,1,2,4,5,6,7],99090432⟩

theorem verified0004_0764 : state0004_0764.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0764 (by kernel_check_true)

def state0004_0765 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,2)],[0,1,2,4,5,6,7],99090432⟩

theorem verified0004_0765 : state0004_0765.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0765 (by kernel_check_true)

def state0004_0766 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,2)],[0,1,2,4,5,6,7],99090432⟩

theorem verified0004_0766 : state0004_0766.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0766 (by kernel_check_true)

def state0004_0767 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,2)],[0,1,2,4,5,6,7],99090432⟩

theorem verified0004_0767 : state0004_0767.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0767 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0004_0768 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,4)],[0,1,2,4,5,6,7],95649792⟩

theorem verified0004_0768 : state0004_0768.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0768 (by kernel_check_true)

def state0004_0769 : PriceSearch.SearchPosition := ⟨7,11,[(3,6,4)],[0,1,2,4,5,6,7],95649792⟩

theorem verified0004_0769 : state0004_0769.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0769 (by kernel_check_true)

def state0004_0770 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,2)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0770 : state0004_0770.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0770 (by kernel_check_true)

def state0004_0771 : PriceSearch.SearchPosition := ⟨7,11,[(3,6,2)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0771 : state0004_0771.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0771 (by kernel_check_true)

def state0004_0772 : PriceSearch.SearchPosition := ⟨7,11,[(3,7,9)],[0,1,2,4,5,6,7],112361472⟩

theorem verified0004_0772 : state0004_0772.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0772 (by kernel_check_true)

def state0004_0773 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,10)],[0,1,2,4,5,6,7],112361472⟩

theorem verified0004_0773 : state0004_0773.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0773 (by kernel_check_true)

def state0004_0774 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,7)],[0,1,2,4,5,6,7],112361472⟩

theorem verified0004_0774 : state0004_0774.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0774 (by kernel_check_true)

def state0004_0775 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,8)],[0,1,2,4,5,6,7],112361472⟩

theorem verified0004_0775 : state0004_0775.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0775 (by kernel_check_true)

def state0004_0776 : PriceSearch.SearchPosition := ⟨7,13,[(3,11,12)],[0,1,2,4,5,6,7],97124352⟩

theorem verified0004_0776 : state0004_0776.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0776 (by kernel_check_true)

def state0004_0777 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,5)],[0,1,2,4,5,6,7],101302272⟩

theorem verified0004_0777 : state0004_0777.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0777 (by kernel_check_true)

def state0004_0778 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,6)],[0,1,2,4,5,6,7],101302272⟩

theorem verified0004_0778 : state0004_0778.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0778 (by kernel_check_true)

def state0004_0779 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,7)],[0,1,2,4,5,6,7],98598912⟩

theorem verified0004_0779 : state0004_0779.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0779 (by kernel_check_true)

def state0004_0780 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,8)],[0,1,2,4,5,6,7],98598912⟩

theorem verified0004_0780 : state0004_0780.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0780 (by kernel_check_true)

def state0004_0781 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,9)],[0,1,2,4,5,6,7],98598912⟩

theorem verified0004_0781 : state0004_0781.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0781 (by kernel_check_true)

def state0004_0782 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,10)],[0,1,2,4,5,6,7],98598912⟩

theorem verified0004_0782 : state0004_0782.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0782 (by kernel_check_true)

def state0004_0783 : PriceSearch.SearchPosition := ⟨7,12,[(3,7,11)],[0,1,2,4,5,6,7],95649792⟩

theorem verified0004_0783 : state0004_0783.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0783 (by kernel_check_true)

def state0004_0784 : PriceSearch.SearchPosition := ⟨7,12,[(3,8,11)],[0,1,2,4,5,6,7],95649792⟩

theorem verified0004_0784 : state0004_0784.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0784 (by kernel_check_true)

def state0004_0785 : PriceSearch.SearchPosition := ⟨7,12,[(3,9,11)],[0,1,2,4,5,6,7],95649792⟩

theorem verified0004_0785 : state0004_0785.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0785 (by kernel_check_true)

def state0004_0786 : PriceSearch.SearchPosition := ⟨7,12,[(3,10,11)],[0,1,2,4,5,6,7],95649792⟩

theorem verified0004_0786 : state0004_0786.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0786 (by kernel_check_true)

def state0004_0787 : PriceSearch.SearchPosition := ⟨7,12,[(3,5,11)],[0,1,2,4,5,6,7],92946432⟩

theorem verified0004_0787 : state0004_0787.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0787 (by kernel_check_true)

def state0004_0788 : PriceSearch.SearchPosition := ⟨7,12,[(3,6,11)],[0,1,2,4,5,6,7],92946432⟩

theorem verified0004_0788 : state0004_0788.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0788 (by kernel_check_true)

def state0004_0789 : PriceSearch.SearchPosition := ⟨7,11,[(3,7,5)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0789 : state0004_0789.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0789 (by kernel_check_true)

def state0004_0790 : PriceSearch.SearchPosition := ⟨7,11,[(3,7,8)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0790 : state0004_0790.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0790 (by kernel_check_true)

def state0004_0791 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,6)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0791 : state0004_0791.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0791 (by kernel_check_true)

def state0004_0792 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,7)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0792 : state0004_0792.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0792 (by kernel_check_true)

def state0004_0793 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,5)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0793 : state0004_0793.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0793 (by kernel_check_true)

def state0004_0794 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,10)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0794 : state0004_0794.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0794 (by kernel_check_true)

def state0004_0795 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,6)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0795 : state0004_0795.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0795 (by kernel_check_true)

def state0004_0796 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,9)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0796 : state0004_0796.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0796 (by kernel_check_true)

def state0004_0797 : PriceSearch.SearchPosition := ⟨7,11,[(3,7,10)],[0,1,2,4,5,6,7],96141312⟩

theorem verified0004_0797 : state0004_0797.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0797 (by kernel_check_true)

def state0004_0798 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,9)],[0,1,2,4,5,6,7],96141312⟩

theorem verified0004_0798 : state0004_0798.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0798 (by kernel_check_true)

def state0004_0799 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,8)],[0,1,2,4,5,6,7],96141312⟩

theorem verified0004_0799 : state0004_0799.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0799 (by kernel_check_true)

def state0004_0800 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,7)],[0,1,2,4,5,6,7],96141312⟩

theorem verified0004_0800 : state0004_0800.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0800 (by kernel_check_true)

def state0004_0801 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,7)],[0,1,2,4,5,6,7],89260032⟩

theorem verified0004_0801 : state0004_0801.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0801 (by kernel_check_true)

def state0004_0802 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,9)],[0,1,2,4,5,6,7],89260032⟩

theorem verified0004_0802 : state0004_0802.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0802 (by kernel_check_true)

def state0004_0803 : PriceSearch.SearchPosition := ⟨7,11,[(3,6,8)],[0,1,2,4,5,6,7],89260032⟩

theorem verified0004_0803 : state0004_0803.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0803 (by kernel_check_true)

def state0004_0804 : PriceSearch.SearchPosition := ⟨7,11,[(3,6,10)],[0,1,2,4,5,6,7],89260032⟩

theorem verified0004_0804 : state0004_0804.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0804 (by kernel_check_true)

def state0004_0805 : PriceSearch.SearchPosition := ⟨7,11,[(3,7,6)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0805 : state0004_0805.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0805 (by kernel_check_true)

def state0004_0806 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,5)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0806 : state0004_0806.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0806 (by kernel_check_true)

def state0004_0807 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,6)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0807 : state0004_0807.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0807 (by kernel_check_true)

def state0004_0808 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,5)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0808 : state0004_0808.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0808 (by kernel_check_true)

def state0004_0809 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,8)],[0,1,2,4,5,6,7],89260032⟩

theorem verified0004_0809 : state0004_0809.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0809 (by kernel_check_true)

def state0004_0810 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,10)],[0,1,2,4,5,6,7],89260032⟩

theorem verified0004_0810 : state0004_0810.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0810 (by kernel_check_true)

def state0004_0811 : PriceSearch.SearchPosition := ⟨7,11,[(3,6,7)],[0,1,2,4,5,6,7],89260032⟩

theorem verified0004_0811 : state0004_0811.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0811 (by kernel_check_true)

def state0004_0812 : PriceSearch.SearchPosition := ⟨7,11,[(3,6,9)],[0,1,2,4,5,6,7],89260032⟩

theorem verified0004_0812 : state0004_0812.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0812 (by kernel_check_true)

def state0004_0813 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,4)],[0,1,2,4,5,6,7],100564992⟩

theorem verified0004_0813 : state0004_0813.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0813 (by kernel_check_true)

def state0004_0814 : PriceSearch.SearchPosition := ⟨7,12,[(3,2,11)],[0,1,2,4,5,6,7],92946432⟩

theorem verified0004_0814 : state0004_0814.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0814 (by kernel_check_true)

def state0004_0815 : PriceSearch.SearchPosition := ⟨7,12,[(3,4,11)],[0,1,2,4,5,6,7],92454912⟩

theorem verified0004_0815 : state0004_0815.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0815 (by kernel_check_true)

def state0004_0816 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,3)],[0,1,2,4,5,6,7],101793792⟩

theorem verified0004_0816 : state0004_0816.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0816 (by kernel_check_true)

def state0004_0817 : PriceSearch.SearchPosition := ⟨7,11,[(3,4,2)],[0,1,2,4,5,6,7],99581952⟩

theorem verified0004_0817 : state0004_0817.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0817 (by kernel_check_true)

def state0004_0818 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,5)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0818 : state0004_0818.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0818 (by kernel_check_true)

def state0004_0819 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,6)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0819 : state0004_0819.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0819 (by kernel_check_true)

def state0004_0820 : PriceSearch.SearchPosition := ⟨7,11,[(3,4,5)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0820 : state0004_0820.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0820 (by kernel_check_true)

def state0004_0821 : PriceSearch.SearchPosition := ⟨7,11,[(3,4,6)],[0,1,2,4,5,6,7],94666752⟩

theorem verified0004_0821 : state0004_0821.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0821 (by kernel_check_true)

def state0004_0822 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,7)],[0,1,2,4,5,6,7],93683712⟩

theorem verified0004_0822 : state0004_0822.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0822 (by kernel_check_true)

def state0004_0823 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,8)],[0,1,2,4,5,6,7],93683712⟩

theorem verified0004_0823 : state0004_0823.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0823 (by kernel_check_true)

def state0004_0824 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,9)],[0,1,2,4,5,6,7],93683712⟩

theorem verified0004_0824 : state0004_0824.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0824 (by kernel_check_true)

def state0004_0825 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,10)],[0,1,2,4,5,6,7],93683712⟩

theorem verified0004_0825 : state0004_0825.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0825 (by kernel_check_true)

def state0004_0826 : PriceSearch.SearchPosition := ⟨7,11,[(3,4,7)],[0,1,2,4,5,6,7],93192192⟩

theorem verified0004_0826 : state0004_0826.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0826 (by kernel_check_true)

def state0004_0827 : PriceSearch.SearchPosition := ⟨7,11,[(3,4,8)],[0,1,2,4,5,6,7],93192192⟩

theorem verified0004_0827 : state0004_0827.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0827 (by kernel_check_true)

def state0004_0828 : PriceSearch.SearchPosition := ledger0004.rootPosition

private def saved0004_0828 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0728 verified0004_0728 (
    PriceSearch.Saved.insert state0004_0729 verified0004_0729 (
    PriceSearch.Saved.insert state0004_0730 verified0004_0730 (
    PriceSearch.Saved.insert state0004_0731 verified0004_0731 (
    PriceSearch.Saved.insert state0004_0732 verified0004_0732 (
    PriceSearch.Saved.insert state0004_0733 verified0004_0733 (
    PriceSearch.Saved.insert state0004_0734 verified0004_0734 (
    PriceSearch.Saved.insert state0004_0735 verified0004_0735 (
    PriceSearch.Saved.insert state0004_0736 verified0004_0736 (
    PriceSearch.Saved.insert state0004_0737 verified0004_0737 (
    PriceSearch.Saved.insert state0004_0738 verified0004_0738 (
    PriceSearch.Saved.insert state0004_0739 verified0004_0739 (
    PriceSearch.Saved.insert state0004_0740 verified0004_0740 (
    PriceSearch.Saved.insert state0004_0741 verified0004_0741 (
    PriceSearch.Saved.insert state0004_0742 verified0004_0742 (
    PriceSearch.Saved.insert state0004_0743 verified0004_0743 (
    PriceSearch.Saved.insert state0004_0744 verified0004_0744 (
    PriceSearch.Saved.insert state0004_0745 verified0004_0745 (
    PriceSearch.Saved.insert state0004_0746 verified0004_0746 (
    PriceSearch.Saved.insert state0004_0747 verified0004_0747 (
    PriceSearch.Saved.insert state0004_0748 verified0004_0748 (
    PriceSearch.Saved.insert state0004_0749 verified0004_0749 (
    PriceSearch.Saved.insert state0004_0750 verified0004_0750 (
    PriceSearch.Saved.insert state0004_0751 verified0004_0751 (
    PriceSearch.Saved.insert state0004_0752 verified0004_0752 (
    PriceSearch.Saved.insert state0004_0753 verified0004_0753 (
    PriceSearch.Saved.insert state0004_0754 verified0004_0754 (
    PriceSearch.Saved.insert state0004_0755 verified0004_0755 (
    PriceSearch.Saved.insert state0004_0756 verified0004_0756 (
    PriceSearch.Saved.insert state0004_0757 verified0004_0757 (
    PriceSearch.Saved.insert state0004_0758 verified0004_0758 (
    PriceSearch.Saved.insert state0004_0759 verified0004_0759 (
    PriceSearch.Saved.insert state0004_0760 verified0004_0760 (
    PriceSearch.Saved.insert state0004_0761 verified0004_0761 (
    PriceSearch.Saved.insert state0004_0762 verified0004_0762 (
    PriceSearch.Saved.insert state0004_0763 verified0004_0763 (
    PriceSearch.Saved.insert state0004_0764 verified0004_0764 (
    PriceSearch.Saved.insert state0004_0765 verified0004_0765 (
    PriceSearch.Saved.insert state0004_0766 verified0004_0766 (
    PriceSearch.Saved.insert state0004_0767 verified0004_0767 (
    PriceSearch.Saved.insert state0004_0768 verified0004_0768 (
    PriceSearch.Saved.insert state0004_0769 verified0004_0769 (
    PriceSearch.Saved.insert state0004_0770 verified0004_0770 (
    PriceSearch.Saved.insert state0004_0771 verified0004_0771 (
    PriceSearch.Saved.insert state0004_0772 verified0004_0772 (
    PriceSearch.Saved.insert state0004_0773 verified0004_0773 (
    PriceSearch.Saved.insert state0004_0774 verified0004_0774 (
    PriceSearch.Saved.insert state0004_0775 verified0004_0775 (
    PriceSearch.Saved.insert state0004_0776 verified0004_0776 (
    PriceSearch.Saved.insert state0004_0777 verified0004_0777 (
    PriceSearch.Saved.insert state0004_0778 verified0004_0778 (
    PriceSearch.Saved.insert state0004_0779 verified0004_0779 (
    PriceSearch.Saved.insert state0004_0780 verified0004_0780 (
    PriceSearch.Saved.insert state0004_0781 verified0004_0781 (
    PriceSearch.Saved.insert state0004_0782 verified0004_0782 (
    PriceSearch.Saved.insert state0004_0783 verified0004_0783 (
    PriceSearch.Saved.insert state0004_0784 verified0004_0784 (
    PriceSearch.Saved.insert state0004_0785 verified0004_0785 (
    PriceSearch.Saved.insert state0004_0786 verified0004_0786 (
    PriceSearch.Saved.insert state0004_0787 verified0004_0787 (
    PriceSearch.Saved.insert state0004_0788 verified0004_0788 (
    PriceSearch.Saved.insert state0004_0789 verified0004_0789 (
    PriceSearch.Saved.insert state0004_0790 verified0004_0790 (
    PriceSearch.Saved.insert state0004_0791 verified0004_0791 (
    PriceSearch.Saved.insert state0004_0792 verified0004_0792 (
    PriceSearch.Saved.insert state0004_0793 verified0004_0793 (
    PriceSearch.Saved.insert state0004_0794 verified0004_0794 (
    PriceSearch.Saved.insert state0004_0795 verified0004_0795 (
    PriceSearch.Saved.insert state0004_0796 verified0004_0796 (
    PriceSearch.Saved.insert state0004_0797 verified0004_0797 (
    PriceSearch.Saved.insert state0004_0798 verified0004_0798 (
    PriceSearch.Saved.insert state0004_0799 verified0004_0799 (
    PriceSearch.Saved.insert state0004_0800 verified0004_0800 (
    PriceSearch.Saved.insert state0004_0801 verified0004_0801 (
    PriceSearch.Saved.insert state0004_0802 verified0004_0802 (
    PriceSearch.Saved.insert state0004_0803 verified0004_0803 (
    PriceSearch.Saved.insert state0004_0804 verified0004_0804 (
    PriceSearch.Saved.insert state0004_0805 verified0004_0805 (
    PriceSearch.Saved.insert state0004_0806 verified0004_0806 (
    PriceSearch.Saved.insert state0004_0807 verified0004_0807 (
    PriceSearch.Saved.insert state0004_0808 verified0004_0808 (
    PriceSearch.Saved.insert state0004_0809 verified0004_0809 (
    PriceSearch.Saved.insert state0004_0810 verified0004_0810 (
    PriceSearch.Saved.insert state0004_0811 verified0004_0811 (
    PriceSearch.Saved.insert state0004_0812 verified0004_0812 (
    PriceSearch.Saved.insert state0004_0813 verified0004_0813 (
    PriceSearch.Saved.insert state0004_0814 verified0004_0814 (
    PriceSearch.Saved.insert state0004_0815 verified0004_0815 (
    PriceSearch.Saved.insert state0004_0816 verified0004_0816 (
    PriceSearch.Saved.insert state0004_0817 verified0004_0817 (
    PriceSearch.Saved.insert state0004_0818 verified0004_0818 (
    PriceSearch.Saved.insert state0004_0819 verified0004_0819 (
    PriceSearch.Saved.insert state0004_0820 verified0004_0820 (
    PriceSearch.Saved.insert state0004_0821 verified0004_0821 (
    PriceSearch.Saved.insert state0004_0822 verified0004_0822 (
    PriceSearch.Saved.insert state0004_0823 verified0004_0823 (
    PriceSearch.Saved.insert state0004_0824 verified0004_0824 (
    PriceSearch.Saved.insert state0004_0825 verified0004_0825 (
    PriceSearch.Saved.insert state0004_0826 verified0004_0826 (
    PriceSearch.Saved.insert state0004_0827 verified0004_0827 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0004_0828 : state0004_0828.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0828 state0004_0828 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
