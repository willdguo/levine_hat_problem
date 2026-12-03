import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow0000_01

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0896 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,6)],[0,2,4,5,6,7],267190272⟩

theorem verified0000_0896 : state0000_0896.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0896 (by kernel_check_true)

def state0000_0897 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,7)],[0,2,4,5,6,7],267190272⟩

theorem verified0000_0897 : state0000_0897.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0897 (by kernel_check_true)

def state0000_0898 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,8)],[0,2,4,5,6,7],267190272⟩

theorem verified0000_0898 : state0000_0898.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0898 (by kernel_check_true)

def state0000_0899 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,3)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0899 : state0000_0899.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0899 (by kernel_check_true)

def state0000_0900 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,5)],[0,2,4,5,6,7],267190272⟩

theorem verified0000_0900 : state0000_0900.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0900 (by kernel_check_true)

def state0000_0901 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,6)],[0,2,4,5,6,7],267190272⟩

theorem verified0000_0901 : state0000_0901.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0901 (by kernel_check_true)

def state0000_0902 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,7)],[0,2,4,5,6,7],267190272⟩

theorem verified0000_0902 : state0000_0902.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0902 (by kernel_check_true)

def state0000_0903 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,8)],[0,2,4,5,6,7],267190272⟩

theorem verified0000_0903 : state0000_0903.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0903 (by kernel_check_true)

def state0000_0904 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,9)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_0904 : state0000_0904.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0904 (by kernel_check_true)

def state0000_0905 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,9)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_0905 : state0000_0905.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0905 (by kernel_check_true)

def state0000_0906 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,3)],[0,2,4,5,6,7],280952832⟩

theorem verified0000_0906 : state0000_0906.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0906 (by kernel_check_true)

def state0000_0907 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,4)],[0,2,4,5,6,7],280952832⟩

theorem verified0000_0907 : state0000_0907.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0907 (by kernel_check_true)

def state0000_0908 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,5,6)],[0,2,4,5,6,7],273088512⟩

theorem verified0000_0908 : state0000_0908.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0908 (by kernel_check_true)

def state0000_0909 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,5,9)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_0909 : state0000_0909.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0909 (by kernel_check_true)

def state0000_0910 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,6,5)],[0,2,4,5,6,7],273088512⟩

theorem verified0000_0910 : state0000_0910.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0910 (by kernel_check_true)

def state0000_0911 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,6,9)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_0911 : state0000_0911.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0911 (by kernel_check_true)

def state0000_0912 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,7,8)],[0,2,4,5,6,7],273088512⟩

theorem verified0000_0912 : state0000_0912.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0912 (by kernel_check_true)

def state0000_0913 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,7,9)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_0913 : state0000_0913.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0913 (by kernel_check_true)

def state0000_0914 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,8,7)],[0,2,4,5,6,7],273088512⟩

theorem verified0000_0914 : state0000_0914.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0914 (by kernel_check_true)

def state0000_0915 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,8,9)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_0915 : state0000_0915.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0915 (by kernel_check_true)

def state0000_0916 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,5,1)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0916 : state0000_0916.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0916 (by kernel_check_true)

def state0000_0917 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,5,3)],[0,2,4,5,6,7],273088512⟩

theorem verified0000_0917 : state0000_0917.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0917 (by kernel_check_true)

def state0000_0918 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,5,4)],[0,2,4,5,6,7],273088512⟩

theorem verified0000_0918 : state0000_0918.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0918 (by kernel_check_true)

def state0000_0919 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,6,1)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0919 : state0000_0919.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0919 (by kernel_check_true)

def state0000_0920 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,6,3)],[0,2,4,5,6,7],273088512⟩

theorem verified0000_0920 : state0000_0920.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0920 (by kernel_check_true)

def state0000_0921 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,6,4)],[0,2,4,5,6,7],273088512⟩

theorem verified0000_0921 : state0000_0921.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0921 (by kernel_check_true)

def state0000_0922 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,5),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],881590272⟩

theorem verified0000_0922 : state0000_0922.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0922 (by kernel_check_true)

def state0000_0923 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,5),(1,0,2),(2,1,2)],[0,4,5,6,7],655491072⟩

private def saved0000_0923 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0922 verified0000_0922 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0923 : state0000_0923.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0923 state0000_0923 (by kernel_check_true)

def state0000_0924 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,9)],[0,4,5,6,7],587661312⟩

theorem verified0000_0924 : state0000_0924.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0924 (by kernel_check_true)

def state0000_0925 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,5),(1,0,2),(2,1,3)],[0,4,5,6,7],588644352⟩

theorem verified0000_0925 : state0000_0925.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0925 (by kernel_check_true)

def state0000_0926 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,9,2)],[0,4,5,6,7],550305792⟩

theorem verified0000_0926 : state0000_0926.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0926 (by kernel_check_true)

def state0000_0927 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,0,2)],[0,2,4,5,6,7],415629312⟩

private def saved0000_0927 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0923 verified0000_0923 (
    PriceSearch.Saved.insert state0000_0924 verified0000_0924 (
    PriceSearch.Saved.insert state0000_0925 verified0000_0925 (
    PriceSearch.Saved.insert state0000_0926 verified0000_0926 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))

theorem verified0000_0927 : state0000_0927.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0927 state0000_0927 (by kernel_check_true)

def state0000_0928 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,9)],[0,2,4,5,6,7],381222912⟩

theorem verified0000_0928 : state0000_0928.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0928 (by kernel_check_true)

def state0000_0929 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,0,3)],[0,2,4,5,6,7],382205952⟩

theorem verified0000_0929 : state0000_0929.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0929 (by kernel_check_true)

def state0000_0930 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,0,4)],[0,2,4,5,6,7],382205952⟩

theorem verified0000_0930 : state0000_0930.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0930 (by kernel_check_true)

def state0000_0931 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,0,7)],[0,2,4,5,6,7],376307712⟩

theorem verified0000_0931 : state0000_0931.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0931 (by kernel_check_true)

def state0000_0932 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,0,8)],[0,2,4,5,6,7],376307712⟩

theorem verified0000_0932 : state0000_0932.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0932 (by kernel_check_true)

def state0000_0933 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,0,6)],[0,2,4,5,6,7],374341632⟩

theorem verified0000_0933 : state0000_0933.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0933 (by kernel_check_true)

def state0000_0934 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,0,5)],[0,2,4,5,6,7],370409472⟩

theorem verified0000_0934 : state0000_0934.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0934 (by kernel_check_true)

def state0000_0935 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,0,1)],[0,2,4,5,6,7],376307712⟩

theorem verified0000_0935 : state0000_0935.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0935 (by kernel_check_true)

def state0000_0936 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,2)],[0,2,4,5,6,7],318308352⟩

theorem verified0000_0936 : state0000_0936.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0936 (by kernel_check_true)

def state0000_0937 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,3,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_0937 : state0000_0937.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0937 (by kernel_check_true)

def state0000_0938 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,4,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_0938 : state0000_0938.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0938 (by kernel_check_true)

def state0000_0939 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,6,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0000_0939 : state0000_0939.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0939 (by kernel_check_true)

def state0000_0940 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,7,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_0940 : state0000_0940.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0940 (by kernel_check_true)

def state0000_0941 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,8,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_0941 : state0000_0941.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0941 (by kernel_check_true)

def state0000_0942 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,1,2)],[0,2,4,5,6,7],293732352⟩

theorem verified0000_0942 : state0000_0942.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0942 (by kernel_check_true)

def state0000_0943 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,5,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0000_0943 : state0000_0943.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0943 (by kernel_check_true)

def state0000_0944 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,9,10)],[0,2,4,5,6,7],269647872⟩

theorem verified0000_0944 : state0000_0944.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0944 (by kernel_check_true)

def state0000_0945 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,1)],[0,2,4,5,6,7],281935872⟩

theorem verified0000_0945 : state0000_0945.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0945 (by kernel_check_true)

def state0000_0946 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,5)],[0,2,4,5,6,7],269156352⟩

theorem verified0000_0946 : state0000_0946.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0946 (by kernel_check_true)

def state0000_0947 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,6)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0947 : state0000_0947.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0947 (by kernel_check_true)

def state0000_0948 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,7)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0948 : state0000_0948.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0948 (by kernel_check_true)

def state0000_0949 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,8)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0949 : state0000_0949.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0949 (by kernel_check_true)

def state0000_0950 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,3,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_0950 : state0000_0950.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0950 (by kernel_check_true)

def state0000_0951 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,4,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_0951 : state0000_0951.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0951 (by kernel_check_true)

def state0000_0952 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,3)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0952 : state0000_0952.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0952 (by kernel_check_true)

def state0000_0953 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,4)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0953 : state0000_0953.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0953 (by kernel_check_true)

def state0000_0954 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,5,9)],[0,2,4,5,6,7],270139392⟩

theorem verified0000_0954 : state0000_0954.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0954 (by kernel_check_true)

def state0000_0955 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,6,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_0955 : state0000_0955.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0955 (by kernel_check_true)

def state0000_0956 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,7,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_0956 : state0000_0956.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0956 (by kernel_check_true)

def state0000_0957 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,8,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_0957 : state0000_0957.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0957 (by kernel_check_true)

def state0000_0958 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,3,1)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0958 : state0000_0958.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0958 (by kernel_check_true)

def state0000_0959 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,4,1)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0959 : state0000_0959.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0959 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0960 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,3,4)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_0960 : state0000_0960.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0960 (by kernel_check_true)

def state0000_0961 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,3,5)],[0,2,4,5,6,7],262275072⟩

theorem verified0000_0961 : state0000_0961.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0961 (by kernel_check_true)

def state0000_0962 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,3,6)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_0962 : state0000_0962.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0962 (by kernel_check_true)

def state0000_0963 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,3,7)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_0963 : state0000_0963.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0963 (by kernel_check_true)

def state0000_0964 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,3,8)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_0964 : state0000_0964.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0964 (by kernel_check_true)

def state0000_0965 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,4,3)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_0965 : state0000_0965.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0965 (by kernel_check_true)

def state0000_0966 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,4,5)],[0,2,4,5,6,7],262275072⟩

theorem verified0000_0966 : state0000_0966.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0966 (by kernel_check_true)

def state0000_0967 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,4,6)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_0967 : state0000_0967.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0967 (by kernel_check_true)

def state0000_0968 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,4,7)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_0968 : state0000_0968.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0968 (by kernel_check_true)

def state0000_0969 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,4,8)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_0969 : state0000_0969.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0969 (by kernel_check_true)

def state0000_0970 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,5,6)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0970 : state0000_0970.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0970 (by kernel_check_true)

def state0000_0971 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,6,5)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_0971 : state0000_0971.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0971 (by kernel_check_true)

def state0000_0972 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,7,8)],[0,2,4,5,6,7],268173312⟩

theorem verified0000_0972 : state0000_0972.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0972 (by kernel_check_true)

def state0000_0973 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(1,8,7)],[0,2,4,5,6,7],268173312⟩

theorem verified0000_0973 : state0000_0973.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0973 (by kernel_check_true)

def state0000_0974 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,6),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],881590272⟩

theorem verified0000_0974 : state0000_0974.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0974 (by kernel_check_true)

def state0000_0975 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,6),(1,0,2),(2,1,2)],[0,4,5,6,7],655491072⟩

private def saved0000_0975 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0974 verified0000_0974 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0975 : state0000_0975.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0975 state0000_0975 (by kernel_check_true)

def state0000_0976 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,9)],[0,4,5,6,7],587661312⟩

theorem verified0000_0976 : state0000_0976.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0976 (by kernel_check_true)

def state0000_0977 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,6),(1,0,2),(2,1,3)],[0,4,5,6,7],588644352⟩

theorem verified0000_0977 : state0000_0977.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0977 (by kernel_check_true)

def state0000_0978 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,9,2)],[0,4,5,6,7],550305792⟩

theorem verified0000_0978 : state0000_0978.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0978 (by kernel_check_true)

def state0000_0979 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,0,2)],[0,2,4,5,6,7],415629312⟩

private def saved0000_0979 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0975 verified0000_0975 (
    PriceSearch.Saved.insert state0000_0976 verified0000_0976 (
    PriceSearch.Saved.insert state0000_0977 verified0000_0977 (
    PriceSearch.Saved.insert state0000_0978 verified0000_0978 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))

theorem verified0000_0979 : state0000_0979.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0979 state0000_0979 (by kernel_check_true)

def state0000_0980 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,9)],[0,2,4,5,6,7],381222912⟩

theorem verified0000_0980 : state0000_0980.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0980 (by kernel_check_true)

def state0000_0981 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,0,3)],[0,2,4,5,6,7],382205952⟩

theorem verified0000_0981 : state0000_0981.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0981 (by kernel_check_true)

def state0000_0982 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,0,4)],[0,2,4,5,6,7],382205952⟩

theorem verified0000_0982 : state0000_0982.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0982 (by kernel_check_true)

def state0000_0983 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,0,7)],[0,2,4,5,6,7],376307712⟩

theorem verified0000_0983 : state0000_0983.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0983 (by kernel_check_true)

def state0000_0984 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,0,8)],[0,2,4,5,6,7],376307712⟩

theorem verified0000_0984 : state0000_0984.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0984 (by kernel_check_true)

def state0000_0985 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,0,5)],[0,2,4,5,6,7],374341632⟩

theorem verified0000_0985 : state0000_0985.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0985 (by kernel_check_true)

def state0000_0986 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,0,6)],[0,2,4,5,6,7],370409472⟩

theorem verified0000_0986 : state0000_0986.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0986 (by kernel_check_true)

def state0000_0987 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,0,1)],[0,2,4,5,6,7],376307712⟩

theorem verified0000_0987 : state0000_0987.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0987 (by kernel_check_true)

def state0000_0988 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,2)],[0,2,4,5,6,7],318308352⟩

theorem verified0000_0988 : state0000_0988.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0988 (by kernel_check_true)

def state0000_0989 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,3,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_0989 : state0000_0989.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0989 (by kernel_check_true)

def state0000_0990 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,4,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_0990 : state0000_0990.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0990 (by kernel_check_true)

def state0000_0991 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,5,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0000_0991 : state0000_0991.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0991 (by kernel_check_true)

def state0000_0992 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,7,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_0992 : state0000_0992.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0992 (by kernel_check_true)

def state0000_0993 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,8,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_0993 : state0000_0993.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0993 (by kernel_check_true)

def state0000_0994 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,1,2)],[0,2,4,5,6,7],293732352⟩

theorem verified0000_0994 : state0000_0994.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0994 (by kernel_check_true)

def state0000_0995 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,6,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0000_0995 : state0000_0995.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0995 (by kernel_check_true)

def state0000_0996 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,9,10)],[0,2,4,5,6,7],269647872⟩

theorem verified0000_0996 : state0000_0996.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0996 (by kernel_check_true)

def state0000_0997 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,1)],[0,2,4,5,6,7],281935872⟩

theorem verified0000_0997 : state0000_0997.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0997 (by kernel_check_true)

def state0000_0998 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,5)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0998 : state0000_0998.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0998 (by kernel_check_true)

def state0000_0999 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,6)],[0,2,4,5,6,7],269156352⟩

theorem verified0000_0999 : state0000_0999.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0999 (by kernel_check_true)

def state0000_1000 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,7)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1000 : state0000_1000.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1000 (by kernel_check_true)

def state0000_1001 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,8)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1001 : state0000_1001.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1001 (by kernel_check_true)

def state0000_1002 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,3,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1002 : state0000_1002.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1002 (by kernel_check_true)

def state0000_1003 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,4,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1003 : state0000_1003.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1003 (by kernel_check_true)

def state0000_1004 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,3)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1004 : state0000_1004.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1004 (by kernel_check_true)

def state0000_1005 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,4)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1005 : state0000_1005.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1005 (by kernel_check_true)

def state0000_1006 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,5,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1006 : state0000_1006.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1006 (by kernel_check_true)

def state0000_1007 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,6,9)],[0,2,4,5,6,7],270139392⟩

theorem verified0000_1007 : state0000_1007.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1007 (by kernel_check_true)

def state0000_1008 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,7,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1008 : state0000_1008.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1008 (by kernel_check_true)

def state0000_1009 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,8,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1009 : state0000_1009.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1009 (by kernel_check_true)

def state0000_1010 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,3,1)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1010 : state0000_1010.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1010 (by kernel_check_true)

def state0000_1011 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,4,1)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1011 : state0000_1011.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1011 (by kernel_check_true)

def state0000_1012 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,3,4)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_1012 : state0000_1012.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1012 (by kernel_check_true)

def state0000_1013 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,3,5)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1013 : state0000_1013.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1013 (by kernel_check_true)

def state0000_1014 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,3,6)],[0,2,4,5,6,7],262275072⟩

theorem verified0000_1014 : state0000_1014.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1014 (by kernel_check_true)

def state0000_1015 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,3,7)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1015 : state0000_1015.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1015 (by kernel_check_true)

def state0000_1016 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,3,8)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1016 : state0000_1016.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1016 (by kernel_check_true)

def state0000_1017 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,4,3)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_1017 : state0000_1017.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1017 (by kernel_check_true)

def state0000_1018 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,4,5)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1018 : state0000_1018.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1018 (by kernel_check_true)

def state0000_1019 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,4,6)],[0,2,4,5,6,7],262275072⟩

theorem verified0000_1019 : state0000_1019.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1019 (by kernel_check_true)

def state0000_1020 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,4,7)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1020 : state0000_1020.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1020 (by kernel_check_true)

def state0000_1021 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,4,8)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1021 : state0000_1021.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1021 (by kernel_check_true)

def state0000_1022 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,5,6)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_1022 : state0000_1022.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1022 (by kernel_check_true)

def state0000_1023 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,6,5)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1023 : state0000_1023.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1023 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_1024 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,7,8)],[0,2,4,5,6,7],268173312⟩

theorem verified0000_1024 : state0000_1024.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1024 (by kernel_check_true)

def state0000_1025 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(1,8,7)],[0,2,4,5,6,7],268173312⟩

theorem verified0000_1025 : state0000_1025.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1025 (by kernel_check_true)

def state0000_1026 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,7),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],881590272⟩

theorem verified0000_1026 : state0000_1026.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1026 (by kernel_check_true)

def state0000_1027 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,7),(1,0,2),(2,1,2)],[0,4,5,6,7],655491072⟩

private def saved0000_1027 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1026 verified0000_1026 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_1027 : state0000_1027.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1027 state0000_1027 (by kernel_check_true)

def state0000_1028 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,9)],[0,4,5,6,7],587661312⟩

theorem verified0000_1028 : state0000_1028.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1028 (by kernel_check_true)

def state0000_1029 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,7),(1,0,2),(2,1,3)],[0,4,5,6,7],588644352⟩

theorem verified0000_1029 : state0000_1029.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1029 (by kernel_check_true)

def state0000_1030 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,9,2)],[0,4,5,6,7],550305792⟩

theorem verified0000_1030 : state0000_1030.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1030 (by kernel_check_true)

def state0000_1031 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,0,2)],[0,2,4,5,6,7],415629312⟩

private def saved0000_1031 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1027 verified0000_1027 (
    PriceSearch.Saved.insert state0000_1028 verified0000_1028 (
    PriceSearch.Saved.insert state0000_1029 verified0000_1029 (
    PriceSearch.Saved.insert state0000_1030 verified0000_1030 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))

theorem verified0000_1031 : state0000_1031.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1031 state0000_1031 (by kernel_check_true)

def state0000_1032 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,9)],[0,2,4,5,6,7],381222912⟩

theorem verified0000_1032 : state0000_1032.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1032 (by kernel_check_true)

def state0000_1033 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,0,3)],[0,2,4,5,6,7],382205952⟩

theorem verified0000_1033 : state0000_1033.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1033 (by kernel_check_true)

def state0000_1034 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,0,4)],[0,2,4,5,6,7],382205952⟩

theorem verified0000_1034 : state0000_1034.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1034 (by kernel_check_true)

def state0000_1035 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,0,5)],[0,2,4,5,6,7],376307712⟩

theorem verified0000_1035 : state0000_1035.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1035 (by kernel_check_true)

def state0000_1036 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,0,6)],[0,2,4,5,6,7],376307712⟩

theorem verified0000_1036 : state0000_1036.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1036 (by kernel_check_true)

def state0000_1037 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,0,8)],[0,2,4,5,6,7],374341632⟩

theorem verified0000_1037 : state0000_1037.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1037 (by kernel_check_true)

def state0000_1038 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,0,7)],[0,2,4,5,6,7],370409472⟩

theorem verified0000_1038 : state0000_1038.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1038 (by kernel_check_true)

def state0000_1039 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,0,1)],[0,2,4,5,6,7],376307712⟩

theorem verified0000_1039 : state0000_1039.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1039 (by kernel_check_true)

def state0000_1040 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,2)],[0,2,4,5,6,7],318308352⟩

theorem verified0000_1040 : state0000_1040.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1040 (by kernel_check_true)

def state0000_1041 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,3,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_1041 : state0000_1041.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1041 (by kernel_check_true)

def state0000_1042 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,4,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_1042 : state0000_1042.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1042 (by kernel_check_true)

def state0000_1043 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,5,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_1043 : state0000_1043.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1043 (by kernel_check_true)

def state0000_1044 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,6,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_1044 : state0000_1044.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1044 (by kernel_check_true)

def state0000_1045 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,8,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0000_1045 : state0000_1045.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1045 (by kernel_check_true)

def state0000_1046 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,1,2)],[0,2,4,5,6,7],293732352⟩

theorem verified0000_1046 : state0000_1046.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1046 (by kernel_check_true)

def state0000_1047 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,7,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0000_1047 : state0000_1047.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1047 (by kernel_check_true)

def state0000_1048 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,9,10)],[0,2,4,5,6,7],269647872⟩

theorem verified0000_1048 : state0000_1048.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1048 (by kernel_check_true)

def state0000_1049 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,1)],[0,2,4,5,6,7],281935872⟩

theorem verified0000_1049 : state0000_1049.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1049 (by kernel_check_true)

def state0000_1050 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,5)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1050 : state0000_1050.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1050 (by kernel_check_true)

def state0000_1051 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,6)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1051 : state0000_1051.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1051 (by kernel_check_true)

def state0000_1052 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,7)],[0,2,4,5,6,7],269156352⟩

theorem verified0000_1052 : state0000_1052.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1052 (by kernel_check_true)

def state0000_1053 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,8)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1053 : state0000_1053.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1053 (by kernel_check_true)

def state0000_1054 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,3,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1054 : state0000_1054.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1054 (by kernel_check_true)

def state0000_1055 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,4,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1055 : state0000_1055.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1055 (by kernel_check_true)

def state0000_1056 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,3)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1056 : state0000_1056.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1056 (by kernel_check_true)

def state0000_1057 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,4)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1057 : state0000_1057.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1057 (by kernel_check_true)

def state0000_1058 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,5,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1058 : state0000_1058.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1058 (by kernel_check_true)

def state0000_1059 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,6,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1059 : state0000_1059.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1059 (by kernel_check_true)

def state0000_1060 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,7,9)],[0,2,4,5,6,7],270139392⟩

theorem verified0000_1060 : state0000_1060.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1060 (by kernel_check_true)

def state0000_1061 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,8,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1061 : state0000_1061.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1061 (by kernel_check_true)

def state0000_1062 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,3,1)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1062 : state0000_1062.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1062 (by kernel_check_true)

def state0000_1063 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,4,1)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1063 : state0000_1063.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1063 (by kernel_check_true)

def state0000_1064 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,3,4)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_1064 : state0000_1064.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1064 (by kernel_check_true)

def state0000_1065 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,3,5)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1065 : state0000_1065.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1065 (by kernel_check_true)

def state0000_1066 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,3,6)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1066 : state0000_1066.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1066 (by kernel_check_true)

def state0000_1067 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,3,7)],[0,2,4,5,6,7],262275072⟩

theorem verified0000_1067 : state0000_1067.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1067 (by kernel_check_true)

def state0000_1068 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,3,8)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1068 : state0000_1068.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1068 (by kernel_check_true)

def state0000_1069 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,4,3)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_1069 : state0000_1069.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1069 (by kernel_check_true)

def state0000_1070 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,4,5)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1070 : state0000_1070.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1070 (by kernel_check_true)

def state0000_1071 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,4,6)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1071 : state0000_1071.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1071 (by kernel_check_true)

def state0000_1072 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,4,7)],[0,2,4,5,6,7],262275072⟩

theorem verified0000_1072 : state0000_1072.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1072 (by kernel_check_true)

def state0000_1073 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,4,8)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1073 : state0000_1073.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1073 (by kernel_check_true)

def state0000_1074 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,5,6)],[0,2,4,5,6,7],268173312⟩

theorem verified0000_1074 : state0000_1074.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1074 (by kernel_check_true)

def state0000_1075 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,6,5)],[0,2,4,5,6,7],268173312⟩

theorem verified0000_1075 : state0000_1075.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1075 (by kernel_check_true)

def state0000_1076 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,7,8)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1076 : state0000_1076.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1076 (by kernel_check_true)

def state0000_1077 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(1,8,7)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_1077 : state0000_1077.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1077 (by kernel_check_true)

def state0000_1078 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,8),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],881590272⟩

theorem verified0000_1078 : state0000_1078.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1078 (by kernel_check_true)

def state0000_1079 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,8),(1,0,2),(2,1,2)],[0,4,5,6,7],655491072⟩

private def saved0000_1079 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1078 verified0000_1078 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_1079 : state0000_1079.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1079 state0000_1079 (by kernel_check_true)

def state0000_1080 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,1,9)],[0,4,5,6,7],587661312⟩

theorem verified0000_1080 : state0000_1080.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1080 (by kernel_check_true)

def state0000_1081 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,8),(1,0,2),(2,1,3)],[0,4,5,6,7],588644352⟩

theorem verified0000_1081 : state0000_1081.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1081 (by kernel_check_true)

def state0000_1082 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,9,2)],[0,4,5,6,7],550305792⟩

theorem verified0000_1082 : state0000_1082.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1082 (by kernel_check_true)

def state0000_1083 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,0,2)],[0,2,4,5,6,7],415629312⟩

private def saved0000_1083 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1079 verified0000_1079 (
    PriceSearch.Saved.insert state0000_1080 verified0000_1080 (
    PriceSearch.Saved.insert state0000_1081 verified0000_1081 (
    PriceSearch.Saved.insert state0000_1082 verified0000_1082 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))

theorem verified0000_1083 : state0000_1083.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1083 state0000_1083 (by kernel_check_true)

def state0000_1084 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,9)],[0,2,4,5,6,7],381222912⟩

theorem verified0000_1084 : state0000_1084.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1084 (by kernel_check_true)

def state0000_1085 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,0,3)],[0,2,4,5,6,7],382205952⟩

theorem verified0000_1085 : state0000_1085.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1085 (by kernel_check_true)

def state0000_1086 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,0,4)],[0,2,4,5,6,7],382205952⟩

theorem verified0000_1086 : state0000_1086.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1086 (by kernel_check_true)

def state0000_1087 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,0,5)],[0,2,4,5,6,7],376307712⟩

theorem verified0000_1087 : state0000_1087.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1087 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_1088 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,0,6)],[0,2,4,5,6,7],376307712⟩

theorem verified0000_1088 : state0000_1088.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1088 (by kernel_check_true)

def state0000_1089 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,0,7)],[0,2,4,5,6,7],374341632⟩

theorem verified0000_1089 : state0000_1089.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1089 (by kernel_check_true)

def state0000_1090 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,0,8)],[0,2,4,5,6,7],370409472⟩

theorem verified0000_1090 : state0000_1090.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1090 (by kernel_check_true)

def state0000_1091 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,0,1)],[0,2,4,5,6,7],376307712⟩

theorem verified0000_1091 : state0000_1091.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1091 (by kernel_check_true)

def state0000_1092 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,2)],[0,2,4,5,6,7],318308352⟩

theorem verified0000_1092 : state0000_1092.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1092 (by kernel_check_true)

def state0000_1093 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,3,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_1093 : state0000_1093.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1093 (by kernel_check_true)

def state0000_1094 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,4,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_1094 : state0000_1094.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1094 (by kernel_check_true)

def state0000_1095 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,5,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_1095 : state0000_1095.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1095 (by kernel_check_true)

def state0000_1096 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,6,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0000_1096 : state0000_1096.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1096 (by kernel_check_true)

def state0000_1097 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,7,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0000_1097 : state0000_1097.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1097 (by kernel_check_true)

def state0000_1098 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,1,2)],[0,2,4,5,6,7],293732352⟩

theorem verified0000_1098 : state0000_1098.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1098 (by kernel_check_true)

def state0000_1099 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,8,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0000_1099 : state0000_1099.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1099 (by kernel_check_true)

def state0000_1100 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,9,10)],[0,2,4,5,6,7],269647872⟩

theorem verified0000_1100 : state0000_1100.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1100 (by kernel_check_true)

def state0000_1101 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,1)],[0,2,4,5,6,7],281935872⟩

theorem verified0000_1101 : state0000_1101.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1101 (by kernel_check_true)

def state0000_1102 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,5)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1102 : state0000_1102.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1102 (by kernel_check_true)

def state0000_1103 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,6)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1103 : state0000_1103.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1103 (by kernel_check_true)

def state0000_1104 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,7)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1104 : state0000_1104.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1104 (by kernel_check_true)

def state0000_1105 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,8)],[0,2,4,5,6,7],269156352⟩

theorem verified0000_1105 : state0000_1105.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1105 (by kernel_check_true)

def state0000_1106 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,3,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1106 : state0000_1106.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1106 (by kernel_check_true)

def state0000_1107 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,4,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1107 : state0000_1107.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1107 (by kernel_check_true)

def state0000_1108 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,3)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1108 : state0000_1108.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1108 (by kernel_check_true)

def state0000_1109 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,9,4)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1109 : state0000_1109.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1109 (by kernel_check_true)

def state0000_1110 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,5,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1110 : state0000_1110.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1110 (by kernel_check_true)

def state0000_1111 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,6,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1111 : state0000_1111.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1111 (by kernel_check_true)

def state0000_1112 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,7,9)],[0,2,4,5,6,7],265224192⟩

theorem verified0000_1112 : state0000_1112.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1112 (by kernel_check_true)

def state0000_1113 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,8,9)],[0,2,4,5,6,7],270139392⟩

theorem verified0000_1113 : state0000_1113.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1113 (by kernel_check_true)

def state0000_1114 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,3,1)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1114 : state0000_1114.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1114 (by kernel_check_true)

def state0000_1115 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,4,1)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1115 : state0000_1115.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1115 (by kernel_check_true)

def state0000_1116 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,3,4)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_1116 : state0000_1116.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1116 (by kernel_check_true)

def state0000_1117 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,3,5)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1117 : state0000_1117.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1117 (by kernel_check_true)

def state0000_1118 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,3,6)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1118 : state0000_1118.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1118 (by kernel_check_true)

def state0000_1119 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,3,7)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1119 : state0000_1119.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1119 (by kernel_check_true)

def state0000_1120 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,3,8)],[0,2,4,5,6,7],262275072⟩

theorem verified0000_1120 : state0000_1120.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1120 (by kernel_check_true)

def state0000_1121 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,4,3)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_1121 : state0000_1121.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1121 (by kernel_check_true)

def state0000_1122 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,4,5)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1122 : state0000_1122.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1122 (by kernel_check_true)

def state0000_1123 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,4,6)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1123 : state0000_1123.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1123 (by kernel_check_true)

def state0000_1124 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,4,7)],[0,2,4,5,6,7],266207232⟩

theorem verified0000_1124 : state0000_1124.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1124 (by kernel_check_true)

def state0000_1125 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,4,8)],[0,2,4,5,6,7],262275072⟩

theorem verified0000_1125 : state0000_1125.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1125 (by kernel_check_true)

def state0000_1126 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,5,6)],[0,2,4,5,6,7],268173312⟩

theorem verified0000_1126 : state0000_1126.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1126 (by kernel_check_true)

def state0000_1127 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,6,5)],[0,2,4,5,6,7],268173312⟩

theorem verified0000_1127 : state0000_1127.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1127 (by kernel_check_true)

def state0000_1128 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,7,8)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_1128 : state0000_1128.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1128 (by kernel_check_true)

def state0000_1129 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(1,8,7)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_1129 : state0000_1129.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1129 (by kernel_check_true)

def state0000_1130 : PriceSearch.SearchPosition := ⟨5,9,[(3,2,1),(1,0,2),(2,1,2)],[0,4,5,6,7],641728512⟩

theorem verified0000_1130 : state0000_1130.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1130 (by kernel_check_true)

def state0000_1131 : PriceSearch.SearchPosition := ⟨5,10,[(3,2,1),(1,0,2),(2,1,9)],[0,4,5,6,7],570949632⟩

theorem verified0000_1131 : state0000_1131.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1131 (by kernel_check_true)

def state0000_1132 : PriceSearch.SearchPosition := ⟨6,9,[(3,2,1),(1,0,2)],[0,2,4,5,6,7],403832832⟩

private def saved0000_1132 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1130 verified0000_1130 (
    PriceSearch.Saved.insert state0000_1131 verified0000_1131 (
    PriceSearch.Saved.empty ledger0000 ranks0000))

theorem verified0000_1132 : state0000_1132.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1132 state0000_1132 (by kernel_check_true)

def state0000_1133 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,0,9)],[0,2,4,5,6,7],360579072⟩

theorem verified0000_1133 : state0000_1133.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1133 (by kernel_check_true)

def state0000_1134 : PriceSearch.SearchPosition := ⟨6,9,[(3,2,1),(1,0,3)],[0,2,4,5,6,7],356646912⟩

theorem verified0000_1134 : state0000_1134.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1134 (by kernel_check_true)

def state0000_1135 : PriceSearch.SearchPosition := ⟨6,9,[(3,2,1),(1,0,4)],[0,2,4,5,6,7],356646912⟩

theorem verified0000_1135 : state0000_1135.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1135 (by kernel_check_true)

def state0000_1136 : PriceSearch.SearchPosition := ⟨6,9,[(3,2,1),(1,0,5)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1136 : state0000_1136.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1136 (by kernel_check_true)

def state0000_1137 : PriceSearch.SearchPosition := ⟨6,9,[(3,2,1),(1,0,6)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1137 : state0000_1137.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1137 (by kernel_check_true)

def state0000_1138 : PriceSearch.SearchPosition := ⟨6,9,[(3,2,1),(1,0,7)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1138 : state0000_1138.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1138 (by kernel_check_true)

def state0000_1139 : PriceSearch.SearchPosition := ⟨6,9,[(3,2,1),(1,0,8)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1139 : state0000_1139.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1139 (by kernel_check_true)

def state0000_1140 : PriceSearch.SearchPosition := ⟨6,9,[(3,2,1),(1,0,1)],[0,2,4,5,6,7],354680832⟩

theorem verified0000_1140 : state0000_1140.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1140 (by kernel_check_true)

def state0000_1141 : PriceSearch.SearchPosition := ⟨5,9,[(3,3,1),(1,0,2),(2,1,2)],[0,4,5,6,7],645660672⟩

theorem verified0000_1141 : state0000_1141.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1141 (by kernel_check_true)

def state0000_1142 : PriceSearch.SearchPosition := ⟨5,10,[(3,3,1),(1,0,2),(2,1,9)],[0,4,5,6,7],571932672⟩

theorem verified0000_1142 : state0000_1142.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1142 (by kernel_check_true)

def state0000_1143 : PriceSearch.SearchPosition := ⟨6,9,[(3,3,1),(1,0,2)],[0,2,4,5,6,7],407764992⟩

private def saved0000_1143 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1141 verified0000_1141 (
    PriceSearch.Saved.insert state0000_1142 verified0000_1142 (
    PriceSearch.Saved.empty ledger0000 ranks0000))

theorem verified0000_1143 : state0000_1143.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1143 state0000_1143 (by kernel_check_true)

def state0000_1144 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,0,9)],[0,2,4,5,6,7],361562112⟩

theorem verified0000_1144 : state0000_1144.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1144 (by kernel_check_true)

def state0000_1145 : PriceSearch.SearchPosition := ⟨6,9,[(3,3,1),(1,0,5)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1145 : state0000_1145.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1145 (by kernel_check_true)

def state0000_1146 : PriceSearch.SearchPosition := ⟨6,9,[(3,3,1),(1,0,6)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1146 : state0000_1146.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1146 (by kernel_check_true)

def state0000_1147 : PriceSearch.SearchPosition := ⟨6,9,[(3,3,1),(1,0,7)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1147 : state0000_1147.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1147 (by kernel_check_true)

def state0000_1148 : PriceSearch.SearchPosition := ⟨6,9,[(3,3,1),(1,0,8)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1148 : state0000_1148.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1148 (by kernel_check_true)

def state0000_1149 : PriceSearch.SearchPosition := ⟨6,9,[(3,3,1),(1,0,3)],[0,2,4,5,6,7],354680832⟩

theorem verified0000_1149 : state0000_1149.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1149 (by kernel_check_true)

def state0000_1150 : PriceSearch.SearchPosition := ⟨6,9,[(3,3,1),(1,0,4)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1150 : state0000_1150.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1150 (by kernel_check_true)

def state0000_1151 : PriceSearch.SearchPosition := ⟨6,9,[(3,3,1),(1,0,1)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1151 : state0000_1151.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1151 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_1152 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,9,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0000_1152 : state0000_1152.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1152 (by kernel_check_true)

def state0000_1153 : PriceSearch.SearchPosition := ⟨6,9,[(3,3,1),(1,3,2)],[0,2,4,5,6,7],313393152⟩

theorem verified0000_1153 : state0000_1153.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1153 (by kernel_check_true)

def state0000_1154 : PriceSearch.SearchPosition := ⟨6,9,[(3,3,1),(1,4,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0000_1154 : state0000_1154.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1154 (by kernel_check_true)

def state0000_1155 : PriceSearch.SearchPosition := ⟨6,9,[(3,3,1),(1,5,2)],[0,2,4,5,6,7],299630592⟩

theorem verified0000_1155 : state0000_1155.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1155 (by kernel_check_true)

def state0000_1156 : PriceSearch.SearchPosition := ⟨6,9,[(3,3,1),(1,6,2)],[0,2,4,5,6,7],299630592⟩

theorem verified0000_1156 : state0000_1156.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1156 (by kernel_check_true)

def state0000_1157 : PriceSearch.SearchPosition := ⟨5,9,[(3,4,1),(1,0,2),(2,1,2)],[0,4,5,6,7],645660672⟩

theorem verified0000_1157 : state0000_1157.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1157 (by kernel_check_true)

def state0000_1158 : PriceSearch.SearchPosition := ⟨5,10,[(3,4,1),(1,0,2),(2,1,9)],[0,4,5,6,7],571932672⟩

theorem verified0000_1158 : state0000_1158.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1158 (by kernel_check_true)

def state0000_1159 : PriceSearch.SearchPosition := ⟨5,10,[(3,4,1),(1,0,2),(2,9,2)],[0,4,5,6,7],548339712⟩

theorem verified0000_1159 : state0000_1159.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1159 (by kernel_check_true)

def state0000_1160 : PriceSearch.SearchPosition := ⟨6,9,[(3,4,1),(1,0,2)],[0,2,4,5,6,7],407764992⟩

private def saved0000_1160 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1157 verified0000_1157 (
    PriceSearch.Saved.insert state0000_1158 verified0000_1158 (
    PriceSearch.Saved.insert state0000_1159 verified0000_1159 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))

theorem verified0000_1160 : state0000_1160.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1160 state0000_1160 (by kernel_check_true)

def state0000_1161 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,0,9)],[0,2,4,5,6,7],361562112⟩

theorem verified0000_1161 : state0000_1161.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1161 (by kernel_check_true)

def state0000_1162 : PriceSearch.SearchPosition := ⟨6,9,[(3,4,1),(1,0,5)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1162 : state0000_1162.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1162 (by kernel_check_true)

def state0000_1163 : PriceSearch.SearchPosition := ⟨6,9,[(3,4,1),(1,0,6)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1163 : state0000_1163.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1163 (by kernel_check_true)

def state0000_1164 : PriceSearch.SearchPosition := ⟨6,9,[(3,4,1),(1,0,7)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1164 : state0000_1164.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1164 (by kernel_check_true)

def state0000_1165 : PriceSearch.SearchPosition := ⟨6,9,[(3,4,1),(1,0,8)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1165 : state0000_1165.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1165 (by kernel_check_true)

def state0000_1166 : PriceSearch.SearchPosition := ⟨6,9,[(3,4,1),(1,0,3)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1166 : state0000_1166.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1166 (by kernel_check_true)

def state0000_1167 : PriceSearch.SearchPosition := ⟨6,9,[(3,4,1),(1,0,4)],[0,2,4,5,6,7],354680832⟩

theorem verified0000_1167 : state0000_1167.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1167 (by kernel_check_true)

def state0000_1168 : PriceSearch.SearchPosition := ⟨6,9,[(3,4,1),(1,0,1)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1168 : state0000_1168.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1168 (by kernel_check_true)

def state0000_1169 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,9,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0000_1169 : state0000_1169.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1169 (by kernel_check_true)

def state0000_1170 : PriceSearch.SearchPosition := ⟨6,9,[(3,4,1),(1,3,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0000_1170 : state0000_1170.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1170 (by kernel_check_true)

def state0000_1171 : PriceSearch.SearchPosition := ⟨6,9,[(3,4,1),(1,4,2)],[0,2,4,5,6,7],313393152⟩

theorem verified0000_1171 : state0000_1171.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1171 (by kernel_check_true)

def state0000_1172 : PriceSearch.SearchPosition := ⟨6,9,[(3,4,1),(1,5,2)],[0,2,4,5,6,7],299630592⟩

theorem verified0000_1172 : state0000_1172.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1172 (by kernel_check_true)

def state0000_1173 : PriceSearch.SearchPosition := ⟨6,9,[(3,4,1),(1,6,2)],[0,2,4,5,6,7],299630592⟩

theorem verified0000_1173 : state0000_1173.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1173 (by kernel_check_true)

def state0000_1174 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,2)],[0,4,5,6,7],645660672⟩

theorem verified0000_1174 : state0000_1174.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1174 (by kernel_check_true)

def state0000_1175 : PriceSearch.SearchPosition := ⟨5,11,[(3,9,1),(1,0,2),(2,1,10)],[0,4,5,6,7],573407232⟩

theorem verified0000_1175 : state0000_1175.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1175 (by kernel_check_true)

def state0000_1176 : PriceSearch.SearchPosition := ⟨5,11,[(3,9,1),(1,0,2),(2,10,2)],[0,4,5,6,7],546373632⟩

theorem verified0000_1176 : state0000_1176.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1176 (by kernel_check_true)

def state0000_1177 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,9)],[0,4,5,6,7],571932672⟩

theorem verified0000_1177 : state0000_1177.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1177 (by kernel_check_true)

def state0000_1178 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,3)],[0,4,5,6,7],568000512⟩

theorem verified0000_1178 : state0000_1178.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1178 (by kernel_check_true)

def state0000_1179 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,4)],[0,4,5,6,7],568000512⟩

theorem verified0000_1179 : state0000_1179.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1179 (by kernel_check_true)

def state0000_1180 : PriceSearch.SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,5)],[0,4,5,6,7],568000512⟩

theorem verified0000_1180 : state0000_1180.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1180 (by kernel_check_true)

def state0000_1181 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,2)],[0,2,4,5,6,7],407764992⟩

private def saved0000_1181 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1174 verified0000_1174 (
    PriceSearch.Saved.insert state0000_1175 verified0000_1175 (
    PriceSearch.Saved.insert state0000_1176 verified0000_1176 (
    PriceSearch.Saved.insert state0000_1177 verified0000_1177 (
    PriceSearch.Saved.insert state0000_1178 verified0000_1178 (
    PriceSearch.Saved.insert state0000_1179 verified0000_1179 (
    PriceSearch.Saved.insert state0000_1180 verified0000_1180 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))

theorem verified0000_1181 : state0000_1181.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1181 state0000_1181 (by kernel_check_true)

def state0000_1182 : PriceSearch.SearchPosition := ⟨6,11,[(3,9,1),(1,0,10)],[0,2,4,5,6,7],363036672⟩

theorem verified0000_1182 : state0000_1182.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1182 (by kernel_check_true)

def state0000_1183 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,9)],[0,2,4,5,6,7],361562112⟩

theorem verified0000_1183 : state0000_1183.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1183 (by kernel_check_true)

def state0000_1184 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,3)],[0,2,4,5,6,7],357629952⟩

theorem verified0000_1184 : state0000_1184.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1184 (by kernel_check_true)

def state0000_1185 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,5)],[0,2,4,5,6,7],359596032⟩

theorem verified0000_1185 : state0000_1185.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1185 (by kernel_check_true)

def state0000_1186 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,6)],[0,2,4,5,6,7],359596032⟩

theorem verified0000_1186 : state0000_1186.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1186 (by kernel_check_true)

def state0000_1187 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,7)],[0,2,4,5,6,7],359596032⟩

theorem verified0000_1187 : state0000_1187.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1187 (by kernel_check_true)

def state0000_1188 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,8)],[0,2,4,5,6,7],359596032⟩

theorem verified0000_1188 : state0000_1188.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1188 (by kernel_check_true)

def state0000_1189 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,4)],[0,2,4,5,6,7],357629952⟩

theorem verified0000_1189 : state0000_1189.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1189 (by kernel_check_true)

def state0000_1190 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,1)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_1190 : state0000_1190.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1190 (by kernel_check_true)

def state0000_1191 : PriceSearch.SearchPosition := ⟨6,11,[(3,9,1),(1,10,2)],[0,2,4,5,6,7],310444032⟩

theorem verified0000_1191 : state0000_1191.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1191 (by kernel_check_true)

def state0000_1192 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,9,2)],[0,2,4,5,6,7],316342272⟩

theorem verified0000_1192 : state0000_1192.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1192 (by kernel_check_true)

def state0000_1193 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,3,2)],[0,2,4,5,6,7],305528832⟩

theorem verified0000_1193 : state0000_1193.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1193 (by kernel_check_true)

def state0000_1194 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,4,2)],[0,2,4,5,6,7],305528832⟩

theorem verified0000_1194 : state0000_1194.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1194 (by kernel_check_true)

def state0000_1195 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,5,2)],[0,2,4,5,6,7],298647552⟩

theorem verified0000_1195 : state0000_1195.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1195 (by kernel_check_true)

def state0000_1196 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,6,2)],[0,2,4,5,6,7],298647552⟩

theorem verified0000_1196 : state0000_1196.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1196 (by kernel_check_true)

def state0000_1197 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,7,2)],[0,2,4,5,6,7],298647552⟩

theorem verified0000_1197 : state0000_1197.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1197 (by kernel_check_true)

def state0000_1198 : PriceSearch.SearchPosition := ⟨5,9,[(3,5,1),(1,0,2),(2,1,2)],[0,4,5,6,7],641728512⟩

theorem verified0000_1198 : state0000_1198.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1198 (by kernel_check_true)

def state0000_1199 : PriceSearch.SearchPosition := ⟨6,9,[(3,5,1),(1,0,2)],[0,2,4,5,6,7],403832832⟩

private def saved0000_1199 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1198 verified0000_1198 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_1199 : state0000_1199.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1199 state0000_1199 (by kernel_check_true)

def state0000_1200 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,0,9)],[0,2,4,5,6,7],357629952⟩

theorem verified0000_1200 : state0000_1200.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1200 (by kernel_check_true)

def state0000_1201 : PriceSearch.SearchPosition := ⟨6,9,[(3,5,1),(1,0,3)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1201 : state0000_1201.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1201 (by kernel_check_true)

def state0000_1202 : PriceSearch.SearchPosition := ⟨6,9,[(3,5,1),(1,0,8)],[0,2,4,5,6,7],350748672⟩

theorem verified0000_1202 : state0000_1202.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1202 (by kernel_check_true)

def state0000_1203 : PriceSearch.SearchPosition := ⟨6,9,[(3,5,1),(1,0,4)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1203 : state0000_1203.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1203 (by kernel_check_true)

def state0000_1204 : PriceSearch.SearchPosition := ⟨6,9,[(3,5,1),(1,0,7)],[0,2,4,5,6,7],350748672⟩

theorem verified0000_1204 : state0000_1204.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1204 (by kernel_check_true)

def state0000_1205 : PriceSearch.SearchPosition := ⟨6,9,[(3,5,1),(1,0,5)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1205 : state0000_1205.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1205 (by kernel_check_true)

def state0000_1206 : PriceSearch.SearchPosition := ⟨6,9,[(3,5,1),(1,0,6)],[0,2,4,5,6,7],348782592⟩

theorem verified0000_1206 : state0000_1206.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1206 (by kernel_check_true)

def state0000_1207 : PriceSearch.SearchPosition := ⟨5,9,[(3,6,1),(1,0,2),(2,1,2)],[0,4,5,6,7],641728512⟩

theorem verified0000_1207 : state0000_1207.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1207 (by kernel_check_true)

def state0000_1208 : PriceSearch.SearchPosition := ⟨6,9,[(3,6,1),(1,0,2)],[0,2,4,5,6,7],403832832⟩

private def saved0000_1208 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1207 verified0000_1207 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_1208 : state0000_1208.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1208 state0000_1208 (by kernel_check_true)

def state0000_1209 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,0,9)],[0,2,4,5,6,7],357629952⟩

theorem verified0000_1209 : state0000_1209.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1209 (by kernel_check_true)

def state0000_1210 : PriceSearch.SearchPosition := ⟨6,9,[(3,6,1),(1,0,3)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1210 : state0000_1210.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1210 (by kernel_check_true)

def state0000_1211 : PriceSearch.SearchPosition := ⟨6,9,[(3,6,1),(1,0,7)],[0,2,4,5,6,7],350748672⟩

theorem verified0000_1211 : state0000_1211.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1211 (by kernel_check_true)

def state0000_1212 : PriceSearch.SearchPosition := ⟨6,9,[(3,6,1),(1,0,4)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1212 : state0000_1212.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1212 (by kernel_check_true)

def state0000_1213 : PriceSearch.SearchPosition := ⟨6,9,[(3,6,1),(1,0,8)],[0,2,4,5,6,7],350748672⟩

theorem verified0000_1213 : state0000_1213.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1213 (by kernel_check_true)

def state0000_1214 : PriceSearch.SearchPosition := ⟨6,9,[(3,6,1),(1,0,5)],[0,2,4,5,6,7],348782592⟩

theorem verified0000_1214 : state0000_1214.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1214 (by kernel_check_true)

def state0000_1215 : PriceSearch.SearchPosition := ⟨6,9,[(3,6,1),(1,0,6)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1215 : state0000_1215.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1215 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_1216 : PriceSearch.SearchPosition := ⟨5,9,[(3,7,1),(1,0,2),(2,1,2)],[0,4,5,6,7],641728512⟩

theorem verified0000_1216 : state0000_1216.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1216 (by kernel_check_true)

def state0000_1217 : PriceSearch.SearchPosition := ⟨6,9,[(3,7,1),(1,0,2)],[0,2,4,5,6,7],403832832⟩

private def saved0000_1217 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1216 verified0000_1216 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_1217 : state0000_1217.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1217 state0000_1217 (by kernel_check_true)

def state0000_1218 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,0,9)],[0,2,4,5,6,7],357629952⟩

theorem verified0000_1218 : state0000_1218.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1218 (by kernel_check_true)

def state0000_1219 : PriceSearch.SearchPosition := ⟨6,9,[(3,7,1),(1,0,3)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1219 : state0000_1219.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1219 (by kernel_check_true)

def state0000_1220 : PriceSearch.SearchPosition := ⟨6,9,[(3,7,1),(1,0,6)],[0,2,4,5,6,7],350748672⟩

theorem verified0000_1220 : state0000_1220.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1220 (by kernel_check_true)

def state0000_1221 : PriceSearch.SearchPosition := ⟨6,9,[(3,7,1),(1,0,4)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1221 : state0000_1221.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1221 (by kernel_check_true)

def state0000_1222 : PriceSearch.SearchPosition := ⟨6,9,[(3,7,1),(1,0,5)],[0,2,4,5,6,7],350748672⟩

theorem verified0000_1222 : state0000_1222.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1222 (by kernel_check_true)

def state0000_1223 : PriceSearch.SearchPosition := ⟨6,9,[(3,7,1),(1,0,7)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1223 : state0000_1223.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1223 (by kernel_check_true)

def state0000_1224 : PriceSearch.SearchPosition := ⟨6,9,[(3,7,1),(1,0,8)],[0,2,4,5,6,7],348782592⟩

theorem verified0000_1224 : state0000_1224.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1224 (by kernel_check_true)

def state0000_1225 : PriceSearch.SearchPosition := ⟨5,9,[(3,8,1),(1,0,2),(2,1,2)],[0,4,5,6,7],641728512⟩

theorem verified0000_1225 : state0000_1225.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1225 (by kernel_check_true)

def state0000_1226 : PriceSearch.SearchPosition := ⟨6,9,[(3,8,1),(1,0,2)],[0,2,4,5,6,7],403832832⟩

private def saved0000_1226 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1225 verified0000_1225 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_1226 : state0000_1226.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1226 state0000_1226 (by kernel_check_true)

def state0000_1227 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,0,9)],[0,2,4,5,6,7],357629952⟩

theorem verified0000_1227 : state0000_1227.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1227 (by kernel_check_true)

def state0000_1228 : PriceSearch.SearchPosition := ⟨6,9,[(3,8,1),(1,0,3)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1228 : state0000_1228.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1228 (by kernel_check_true)

def state0000_1229 : PriceSearch.SearchPosition := ⟨6,9,[(3,8,1),(1,0,5)],[0,2,4,5,6,7],350748672⟩

theorem verified0000_1229 : state0000_1229.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1229 (by kernel_check_true)

def state0000_1230 : PriceSearch.SearchPosition := ⟨6,9,[(3,8,1),(1,0,4)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1230 : state0000_1230.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1230 (by kernel_check_true)

def state0000_1231 : PriceSearch.SearchPosition := ⟨6,9,[(3,8,1),(1,0,6)],[0,2,4,5,6,7],350748672⟩

theorem verified0000_1231 : state0000_1231.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1231 (by kernel_check_true)

def state0000_1232 : PriceSearch.SearchPosition := ⟨6,9,[(3,8,1),(1,0,7)],[0,2,4,5,6,7],348782592⟩

theorem verified0000_1232 : state0000_1232.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1232 (by kernel_check_true)

def state0000_1233 : PriceSearch.SearchPosition := ⟨6,9,[(3,8,1),(1,0,8)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_1233 : state0000_1233.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1233 (by kernel_check_true)

def state0000_1234 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],199360512⟩

private def saved0000_1234 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0666 verified0000_0666 (
    PriceSearch.Saved.insert state0000_0667 verified0000_0667 (
    PriceSearch.Saved.insert state0000_0668 verified0000_0668 (
    PriceSearch.Saved.insert state0000_0669 verified0000_0669 (
    PriceSearch.Saved.insert state0000_0670 verified0000_0670 (
    PriceSearch.Saved.insert state0000_0671 verified0000_0671 (
    PriceSearch.Saved.insert state0000_0672 verified0000_0672 (
    PriceSearch.Saved.insert state0000_0673 verified0000_0673 (
    PriceSearch.Saved.insert state0000_0674 verified0000_0674 (
    PriceSearch.Saved.insert state0000_0675 verified0000_0675 (
    PriceSearch.Saved.insert state0000_0676 verified0000_0676 (
    PriceSearch.Saved.insert state0000_0677 verified0000_0677 (
    PriceSearch.Saved.insert state0000_0678 verified0000_0678 (
    PriceSearch.Saved.insert state0000_0679 verified0000_0679 (
    PriceSearch.Saved.insert state0000_0680 verified0000_0680 (
    PriceSearch.Saved.insert state0000_0681 verified0000_0681 (
    PriceSearch.Saved.insert state0000_0682 verified0000_0682 (
    PriceSearch.Saved.insert state0000_0683 verified0000_0683 (
    PriceSearch.Saved.insert state0000_0684 verified0000_0684 (
    PriceSearch.Saved.insert state0000_0685 verified0000_0685 (
    PriceSearch.Saved.insert state0000_0686 verified0000_0686 (
    PriceSearch.Saved.insert state0000_0687 verified0000_0687 (
    PriceSearch.Saved.insert state0000_0688 verified0000_0688 (
    PriceSearch.Saved.insert state0000_0689 verified0000_0689 (
    PriceSearch.Saved.insert state0000_0690 verified0000_0690 (
    PriceSearch.Saved.insert state0000_0691 verified0000_0691 (
    PriceSearch.Saved.insert state0000_0692 verified0000_0692 (
    PriceSearch.Saved.insert state0000_0693 verified0000_0693 (
    PriceSearch.Saved.insert state0000_0694 verified0000_0694 (
    PriceSearch.Saved.insert state0000_0695 verified0000_0695 (
    PriceSearch.Saved.insert state0000_0696 verified0000_0696 (
    PriceSearch.Saved.insert state0000_0697 verified0000_0697 (
    PriceSearch.Saved.insert state0000_0698 verified0000_0698 (
    PriceSearch.Saved.insert state0000_0699 verified0000_0699 (
    PriceSearch.Saved.insert state0000_0700 verified0000_0700 (
    PriceSearch.Saved.insert state0000_0701 verified0000_0701 (
    PriceSearch.Saved.insert state0000_0702 verified0000_0702 (
    PriceSearch.Saved.insert state0000_0703 verified0000_0703 (
    PriceSearch.Saved.insert state0000_0704 verified0000_0704 (
    PriceSearch.Saved.insert state0000_0705 verified0000_0705 (
    PriceSearch.Saved.insert state0000_0706 verified0000_0706 (
    PriceSearch.Saved.insert state0000_0707 verified0000_0707 (
    PriceSearch.Saved.insert state0000_0708 verified0000_0708 (
    PriceSearch.Saved.insert state0000_0709 verified0000_0709 (
    PriceSearch.Saved.insert state0000_0710 verified0000_0710 (
    PriceSearch.Saved.insert state0000_0711 verified0000_0711 (
    PriceSearch.Saved.insert state0000_0712 verified0000_0712 (
    PriceSearch.Saved.insert state0000_0713 verified0000_0713 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0000_1234 : state0000_1234.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1234 state0000_1234 (by kernel_check_true)

def state0000_1235 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,5)],[0,1,2,4,5,6,7],191496192⟩

private def saved0000_1235 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0927 verified0000_0927 (
    PriceSearch.Saved.insert state0000_0928 verified0000_0928 (
    PriceSearch.Saved.insert state0000_0929 verified0000_0929 (
    PriceSearch.Saved.insert state0000_0930 verified0000_0930 (
    PriceSearch.Saved.insert state0000_0931 verified0000_0931 (
    PriceSearch.Saved.insert state0000_0932 verified0000_0932 (
    PriceSearch.Saved.insert state0000_0933 verified0000_0933 (
    PriceSearch.Saved.insert state0000_0934 verified0000_0934 (
    PriceSearch.Saved.insert state0000_0935 verified0000_0935 (
    PriceSearch.Saved.insert state0000_0936 verified0000_0936 (
    PriceSearch.Saved.insert state0000_0937 verified0000_0937 (
    PriceSearch.Saved.insert state0000_0938 verified0000_0938 (
    PriceSearch.Saved.insert state0000_0939 verified0000_0939 (
    PriceSearch.Saved.insert state0000_0940 verified0000_0940 (
    PriceSearch.Saved.insert state0000_0941 verified0000_0941 (
    PriceSearch.Saved.insert state0000_0942 verified0000_0942 (
    PriceSearch.Saved.insert state0000_0943 verified0000_0943 (
    PriceSearch.Saved.insert state0000_0944 verified0000_0944 (
    PriceSearch.Saved.insert state0000_0945 verified0000_0945 (
    PriceSearch.Saved.insert state0000_0946 verified0000_0946 (
    PriceSearch.Saved.insert state0000_0947 verified0000_0947 (
    PriceSearch.Saved.insert state0000_0948 verified0000_0948 (
    PriceSearch.Saved.insert state0000_0949 verified0000_0949 (
    PriceSearch.Saved.insert state0000_0950 verified0000_0950 (
    PriceSearch.Saved.insert state0000_0951 verified0000_0951 (
    PriceSearch.Saved.insert state0000_0952 verified0000_0952 (
    PriceSearch.Saved.insert state0000_0953 verified0000_0953 (
    PriceSearch.Saved.insert state0000_0954 verified0000_0954 (
    PriceSearch.Saved.insert state0000_0955 verified0000_0955 (
    PriceSearch.Saved.insert state0000_0956 verified0000_0956 (
    PriceSearch.Saved.insert state0000_0957 verified0000_0957 (
    PriceSearch.Saved.insert state0000_0958 verified0000_0958 (
    PriceSearch.Saved.insert state0000_0959 verified0000_0959 (
    PriceSearch.Saved.insert state0000_0960 verified0000_0960 (
    PriceSearch.Saved.insert state0000_0961 verified0000_0961 (
    PriceSearch.Saved.insert state0000_0962 verified0000_0962 (
    PriceSearch.Saved.insert state0000_0963 verified0000_0963 (
    PriceSearch.Saved.insert state0000_0964 verified0000_0964 (
    PriceSearch.Saved.insert state0000_0965 verified0000_0965 (
    PriceSearch.Saved.insert state0000_0966 verified0000_0966 (
    PriceSearch.Saved.insert state0000_0967 verified0000_0967 (
    PriceSearch.Saved.insert state0000_0968 verified0000_0968 (
    PriceSearch.Saved.insert state0000_0969 verified0000_0969 (
    PriceSearch.Saved.insert state0000_0970 verified0000_0970 (
    PriceSearch.Saved.insert state0000_0971 verified0000_0971 (
    PriceSearch.Saved.insert state0000_0972 verified0000_0972 (
    PriceSearch.Saved.insert state0000_0973 verified0000_0973 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0000_1235 : state0000_1235.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1235 state0000_1235 (by kernel_check_true)

def state0000_1236 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],191496192⟩

private def saved0000_1236 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0979 verified0000_0979 (
    PriceSearch.Saved.insert state0000_0980 verified0000_0980 (
    PriceSearch.Saved.insert state0000_0981 verified0000_0981 (
    PriceSearch.Saved.insert state0000_0982 verified0000_0982 (
    PriceSearch.Saved.insert state0000_0983 verified0000_0983 (
    PriceSearch.Saved.insert state0000_0984 verified0000_0984 (
    PriceSearch.Saved.insert state0000_0985 verified0000_0985 (
    PriceSearch.Saved.insert state0000_0986 verified0000_0986 (
    PriceSearch.Saved.insert state0000_0987 verified0000_0987 (
    PriceSearch.Saved.insert state0000_0988 verified0000_0988 (
    PriceSearch.Saved.insert state0000_0989 verified0000_0989 (
    PriceSearch.Saved.insert state0000_0990 verified0000_0990 (
    PriceSearch.Saved.insert state0000_0991 verified0000_0991 (
    PriceSearch.Saved.insert state0000_0992 verified0000_0992 (
    PriceSearch.Saved.insert state0000_0993 verified0000_0993 (
    PriceSearch.Saved.insert state0000_0994 verified0000_0994 (
    PriceSearch.Saved.insert state0000_0995 verified0000_0995 (
    PriceSearch.Saved.insert state0000_0996 verified0000_0996 (
    PriceSearch.Saved.insert state0000_0997 verified0000_0997 (
    PriceSearch.Saved.insert state0000_0998 verified0000_0998 (
    PriceSearch.Saved.insert state0000_0999 verified0000_0999 (
    PriceSearch.Saved.insert state0000_1000 verified0000_1000 (
    PriceSearch.Saved.insert state0000_1001 verified0000_1001 (
    PriceSearch.Saved.insert state0000_1002 verified0000_1002 (
    PriceSearch.Saved.insert state0000_1003 verified0000_1003 (
    PriceSearch.Saved.insert state0000_1004 verified0000_1004 (
    PriceSearch.Saved.insert state0000_1005 verified0000_1005 (
    PriceSearch.Saved.insert state0000_1006 verified0000_1006 (
    PriceSearch.Saved.insert state0000_1007 verified0000_1007 (
    PriceSearch.Saved.insert state0000_1008 verified0000_1008 (
    PriceSearch.Saved.insert state0000_1009 verified0000_1009 (
    PriceSearch.Saved.insert state0000_1010 verified0000_1010 (
    PriceSearch.Saved.insert state0000_1011 verified0000_1011 (
    PriceSearch.Saved.insert state0000_1012 verified0000_1012 (
    PriceSearch.Saved.insert state0000_1013 verified0000_1013 (
    PriceSearch.Saved.insert state0000_1014 verified0000_1014 (
    PriceSearch.Saved.insert state0000_1015 verified0000_1015 (
    PriceSearch.Saved.insert state0000_1016 verified0000_1016 (
    PriceSearch.Saved.insert state0000_1017 verified0000_1017 (
    PriceSearch.Saved.insert state0000_1018 verified0000_1018 (
    PriceSearch.Saved.insert state0000_1019 verified0000_1019 (
    PriceSearch.Saved.insert state0000_1020 verified0000_1020 (
    PriceSearch.Saved.insert state0000_1021 verified0000_1021 (
    PriceSearch.Saved.insert state0000_1022 verified0000_1022 (
    PriceSearch.Saved.insert state0000_1023 verified0000_1023 (
    PriceSearch.Saved.insert state0000_1024 verified0000_1024 (
    PriceSearch.Saved.insert state0000_1025 verified0000_1025 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0000_1236 : state0000_1236.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1236 state0000_1236 (by kernel_check_true)

def state0000_1237 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],191496192⟩

private def saved0000_1237 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1031 verified0000_1031 (
    PriceSearch.Saved.insert state0000_1032 verified0000_1032 (
    PriceSearch.Saved.insert state0000_1033 verified0000_1033 (
    PriceSearch.Saved.insert state0000_1034 verified0000_1034 (
    PriceSearch.Saved.insert state0000_1035 verified0000_1035 (
    PriceSearch.Saved.insert state0000_1036 verified0000_1036 (
    PriceSearch.Saved.insert state0000_1037 verified0000_1037 (
    PriceSearch.Saved.insert state0000_1038 verified0000_1038 (
    PriceSearch.Saved.insert state0000_1039 verified0000_1039 (
    PriceSearch.Saved.insert state0000_1040 verified0000_1040 (
    PriceSearch.Saved.insert state0000_1041 verified0000_1041 (
    PriceSearch.Saved.insert state0000_1042 verified0000_1042 (
    PriceSearch.Saved.insert state0000_1043 verified0000_1043 (
    PriceSearch.Saved.insert state0000_1044 verified0000_1044 (
    PriceSearch.Saved.insert state0000_1045 verified0000_1045 (
    PriceSearch.Saved.insert state0000_1046 verified0000_1046 (
    PriceSearch.Saved.insert state0000_1047 verified0000_1047 (
    PriceSearch.Saved.insert state0000_1048 verified0000_1048 (
    PriceSearch.Saved.insert state0000_1049 verified0000_1049 (
    PriceSearch.Saved.insert state0000_1050 verified0000_1050 (
    PriceSearch.Saved.insert state0000_1051 verified0000_1051 (
    PriceSearch.Saved.insert state0000_1052 verified0000_1052 (
    PriceSearch.Saved.insert state0000_1053 verified0000_1053 (
    PriceSearch.Saved.insert state0000_1054 verified0000_1054 (
    PriceSearch.Saved.insert state0000_1055 verified0000_1055 (
    PriceSearch.Saved.insert state0000_1056 verified0000_1056 (
    PriceSearch.Saved.insert state0000_1057 verified0000_1057 (
    PriceSearch.Saved.insert state0000_1058 verified0000_1058 (
    PriceSearch.Saved.insert state0000_1059 verified0000_1059 (
    PriceSearch.Saved.insert state0000_1060 verified0000_1060 (
    PriceSearch.Saved.insert state0000_1061 verified0000_1061 (
    PriceSearch.Saved.insert state0000_1062 verified0000_1062 (
    PriceSearch.Saved.insert state0000_1063 verified0000_1063 (
    PriceSearch.Saved.insert state0000_1064 verified0000_1064 (
    PriceSearch.Saved.insert state0000_1065 verified0000_1065 (
    PriceSearch.Saved.insert state0000_1066 verified0000_1066 (
    PriceSearch.Saved.insert state0000_1067 verified0000_1067 (
    PriceSearch.Saved.insert state0000_1068 verified0000_1068 (
    PriceSearch.Saved.insert state0000_1069 verified0000_1069 (
    PriceSearch.Saved.insert state0000_1070 verified0000_1070 (
    PriceSearch.Saved.insert state0000_1071 verified0000_1071 (
    PriceSearch.Saved.insert state0000_1072 verified0000_1072 (
    PriceSearch.Saved.insert state0000_1073 verified0000_1073 (
    PriceSearch.Saved.insert state0000_1074 verified0000_1074 (
    PriceSearch.Saved.insert state0000_1075 verified0000_1075 (
    PriceSearch.Saved.insert state0000_1076 verified0000_1076 (
    PriceSearch.Saved.insert state0000_1077 verified0000_1077 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0000_1237 : state0000_1237.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1237 state0000_1237 (by kernel_check_true)

def state0000_1238 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],191496192⟩

private def saved0000_1238 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1083 verified0000_1083 (
    PriceSearch.Saved.insert state0000_1084 verified0000_1084 (
    PriceSearch.Saved.insert state0000_1085 verified0000_1085 (
    PriceSearch.Saved.insert state0000_1086 verified0000_1086 (
    PriceSearch.Saved.insert state0000_1087 verified0000_1087 (
    PriceSearch.Saved.insert state0000_1088 verified0000_1088 (
    PriceSearch.Saved.insert state0000_1089 verified0000_1089 (
    PriceSearch.Saved.insert state0000_1090 verified0000_1090 (
    PriceSearch.Saved.insert state0000_1091 verified0000_1091 (
    PriceSearch.Saved.insert state0000_1092 verified0000_1092 (
    PriceSearch.Saved.insert state0000_1093 verified0000_1093 (
    PriceSearch.Saved.insert state0000_1094 verified0000_1094 (
    PriceSearch.Saved.insert state0000_1095 verified0000_1095 (
    PriceSearch.Saved.insert state0000_1096 verified0000_1096 (
    PriceSearch.Saved.insert state0000_1097 verified0000_1097 (
    PriceSearch.Saved.insert state0000_1098 verified0000_1098 (
    PriceSearch.Saved.insert state0000_1099 verified0000_1099 (
    PriceSearch.Saved.insert state0000_1100 verified0000_1100 (
    PriceSearch.Saved.insert state0000_1101 verified0000_1101 (
    PriceSearch.Saved.insert state0000_1102 verified0000_1102 (
    PriceSearch.Saved.insert state0000_1103 verified0000_1103 (
    PriceSearch.Saved.insert state0000_1104 verified0000_1104 (
    PriceSearch.Saved.insert state0000_1105 verified0000_1105 (
    PriceSearch.Saved.insert state0000_1106 verified0000_1106 (
    PriceSearch.Saved.insert state0000_1107 verified0000_1107 (
    PriceSearch.Saved.insert state0000_1108 verified0000_1108 (
    PriceSearch.Saved.insert state0000_1109 verified0000_1109 (
    PriceSearch.Saved.insert state0000_1110 verified0000_1110 (
    PriceSearch.Saved.insert state0000_1111 verified0000_1111 (
    PriceSearch.Saved.insert state0000_1112 verified0000_1112 (
    PriceSearch.Saved.insert state0000_1113 verified0000_1113 (
    PriceSearch.Saved.insert state0000_1114 verified0000_1114 (
    PriceSearch.Saved.insert state0000_1115 verified0000_1115 (
    PriceSearch.Saved.insert state0000_1116 verified0000_1116 (
    PriceSearch.Saved.insert state0000_1117 verified0000_1117 (
    PriceSearch.Saved.insert state0000_1118 verified0000_1118 (
    PriceSearch.Saved.insert state0000_1119 verified0000_1119 (
    PriceSearch.Saved.insert state0000_1120 verified0000_1120 (
    PriceSearch.Saved.insert state0000_1121 verified0000_1121 (
    PriceSearch.Saved.insert state0000_1122 verified0000_1122 (
    PriceSearch.Saved.insert state0000_1123 verified0000_1123 (
    PriceSearch.Saved.insert state0000_1124 verified0000_1124 (
    PriceSearch.Saved.insert state0000_1125 verified0000_1125 (
    PriceSearch.Saved.insert state0000_1126 verified0000_1126 (
    PriceSearch.Saved.insert state0000_1127 verified0000_1127 (
    PriceSearch.Saved.insert state0000_1128 verified0000_1128 (
    PriceSearch.Saved.insert state0000_1129 verified0000_1129 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0000_1238 : state0000_1238.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1238 state0000_1238 (by kernel_check_true)

def state0000_1239 : PriceSearch.SearchPosition := ⟨7,9,[(3,4,1)],[0,1,2,4,5,6,7],173801472⟩

private def saved0000_1239 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1160 verified0000_1160 (
    PriceSearch.Saved.insert state0000_1161 verified0000_1161 (
    PriceSearch.Saved.insert state0000_1162 verified0000_1162 (
    PriceSearch.Saved.insert state0000_1163 verified0000_1163 (
    PriceSearch.Saved.insert state0000_1164 verified0000_1164 (
    PriceSearch.Saved.insert state0000_1165 verified0000_1165 (
    PriceSearch.Saved.insert state0000_1166 verified0000_1166 (
    PriceSearch.Saved.insert state0000_1167 verified0000_1167 (
    PriceSearch.Saved.insert state0000_1168 verified0000_1168 (
    PriceSearch.Saved.insert state0000_1169 verified0000_1169 (
    PriceSearch.Saved.insert state0000_1170 verified0000_1170 (
    PriceSearch.Saved.insert state0000_1171 verified0000_1171 (
    PriceSearch.Saved.insert state0000_1172 verified0000_1172 (
    PriceSearch.Saved.insert state0000_1173 verified0000_1173 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))

theorem verified0000_1239 : state0000_1239.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1239 state0000_1239 (by kernel_check_true)

def state0000_1240 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],173801472⟩

private def saved0000_1240 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1181 verified0000_1181 (
    PriceSearch.Saved.insert state0000_1182 verified0000_1182 (
    PriceSearch.Saved.insert state0000_1183 verified0000_1183 (
    PriceSearch.Saved.insert state0000_1184 verified0000_1184 (
    PriceSearch.Saved.insert state0000_1185 verified0000_1185 (
    PriceSearch.Saved.insert state0000_1186 verified0000_1186 (
    PriceSearch.Saved.insert state0000_1187 verified0000_1187 (
    PriceSearch.Saved.insert state0000_1188 verified0000_1188 (
    PriceSearch.Saved.insert state0000_1189 verified0000_1189 (
    PriceSearch.Saved.insert state0000_1190 verified0000_1190 (
    PriceSearch.Saved.insert state0000_1191 verified0000_1191 (
    PriceSearch.Saved.insert state0000_1192 verified0000_1192 (
    PriceSearch.Saved.insert state0000_1193 verified0000_1193 (
    PriceSearch.Saved.insert state0000_1194 verified0000_1194 (
    PriceSearch.Saved.insert state0000_1195 verified0000_1195 (
    PriceSearch.Saved.insert state0000_1196 verified0000_1196 (
    PriceSearch.Saved.insert state0000_1197 verified0000_1197 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))))))))))

theorem verified0000_1240 : state0000_1240.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1240 state0000_1240 (by kernel_check_true)

def state0000_1241 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,1)],[0,1,2,4,5,6,7],173801472⟩

private def saved0000_1241 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1143 verified0000_1143 (
    PriceSearch.Saved.insert state0000_1144 verified0000_1144 (
    PriceSearch.Saved.insert state0000_1145 verified0000_1145 (
    PriceSearch.Saved.insert state0000_1146 verified0000_1146 (
    PriceSearch.Saved.insert state0000_1147 verified0000_1147 (
    PriceSearch.Saved.insert state0000_1148 verified0000_1148 (
    PriceSearch.Saved.insert state0000_1149 verified0000_1149 (
    PriceSearch.Saved.insert state0000_1150 verified0000_1150 (
    PriceSearch.Saved.insert state0000_1151 verified0000_1151 (
    PriceSearch.Saved.insert state0000_1152 verified0000_1152 (
    PriceSearch.Saved.insert state0000_1153 verified0000_1153 (
    PriceSearch.Saved.insert state0000_1154 verified0000_1154 (
    PriceSearch.Saved.insert state0000_1155 verified0000_1155 (
    PriceSearch.Saved.insert state0000_1156 verified0000_1156 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))

theorem verified0000_1241 : state0000_1241.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1241 state0000_1241 (by kernel_check_true)

def state0000_1242 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],291766272⟩

private def saved0000_1242 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0593 verified0000_0593 (
    PriceSearch.Saved.insert state0000_0594 verified0000_0594 (
    PriceSearch.Saved.insert state0000_0595 verified0000_0595 (
    PriceSearch.Saved.insert state0000_0596 verified0000_0596 (
    PriceSearch.Saved.insert state0000_0597 verified0000_0597 (
    PriceSearch.Saved.insert state0000_0598 verified0000_0598 (
    PriceSearch.Saved.insert state0000_0599 verified0000_0599 (
    PriceSearch.Saved.insert state0000_0600 verified0000_0600 (
    PriceSearch.Saved.insert state0000_0601 verified0000_0601 (
    PriceSearch.Saved.insert state0000_0602 verified0000_0602 (
    PriceSearch.Saved.insert state0000_0603 verified0000_0603 (
    PriceSearch.Saved.insert state0000_0604 verified0000_0604 (
    PriceSearch.Saved.insert state0000_0605 verified0000_0605 (
    PriceSearch.Saved.insert state0000_0606 verified0000_0606 (
    PriceSearch.Saved.insert state0000_0607 verified0000_0607 (
    PriceSearch.Saved.insert state0000_0608 verified0000_0608 (
    PriceSearch.Saved.insert state0000_0609 verified0000_0609 (
    PriceSearch.Saved.insert state0000_0610 verified0000_0610 (
    PriceSearch.Saved.insert state0000_0611 verified0000_0611 (
    PriceSearch.Saved.insert state0000_0612 verified0000_0612 (
    PriceSearch.Saved.insert state0000_0613 verified0000_0613 (
    PriceSearch.Saved.insert state0000_0614 verified0000_0614 (
    PriceSearch.Saved.insert state0000_0615 verified0000_0615 (
    PriceSearch.Saved.insert state0000_0616 verified0000_0616 (
    PriceSearch.Saved.insert state0000_0617 verified0000_0617 (
    PriceSearch.Saved.insert state0000_0618 verified0000_0618 (
    PriceSearch.Saved.insert state0000_0619 verified0000_0619 (
    PriceSearch.Saved.insert state0000_0620 verified0000_0620 (
    PriceSearch.Saved.insert state0000_0621 verified0000_0621 (
    PriceSearch.Saved.insert state0000_0622 verified0000_0622 (
    PriceSearch.Saved.insert state0000_0623 verified0000_0623 (
    PriceSearch.Saved.insert state0000_0624 verified0000_0624 (
    PriceSearch.Saved.insert state0000_0625 verified0000_0625 (
    PriceSearch.Saved.insert state0000_0626 verified0000_0626 (
    PriceSearch.Saved.insert state0000_0627 verified0000_0627 (
    PriceSearch.Saved.insert state0000_0628 verified0000_0628 (
    PriceSearch.Saved.insert state0000_0629 verified0000_0629 (
    PriceSearch.Saved.insert state0000_0630 verified0000_0630 (
    PriceSearch.Saved.insert state0000_0631 verified0000_0631 (
    PriceSearch.Saved.insert state0000_0632 verified0000_0632 (
    PriceSearch.Saved.insert state0000_0633 verified0000_0633 (
    PriceSearch.Saved.insert state0000_0634 verified0000_0634 (
    PriceSearch.Saved.insert state0000_0635 verified0000_0635 (
    PriceSearch.Saved.insert state0000_0636 verified0000_0636 (
    PriceSearch.Saved.insert state0000_0637 verified0000_0637 (
    PriceSearch.Saved.insert state0000_0638 verified0000_0638 (
    PriceSearch.Saved.insert state0000_0639 verified0000_0639 (
    PriceSearch.Saved.insert state0000_0640 verified0000_0640 (
    PriceSearch.Saved.insert state0000_0641 verified0000_0641 (
    PriceSearch.Saved.insert state0000_0642 verified0000_0642 (
    PriceSearch.Saved.insert state0000_0643 verified0000_0643 (
    PriceSearch.Saved.insert state0000_0644 verified0000_0644 (
    PriceSearch.Saved.insert state0000_0645 verified0000_0645 (
    PriceSearch.Saved.insert state0000_0646 verified0000_0646 (
    PriceSearch.Saved.insert state0000_0647 verified0000_0647 (
    PriceSearch.Saved.insert state0000_0648 verified0000_0648 (
    PriceSearch.Saved.insert state0000_0649 verified0000_0649 (
    PriceSearch.Saved.insert state0000_0650 verified0000_0650 (
    PriceSearch.Saved.insert state0000_0651 verified0000_0651 (
    PriceSearch.Saved.insert state0000_0652 verified0000_0652 (
    PriceSearch.Saved.insert state0000_0653 verified0000_0653 (
    PriceSearch.Saved.insert state0000_0654 verified0000_0654 (
    PriceSearch.Saved.insert state0000_0655 verified0000_0655 (
    PriceSearch.Saved.insert state0000_0656 verified0000_0656 (
    PriceSearch.Saved.insert state0000_0657 verified0000_0657 (
    PriceSearch.Saved.insert state0000_0658 verified0000_0658 (
    PriceSearch.Saved.insert state0000_0659 verified0000_0659 (
    PriceSearch.Saved.insert state0000_0660 verified0000_0660 (
    PriceSearch.Saved.insert state0000_0661 verified0000_0661 (
    PriceSearch.Saved.insert state0000_0662 verified0000_0662 (
    PriceSearch.Saved.insert state0000_0663 verified0000_0663 (
    PriceSearch.Saved.insert state0000_0664 verified0000_0664 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0000_1242 : state0000_1242.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1242 state0000_1242 (by kernel_check_true)

def state0000_1243 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],195428352⟩

private def saved0000_1243 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0848 verified0000_0848 (
    PriceSearch.Saved.insert state0000_0849 verified0000_0849 (
    PriceSearch.Saved.insert state0000_0850 verified0000_0850 (
    PriceSearch.Saved.insert state0000_0851 verified0000_0851 (
    PriceSearch.Saved.insert state0000_0852 verified0000_0852 (
    PriceSearch.Saved.insert state0000_0853 verified0000_0853 (
    PriceSearch.Saved.insert state0000_0854 verified0000_0854 (
    PriceSearch.Saved.insert state0000_0855 verified0000_0855 (
    PriceSearch.Saved.insert state0000_0856 verified0000_0856 (
    PriceSearch.Saved.insert state0000_0857 verified0000_0857 (
    PriceSearch.Saved.insert state0000_0858 verified0000_0858 (
    PriceSearch.Saved.insert state0000_0859 verified0000_0859 (
    PriceSearch.Saved.insert state0000_0860 verified0000_0860 (
    PriceSearch.Saved.insert state0000_0861 verified0000_0861 (
    PriceSearch.Saved.insert state0000_0862 verified0000_0862 (
    PriceSearch.Saved.insert state0000_0863 verified0000_0863 (
    PriceSearch.Saved.insert state0000_0864 verified0000_0864 (
    PriceSearch.Saved.insert state0000_0865 verified0000_0865 (
    PriceSearch.Saved.insert state0000_0866 verified0000_0866 (
    PriceSearch.Saved.insert state0000_0867 verified0000_0867 (
    PriceSearch.Saved.insert state0000_0868 verified0000_0868 (
    PriceSearch.Saved.insert state0000_0869 verified0000_0869 (
    PriceSearch.Saved.insert state0000_0870 verified0000_0870 (
    PriceSearch.Saved.insert state0000_0871 verified0000_0871 (
    PriceSearch.Saved.insert state0000_0872 verified0000_0872 (
    PriceSearch.Saved.insert state0000_0873 verified0000_0873 (
    PriceSearch.Saved.insert state0000_0874 verified0000_0874 (
    PriceSearch.Saved.insert state0000_0875 verified0000_0875 (
    PriceSearch.Saved.insert state0000_0876 verified0000_0876 (
    PriceSearch.Saved.insert state0000_0877 verified0000_0877 (
    PriceSearch.Saved.insert state0000_0878 verified0000_0878 (
    PriceSearch.Saved.insert state0000_0879 verified0000_0879 (
    PriceSearch.Saved.insert state0000_0880 verified0000_0880 (
    PriceSearch.Saved.insert state0000_0881 verified0000_0881 (
    PriceSearch.Saved.insert state0000_0882 verified0000_0882 (
    PriceSearch.Saved.insert state0000_0883 verified0000_0883 (
    PriceSearch.Saved.insert state0000_0884 verified0000_0884 (
    PriceSearch.Saved.insert state0000_0885 verified0000_0885 (
    PriceSearch.Saved.insert state0000_0886 verified0000_0886 (
    PriceSearch.Saved.insert state0000_0887 verified0000_0887 (
    PriceSearch.Saved.insert state0000_0888 verified0000_0888 (
    PriceSearch.Saved.insert state0000_0889 verified0000_0889 (
    PriceSearch.Saved.insert state0000_0890 verified0000_0890 (
    PriceSearch.Saved.insert state0000_0891 verified0000_0891 (
    PriceSearch.Saved.insert state0000_0892 verified0000_0892 (
    PriceSearch.Saved.insert state0000_0893 verified0000_0893 (
    PriceSearch.Saved.insert state0000_0894 verified0000_0894 (
    PriceSearch.Saved.insert state0000_0895 verified0000_0895 (
    PriceSearch.Saved.insert state0000_0896 verified0000_0896 (
    PriceSearch.Saved.insert state0000_0897 verified0000_0897 (
    PriceSearch.Saved.insert state0000_0898 verified0000_0898 (
    PriceSearch.Saved.insert state0000_0899 verified0000_0899 (
    PriceSearch.Saved.insert state0000_0900 verified0000_0900 (
    PriceSearch.Saved.insert state0000_0901 verified0000_0901 (
    PriceSearch.Saved.insert state0000_0902 verified0000_0902 (
    PriceSearch.Saved.insert state0000_0903 verified0000_0903 (
    PriceSearch.Saved.insert state0000_0904 verified0000_0904 (
    PriceSearch.Saved.insert state0000_0905 verified0000_0905 (
    PriceSearch.Saved.insert state0000_0906 verified0000_0906 (
    PriceSearch.Saved.insert state0000_0907 verified0000_0907 (
    PriceSearch.Saved.insert state0000_0908 verified0000_0908 (
    PriceSearch.Saved.insert state0000_0909 verified0000_0909 (
    PriceSearch.Saved.insert state0000_0910 verified0000_0910 (
    PriceSearch.Saved.insert state0000_0911 verified0000_0911 (
    PriceSearch.Saved.insert state0000_0912 verified0000_0912 (
    PriceSearch.Saved.insert state0000_0913 verified0000_0913 (
    PriceSearch.Saved.insert state0000_0914 verified0000_0914 (
    PriceSearch.Saved.insert state0000_0915 verified0000_0915 (
    PriceSearch.Saved.insert state0000_0916 verified0000_0916 (
    PriceSearch.Saved.insert state0000_0917 verified0000_0917 (
    PriceSearch.Saved.insert state0000_0918 verified0000_0918 (
    PriceSearch.Saved.insert state0000_0919 verified0000_0919 (
    PriceSearch.Saved.insert state0000_0920 verified0000_0920 (
    PriceSearch.Saved.insert state0000_0921 verified0000_0921 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0000_1243 : state0000_1243.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1243 state0000_1243 (by kernel_check_true)

def state0000_1244 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],199360512⟩

private def saved0000_1244 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0721 verified0000_0721 (
    PriceSearch.Saved.insert state0000_0722 verified0000_0722 (
    PriceSearch.Saved.insert state0000_0723 verified0000_0723 (
    PriceSearch.Saved.insert state0000_0724 verified0000_0724 (
    PriceSearch.Saved.insert state0000_0725 verified0000_0725 (
    PriceSearch.Saved.insert state0000_0726 verified0000_0726 (
    PriceSearch.Saved.insert state0000_0727 verified0000_0727 (
    PriceSearch.Saved.insert state0000_0728 verified0000_0728 (
    PriceSearch.Saved.insert state0000_0729 verified0000_0729 (
    PriceSearch.Saved.insert state0000_0730 verified0000_0730 (
    PriceSearch.Saved.insert state0000_0731 verified0000_0731 (
    PriceSearch.Saved.insert state0000_0732 verified0000_0732 (
    PriceSearch.Saved.insert state0000_0733 verified0000_0733 (
    PriceSearch.Saved.insert state0000_0734 verified0000_0734 (
    PriceSearch.Saved.insert state0000_0735 verified0000_0735 (
    PriceSearch.Saved.insert state0000_0736 verified0000_0736 (
    PriceSearch.Saved.insert state0000_0737 verified0000_0737 (
    PriceSearch.Saved.insert state0000_0738 verified0000_0738 (
    PriceSearch.Saved.insert state0000_0739 verified0000_0739 (
    PriceSearch.Saved.insert state0000_0740 verified0000_0740 (
    PriceSearch.Saved.insert state0000_0741 verified0000_0741 (
    PriceSearch.Saved.insert state0000_0742 verified0000_0742 (
    PriceSearch.Saved.insert state0000_0743 verified0000_0743 (
    PriceSearch.Saved.insert state0000_0744 verified0000_0744 (
    PriceSearch.Saved.insert state0000_0745 verified0000_0745 (
    PriceSearch.Saved.insert state0000_0746 verified0000_0746 (
    PriceSearch.Saved.insert state0000_0747 verified0000_0747 (
    PriceSearch.Saved.insert state0000_0748 verified0000_0748 (
    PriceSearch.Saved.insert state0000_0749 verified0000_0749 (
    PriceSearch.Saved.insert state0000_0750 verified0000_0750 (
    PriceSearch.Saved.insert state0000_0751 verified0000_0751 (
    PriceSearch.Saved.insert state0000_0752 verified0000_0752 (
    PriceSearch.Saved.insert state0000_0753 verified0000_0753 (
    PriceSearch.Saved.insert state0000_0754 verified0000_0754 (
    PriceSearch.Saved.insert state0000_0755 verified0000_0755 (
    PriceSearch.Saved.insert state0000_0756 verified0000_0756 (
    PriceSearch.Saved.insert state0000_0757 verified0000_0757 (
    PriceSearch.Saved.insert state0000_0758 verified0000_0758 (
    PriceSearch.Saved.insert state0000_0759 verified0000_0759 (
    PriceSearch.Saved.insert state0000_0760 verified0000_0760 (
    PriceSearch.Saved.insert state0000_0761 verified0000_0761 (
    PriceSearch.Saved.insert state0000_0762 verified0000_0762 (
    PriceSearch.Saved.insert state0000_0763 verified0000_0763 (
    PriceSearch.Saved.insert state0000_0764 verified0000_0764 (
    PriceSearch.Saved.insert state0000_0765 verified0000_0765 (
    PriceSearch.Saved.insert state0000_0766 verified0000_0766 (
    PriceSearch.Saved.insert state0000_0767 verified0000_0767 (
    PriceSearch.Saved.insert state0000_0768 verified0000_0768 (
    PriceSearch.Saved.insert state0000_0769 verified0000_0769 (
    PriceSearch.Saved.insert state0000_0770 verified0000_0770 (
    PriceSearch.Saved.insert state0000_0771 verified0000_0771 (
    PriceSearch.Saved.insert state0000_0772 verified0000_0772 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0000_1244 : state0000_1244.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1244 state0000_1244 (by kernel_check_true)

def state0000_1245 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],199360512⟩

private def saved0000_1245 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0784 verified0000_0784 (
    PriceSearch.Saved.insert state0000_0785 verified0000_0785 (
    PriceSearch.Saved.insert state0000_0786 verified0000_0786 (
    PriceSearch.Saved.insert state0000_0787 verified0000_0787 (
    PriceSearch.Saved.insert state0000_0788 verified0000_0788 (
    PriceSearch.Saved.insert state0000_0789 verified0000_0789 (
    PriceSearch.Saved.insert state0000_0790 verified0000_0790 (
    PriceSearch.Saved.insert state0000_0791 verified0000_0791 (
    PriceSearch.Saved.insert state0000_0792 verified0000_0792 (
    PriceSearch.Saved.insert state0000_0793 verified0000_0793 (
    PriceSearch.Saved.insert state0000_0794 verified0000_0794 (
    PriceSearch.Saved.insert state0000_0795 verified0000_0795 (
    PriceSearch.Saved.insert state0000_0796 verified0000_0796 (
    PriceSearch.Saved.insert state0000_0797 verified0000_0797 (
    PriceSearch.Saved.insert state0000_0798 verified0000_0798 (
    PriceSearch.Saved.insert state0000_0799 verified0000_0799 (
    PriceSearch.Saved.insert state0000_0800 verified0000_0800 (
    PriceSearch.Saved.insert state0000_0801 verified0000_0801 (
    PriceSearch.Saved.insert state0000_0802 verified0000_0802 (
    PriceSearch.Saved.insert state0000_0803 verified0000_0803 (
    PriceSearch.Saved.insert state0000_0804 verified0000_0804 (
    PriceSearch.Saved.insert state0000_0805 verified0000_0805 (
    PriceSearch.Saved.insert state0000_0806 verified0000_0806 (
    PriceSearch.Saved.insert state0000_0807 verified0000_0807 (
    PriceSearch.Saved.insert state0000_0808 verified0000_0808 (
    PriceSearch.Saved.insert state0000_0809 verified0000_0809 (
    PriceSearch.Saved.insert state0000_0810 verified0000_0810 (
    PriceSearch.Saved.insert state0000_0811 verified0000_0811 (
    PriceSearch.Saved.insert state0000_0812 verified0000_0812 (
    PriceSearch.Saved.insert state0000_0813 verified0000_0813 (
    PriceSearch.Saved.insert state0000_0814 verified0000_0814 (
    PriceSearch.Saved.insert state0000_0815 verified0000_0815 (
    PriceSearch.Saved.insert state0000_0816 verified0000_0816 (
    PriceSearch.Saved.insert state0000_0817 verified0000_0817 (
    PriceSearch.Saved.insert state0000_0818 verified0000_0818 (
    PriceSearch.Saved.insert state0000_0819 verified0000_0819 (
    PriceSearch.Saved.insert state0000_0820 verified0000_0820 (
    PriceSearch.Saved.insert state0000_0821 verified0000_0821 (
    PriceSearch.Saved.insert state0000_0822 verified0000_0822 (
    PriceSearch.Saved.insert state0000_0823 verified0000_0823 (
    PriceSearch.Saved.insert state0000_0824 verified0000_0824 (
    PriceSearch.Saved.insert state0000_0825 verified0000_0825 (
    PriceSearch.Saved.insert state0000_0826 verified0000_0826 (
    PriceSearch.Saved.insert state0000_0827 verified0000_0827 (
    PriceSearch.Saved.insert state0000_0828 verified0000_0828 (
    PriceSearch.Saved.insert state0000_0829 verified0000_0829 (
    PriceSearch.Saved.insert state0000_0830 verified0000_0830 (
    PriceSearch.Saved.insert state0000_0831 verified0000_0831 (
    PriceSearch.Saved.insert state0000_0832 verified0000_0832 (
    PriceSearch.Saved.insert state0000_0833 verified0000_0833 (
    PriceSearch.Saved.insert state0000_0834 verified0000_0834 (
    PriceSearch.Saved.insert state0000_0835 verified0000_0835 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0000_1245 : state0000_1245.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1245 state0000_1245 (by kernel_check_true)

def state0000_1246 : PriceSearch.SearchPosition := ⟨7,9,[(3,2,1)],[0,1,2,4,5,6,7],173801472⟩

private def saved0000_1246 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1132 verified0000_1132 (
    PriceSearch.Saved.insert state0000_1133 verified0000_1133 (
    PriceSearch.Saved.insert state0000_1134 verified0000_1134 (
    PriceSearch.Saved.insert state0000_1135 verified0000_1135 (
    PriceSearch.Saved.insert state0000_1136 verified0000_1136 (
    PriceSearch.Saved.insert state0000_1137 verified0000_1137 (
    PriceSearch.Saved.insert state0000_1138 verified0000_1138 (
    PriceSearch.Saved.insert state0000_1139 verified0000_1139 (
    PriceSearch.Saved.insert state0000_1140 verified0000_1140 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))

theorem verified0000_1246 : state0000_1246.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1246 state0000_1246 (by kernel_check_true)

def state0000_1247 : PriceSearch.SearchPosition := ⟨7,9,[(3,5,1)],[0,1,2,4,5,6,7],165937152⟩

private def saved0000_1247 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1199 verified0000_1199 (
    PriceSearch.Saved.insert state0000_1200 verified0000_1200 (
    PriceSearch.Saved.insert state0000_1201 verified0000_1201 (
    PriceSearch.Saved.insert state0000_1202 verified0000_1202 (
    PriceSearch.Saved.insert state0000_1203 verified0000_1203 (
    PriceSearch.Saved.insert state0000_1204 verified0000_1204 (
    PriceSearch.Saved.insert state0000_1205 verified0000_1205 (
    PriceSearch.Saved.insert state0000_1206 verified0000_1206 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))

theorem verified0000_1247 : state0000_1247.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1247 state0000_1247 (by kernel_check_true)

def state0000_1248 : PriceSearch.SearchPosition := ⟨7,9,[(3,6,1)],[0,1,2,4,5,6,7],165937152⟩

private def saved0000_1248 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1208 verified0000_1208 (
    PriceSearch.Saved.insert state0000_1209 verified0000_1209 (
    PriceSearch.Saved.insert state0000_1210 verified0000_1210 (
    PriceSearch.Saved.insert state0000_1211 verified0000_1211 (
    PriceSearch.Saved.insert state0000_1212 verified0000_1212 (
    PriceSearch.Saved.insert state0000_1213 verified0000_1213 (
    PriceSearch.Saved.insert state0000_1214 verified0000_1214 (
    PriceSearch.Saved.insert state0000_1215 verified0000_1215 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))

theorem verified0000_1248 : state0000_1248.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1248 state0000_1248 (by kernel_check_true)

def state0000_1249 : PriceSearch.SearchPosition := ⟨7,9,[(3,7,1)],[0,1,2,4,5,6,7],165937152⟩

private def saved0000_1249 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1217 verified0000_1217 (
    PriceSearch.Saved.insert state0000_1218 verified0000_1218 (
    PriceSearch.Saved.insert state0000_1219 verified0000_1219 (
    PriceSearch.Saved.insert state0000_1220 verified0000_1220 (
    PriceSearch.Saved.insert state0000_1221 verified0000_1221 (
    PriceSearch.Saved.insert state0000_1222 verified0000_1222 (
    PriceSearch.Saved.insert state0000_1223 verified0000_1223 (
    PriceSearch.Saved.insert state0000_1224 verified0000_1224 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))

theorem verified0000_1249 : state0000_1249.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1249 state0000_1249 (by kernel_check_true)

def state0000_1250 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],165937152⟩

private def saved0000_1250 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1226 verified0000_1226 (
    PriceSearch.Saved.insert state0000_1227 verified0000_1227 (
    PriceSearch.Saved.insert state0000_1228 verified0000_1228 (
    PriceSearch.Saved.insert state0000_1229 verified0000_1229 (
    PriceSearch.Saved.insert state0000_1230 verified0000_1230 (
    PriceSearch.Saved.insert state0000_1231 verified0000_1231 (
    PriceSearch.Saved.insert state0000_1232 verified0000_1232 (
    PriceSearch.Saved.insert state0000_1233 verified0000_1233 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))

theorem verified0000_1250 : state0000_1250.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1250 state0000_1250 (by kernel_check_true)

def state0000_1251 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,10)],[0,1,2,4,5,6,7],78446592⟩

theorem verified0000_1251 : state0000_1251.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1251 (by kernel_check_true)

def state0000_1252 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,3)],[0,1,2,4,5,6,7],80412672⟩

theorem verified0000_1252 : state0000_1252.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1252 (by kernel_check_true)

def state0000_1253 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,4)],[0,1,2,4,5,6,7],80412672⟩

theorem verified0000_1253 : state0000_1253.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1253 (by kernel_check_true)

def state0000_1254 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,5)],[0,1,2,4,5,6,7],80412672⟩

theorem verified0000_1254 : state0000_1254.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1254 (by kernel_check_true)

def state0000_1255 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,6)],[0,1,2,4,5,6,7],80412672⟩

theorem verified0000_1255 : state0000_1255.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1255 (by kernel_check_true)

def state0000_1256 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,7)],[0,1,2,4,5,6,7],80412672⟩

theorem verified0000_1256 : state0000_1256.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1256 (by kernel_check_true)

def state0000_1257 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,8)],[0,1,2,4,5,6,7],80412672⟩

theorem verified0000_1257 : state0000_1257.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1257 (by kernel_check_true)

def state0000_1258 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,2)],[0,1,2,4,5,6,7],80412672⟩

theorem verified0000_1258 : state0000_1258.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1258 (by kernel_check_true)

def state0000_1259 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,9)],[0,1,2,4,5,6,7],76480512⟩

theorem verified0000_1259 : state0000_1259.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1259 (by kernel_check_true)

def state0000_1260 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,9)],[0,1,2,4,5,6,7],76480512⟩

theorem verified0000_1260 : state0000_1260.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1260 (by kernel_check_true)

def state0000_1261 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,9)],[0,1,2,4,5,6,7],76480512⟩

theorem verified0000_1261 : state0000_1261.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1261 (by kernel_check_true)

def state0000_1262 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,9)],[0,1,2,4,5,6,7],76480512⟩

theorem verified0000_1262 : state0000_1262.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1262 (by kernel_check_true)

def state0000_1263 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,9)],[0,1,2,4,5,6,7],76480512⟩

theorem verified0000_1263 : state0000_1263.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1263 (by kernel_check_true)

def state0000_1264 : PriceSearch.SearchPosition := ⟨7,9,[(3,2,3)],[0,1,2,4,5,6,7],81395712⟩

theorem verified0000_1264 : state0000_1264.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1264 (by kernel_check_true)

def state0000_1265 : PriceSearch.SearchPosition := ⟨7,9,[(3,2,4)],[0,1,2,4,5,6,7],81395712⟩

theorem verified0000_1265 : state0000_1265.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1265 (by kernel_check_true)

def state0000_1266 : PriceSearch.SearchPosition := ⟨7,9,[(3,5,3)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1266 : state0000_1266.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1266 (by kernel_check_true)

def state0000_1267 : PriceSearch.SearchPosition := ⟨7,9,[(3,5,4)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1267 : state0000_1267.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1267 (by kernel_check_true)

def state0000_1268 : PriceSearch.SearchPosition := ⟨7,9,[(3,6,3)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1268 : state0000_1268.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1268 (by kernel_check_true)

def state0000_1269 : PriceSearch.SearchPosition := ⟨7,9,[(3,6,4)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1269 : state0000_1269.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1269 (by kernel_check_true)

def state0000_1270 : PriceSearch.SearchPosition := ⟨7,9,[(3,7,3)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1270 : state0000_1270.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1270 (by kernel_check_true)

def state0000_1271 : PriceSearch.SearchPosition := ⟨7,9,[(3,7,4)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1271 : state0000_1271.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1271 (by kernel_check_true)

def state0000_1272 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,3)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1272 : state0000_1272.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1272 (by kernel_check_true)

def state0000_1273 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,4)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1273 : state0000_1273.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1273 (by kernel_check_true)

def state0000_1274 : PriceSearch.SearchPosition := ⟨7,9,[(3,5,2)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1274 : state0000_1274.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1274 (by kernel_check_true)

def state0000_1275 : PriceSearch.SearchPosition := ⟨7,9,[(3,6,2)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1275 : state0000_1275.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1275 (by kernel_check_true)

def state0000_1276 : PriceSearch.SearchPosition := ⟨7,9,[(3,7,2)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1276 : state0000_1276.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1276 (by kernel_check_true)

def state0000_1277 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,2)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1277 : state0000_1277.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1277 (by kernel_check_true)

def state0000_1278 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,4)],[0,1,2,4,5,6,7],81395712⟩

theorem verified0000_1278 : state0000_1278.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1278 (by kernel_check_true)

def state0000_1279 : PriceSearch.SearchPosition := ⟨7,9,[(3,4,3)],[0,1,2,4,5,6,7],81395712⟩

theorem verified0000_1279 : state0000_1279.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1279 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_1280 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,2)],[0,1,2,4,5,6,7],81395712⟩

theorem verified0000_1280 : state0000_1280.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1280 (by kernel_check_true)

def state0000_1281 : PriceSearch.SearchPosition := ⟨7,9,[(3,4,2)],[0,1,2,4,5,6,7],81395712⟩

theorem verified0000_1281 : state0000_1281.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1281 (by kernel_check_true)

def state0000_1282 : PriceSearch.SearchPosition := ⟨7,9,[(3,2,5)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1282 : state0000_1282.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1282 (by kernel_check_true)

def state0000_1283 : PriceSearch.SearchPosition := ⟨7,9,[(3,2,6)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1283 : state0000_1283.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1283 (by kernel_check_true)

def state0000_1284 : PriceSearch.SearchPosition := ⟨7,9,[(3,2,7)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1284 : state0000_1284.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1284 (by kernel_check_true)

def state0000_1285 : PriceSearch.SearchPosition := ⟨7,9,[(3,2,8)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1285 : state0000_1285.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1285 (by kernel_check_true)

def state0000_1286 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,9)],[0,1,2,4,5,6,7],76480512⟩

theorem verified0000_1286 : state0000_1286.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1286 (by kernel_check_true)

def state0000_1287 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,9)],[0,1,2,4,5,6,7],76480512⟩

theorem verified0000_1287 : state0000_1287.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1287 (by kernel_check_true)

def state0000_1288 : PriceSearch.SearchPosition := ⟨7,9,[(3,5,6)],[0,1,2,4,5,6,7],71565312⟩

theorem verified0000_1288 : state0000_1288.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1288 (by kernel_check_true)

def state0000_1289 : PriceSearch.SearchPosition := ⟨7,9,[(3,6,5)],[0,1,2,4,5,6,7],71565312⟩

theorem verified0000_1289 : state0000_1289.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1289 (by kernel_check_true)

def state0000_1290 : PriceSearch.SearchPosition := ⟨7,9,[(3,7,8)],[0,1,2,4,5,6,7],71565312⟩

theorem verified0000_1290 : state0000_1290.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1290 (by kernel_check_true)

def state0000_1291 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,7)],[0,1,2,4,5,6,7],71565312⟩

theorem verified0000_1291 : state0000_1291.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1291 (by kernel_check_true)

def state0000_1292 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,5)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1292 : state0000_1292.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1292 (by kernel_check_true)

def state0000_1293 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,6)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1293 : state0000_1293.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1293 (by kernel_check_true)

def state0000_1294 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,7)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1294 : state0000_1294.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1294 (by kernel_check_true)

def state0000_1295 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,8)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1295 : state0000_1295.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1295 (by kernel_check_true)

def state0000_1296 : PriceSearch.SearchPosition := ⟨7,9,[(3,4,5)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1296 : state0000_1296.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1296 (by kernel_check_true)

def state0000_1297 : PriceSearch.SearchPosition := ⟨7,9,[(3,4,6)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1297 : state0000_1297.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1297 (by kernel_check_true)

def state0000_1298 : PriceSearch.SearchPosition := ⟨7,9,[(3,4,7)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1298 : state0000_1298.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1298 (by kernel_check_true)

def state0000_1299 : PriceSearch.SearchPosition := ⟨7,9,[(3,4,8)],[0,1,2,4,5,6,7],77463552⟩

theorem verified0000_1299 : state0000_1299.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1299 (by kernel_check_true)

def state0000_1300 : PriceSearch.SearchPosition := ⟨7,9,[(3,5,7)],[0,1,2,4,5,6,7],71565312⟩

theorem verified0000_1300 : state0000_1300.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1300 (by kernel_check_true)

def state0000_1301 : PriceSearch.SearchPosition := ⟨7,9,[(3,5,8)],[0,1,2,4,5,6,7],71565312⟩

theorem verified0000_1301 : state0000_1301.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1301 (by kernel_check_true)

def state0000_1302 : PriceSearch.SearchPosition := ⟨7,9,[(3,6,7)],[0,1,2,4,5,6,7],71565312⟩

theorem verified0000_1302 : state0000_1302.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1302 (by kernel_check_true)

def state0000_1303 : PriceSearch.SearchPosition := ⟨7,9,[(3,6,8)],[0,1,2,4,5,6,7],71565312⟩

theorem verified0000_1303 : state0000_1303.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1303 (by kernel_check_true)

def state0000_1304 : PriceSearch.SearchPosition := ⟨7,9,[(3,7,5)],[0,1,2,4,5,6,7],71565312⟩

theorem verified0000_1304 : state0000_1304.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_1304 (by kernel_check_true)

def state0000_1305 : PriceSearch.SearchPosition := ledger0000.rootPosition

private def saved0000_1305 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_1234 verified0000_1234 (
    PriceSearch.Saved.insert state0000_1235 verified0000_1235 (
    PriceSearch.Saved.insert state0000_1236 verified0000_1236 (
    PriceSearch.Saved.insert state0000_1237 verified0000_1237 (
    PriceSearch.Saved.insert state0000_1238 verified0000_1238 (
    PriceSearch.Saved.insert state0000_1239 verified0000_1239 (
    PriceSearch.Saved.insert state0000_1240 verified0000_1240 (
    PriceSearch.Saved.insert state0000_1241 verified0000_1241 (
    PriceSearch.Saved.insert state0000_1242 verified0000_1242 (
    PriceSearch.Saved.insert state0000_1243 verified0000_1243 (
    PriceSearch.Saved.insert state0000_1244 verified0000_1244 (
    PriceSearch.Saved.insert state0000_1245 verified0000_1245 (
    PriceSearch.Saved.insert state0000_1246 verified0000_1246 (
    PriceSearch.Saved.insert state0000_1247 verified0000_1247 (
    PriceSearch.Saved.insert state0000_1248 verified0000_1248 (
    PriceSearch.Saved.insert state0000_1249 verified0000_1249 (
    PriceSearch.Saved.insert state0000_1250 verified0000_1250 (
    PriceSearch.Saved.insert state0000_1251 verified0000_1251 (
    PriceSearch.Saved.insert state0000_1252 verified0000_1252 (
    PriceSearch.Saved.insert state0000_1253 verified0000_1253 (
    PriceSearch.Saved.insert state0000_1254 verified0000_1254 (
    PriceSearch.Saved.insert state0000_1255 verified0000_1255 (
    PriceSearch.Saved.insert state0000_1256 verified0000_1256 (
    PriceSearch.Saved.insert state0000_1257 verified0000_1257 (
    PriceSearch.Saved.insert state0000_1258 verified0000_1258 (
    PriceSearch.Saved.insert state0000_1259 verified0000_1259 (
    PriceSearch.Saved.insert state0000_1260 verified0000_1260 (
    PriceSearch.Saved.insert state0000_1261 verified0000_1261 (
    PriceSearch.Saved.insert state0000_1262 verified0000_1262 (
    PriceSearch.Saved.insert state0000_1263 verified0000_1263 (
    PriceSearch.Saved.insert state0000_1264 verified0000_1264 (
    PriceSearch.Saved.insert state0000_1265 verified0000_1265 (
    PriceSearch.Saved.insert state0000_1266 verified0000_1266 (
    PriceSearch.Saved.insert state0000_1267 verified0000_1267 (
    PriceSearch.Saved.insert state0000_1268 verified0000_1268 (
    PriceSearch.Saved.insert state0000_1269 verified0000_1269 (
    PriceSearch.Saved.insert state0000_1270 verified0000_1270 (
    PriceSearch.Saved.insert state0000_1271 verified0000_1271 (
    PriceSearch.Saved.insert state0000_1272 verified0000_1272 (
    PriceSearch.Saved.insert state0000_1273 verified0000_1273 (
    PriceSearch.Saved.insert state0000_1274 verified0000_1274 (
    PriceSearch.Saved.insert state0000_1275 verified0000_1275 (
    PriceSearch.Saved.insert state0000_1276 verified0000_1276 (
    PriceSearch.Saved.insert state0000_1277 verified0000_1277 (
    PriceSearch.Saved.insert state0000_1278 verified0000_1278 (
    PriceSearch.Saved.insert state0000_1279 verified0000_1279 (
    PriceSearch.Saved.insert state0000_1280 verified0000_1280 (
    PriceSearch.Saved.insert state0000_1281 verified0000_1281 (
    PriceSearch.Saved.insert state0000_1282 verified0000_1282 (
    PriceSearch.Saved.insert state0000_1283 verified0000_1283 (
    PriceSearch.Saved.insert state0000_1284 verified0000_1284 (
    PriceSearch.Saved.insert state0000_1285 verified0000_1285 (
    PriceSearch.Saved.insert state0000_1286 verified0000_1286 (
    PriceSearch.Saved.insert state0000_1287 verified0000_1287 (
    PriceSearch.Saved.insert state0000_1288 verified0000_1288 (
    PriceSearch.Saved.insert state0000_1289 verified0000_1289 (
    PriceSearch.Saved.insert state0000_1290 verified0000_1290 (
    PriceSearch.Saved.insert state0000_1291 verified0000_1291 (
    PriceSearch.Saved.insert state0000_1292 verified0000_1292 (
    PriceSearch.Saved.insert state0000_1293 verified0000_1293 (
    PriceSearch.Saved.insert state0000_1294 verified0000_1294 (
    PriceSearch.Saved.insert state0000_1295 verified0000_1295 (
    PriceSearch.Saved.insert state0000_1296 verified0000_1296 (
    PriceSearch.Saved.insert state0000_1297 verified0000_1297 (
    PriceSearch.Saved.insert state0000_1298 verified0000_1298 (
    PriceSearch.Saved.insert state0000_1299 verified0000_1299 (
    PriceSearch.Saved.insert state0000_1300 verified0000_1300 (
    PriceSearch.Saved.insert state0000_1301 verified0000_1301 (
    PriceSearch.Saved.insert state0000_1302 verified0000_1302 (
    PriceSearch.Saved.insert state0000_1303 verified0000_1303 (
    PriceSearch.Saved.insert state0000_1304 verified0000_1304 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0000_1305 : state0000_1305.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_1305 state0000_1305 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
