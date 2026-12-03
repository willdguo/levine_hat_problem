import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow8225_01

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_0896 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,3),(3,4,2)],[0,4,5,6,7],590610432⟩

theorem verified8225_0896 : state8225_0896.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0896 (by kernel_check_true)

def state8225_0897 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,3),(3,6,2)],[0,4,5,6,7],576847872⟩

theorem verified8225_0897 : state8225_0897.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0897 (by kernel_check_true)

def state8225_0898 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(2,1,9),(3,0,2)],[0,4,5,6,7],638779392⟩

theorem verified8225_0898 : state8225_0898.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0898 (by kernel_check_true)

def state8225_0899 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(2,1,9),(3,0,8)],[0,4,5,6,7],598376448⟩

theorem verified8225_0899 : state8225_0899.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0899 (by kernel_check_true)

def state8225_0900 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(2,1,9),(3,0,1)],[0,4,5,6,7],591101952⟩

theorem verified8225_0900 : state8225_0900.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0900 (by kernel_check_true)

def state8225_0901 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,6),(2,1,9),(3,0,10)],[0,4,5,6,7],590856192⟩

theorem verified8225_0901 : state8225_0901.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0901 (by kernel_check_true)

def state8225_0902 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,0),(3,0,2)],[0,4,5,6,7],637796352⟩

theorem verified8225_0902 : state8225_0902.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0902 (by kernel_check_true)

def state8225_0903 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(2,1,0),(3,0,9)],[0,4,5,6,7],591101952⟩

theorem verified8225_0903 : state8225_0903.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0903 (by kernel_check_true)

def state8225_0904 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,2),(3,0,2)],[0,4,5,6,7],633864192⟩

theorem verified8225_0904 : state8225_0904.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0904 (by kernel_check_true)

def state8225_0905 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,4),(3,0,2)],[0,4,5,6,7],636813312⟩

theorem verified8225_0905 : state8225_0905.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0905 (by kernel_check_true)

def state8225_0906 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,4),(3,0,1)],[0,4,5,6,7],606339072⟩

theorem verified8225_0906 : state8225_0906.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0906 (by kernel_check_true)

def state8225_0907 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,5),(3,0,2)],[0,4,5,6,7],643694592⟩

theorem verified8225_0907 : state8225_0907.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0907 (by kernel_check_true)

def state8225_0908 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,5),(3,0,8)],[0,4,5,6,7],607125504⟩

theorem verified8225_0908 : state8225_0908.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0908 (by kernel_check_true)

def state8225_0909 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,5),(3,0,1)],[0,4,5,6,7],597393408⟩

theorem verified8225_0909 : state8225_0909.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0909 (by kernel_check_true)

def state8225_0910 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,6),(3,0,2)],[0,4,5,6,7],626982912⟩

theorem verified8225_0910 : state8225_0910.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0910 (by kernel_check_true)

def state8225_0911 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,7),(3,0,2)],[0,4,5,6,7],640745472⟩

theorem verified8225_0911 : state8225_0911.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0911 (by kernel_check_true)

def state8225_0912 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(2,1,7),(3,0,9)],[0,4,5,6,7],594444288⟩

theorem verified8225_0912 : state8225_0912.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0912 (by kernel_check_true)

def state8225_0913 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,8),(3,0,2)],[0,4,5,6,7],629932032⟩

theorem verified8225_0913 : state8225_0913.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0913 (by kernel_check_true)

def state8225_0914 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,2)],[0,3,4,5,6,7],409731072⟩

private def saved8225_0914 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0904 verified8225_0904 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0914 : state8225_0914.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0914 state8225_0914 (by kernel_check_true)

def state8225_0915 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,5)],[0,3,4,5,6,7],419561472⟩

private def saved8225_0915 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0907 verified8225_0907 (
    PriceSearch.Saved.insert state8225_0908 verified8225_0908 (
    PriceSearch.Saved.insert state8225_0909 verified8225_0909 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))

theorem verified8225_0915 : state8225_0915.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0915 state8225_0915 (by kernel_check_true)

def state8225_0916 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,3)],[0,3,4,5,6,7],461832192⟩

private def saved8225_0916 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0886 verified8225_0886 (
    PriceSearch.Saved.insert state8225_0887 verified8225_0887 (
    PriceSearch.Saved.insert state8225_0888 verified8225_0888 (
    PriceSearch.Saved.insert state8225_0889 verified8225_0889 (
    PriceSearch.Saved.insert state8225_0890 verified8225_0890 (
    PriceSearch.Saved.insert state8225_0891 verified8225_0891 (
    PriceSearch.Saved.insert state8225_0892 verified8225_0892 (
    PriceSearch.Saved.insert state8225_0893 verified8225_0893 (
    PriceSearch.Saved.insert state8225_0894 verified8225_0894 (
    PriceSearch.Saved.insert state8225_0895 verified8225_0895 (
    PriceSearch.Saved.insert state8225_0896 verified8225_0896 (
    PriceSearch.Saved.insert state8225_0897 verified8225_0897 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))))))))

theorem verified8225_0916 : state8225_0916.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0916 state8225_0916 (by kernel_check_true)

def state8225_0917 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,1,9)],[0,3,4,5,6,7],414646272⟩

private def saved8225_0917 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0898 verified8225_0898 (
    PriceSearch.Saved.insert state8225_0899 verified8225_0899 (
    PriceSearch.Saved.insert state8225_0900 verified8225_0900 (
    PriceSearch.Saved.insert state8225_0901 verified8225_0901 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))

theorem verified8225_0917 : state8225_0917.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0917 state8225_0917 (by kernel_check_true)

def state8225_0918 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,7)],[0,3,4,5,6,7],415629312⟩

private def saved8225_0918 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0911 verified8225_0911 (
    PriceSearch.Saved.insert state8225_0912 verified8225_0912 (
    PriceSearch.Saved.empty ledger8225 ranks8225))

theorem verified8225_0918 : state8225_0918.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0918 state8225_0918 (by kernel_check_true)

def state8225_0919 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,8)],[0,3,4,5,6,7],405798912⟩

private def saved8225_0919 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0913 verified8225_0913 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0919 : state8225_0919.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0919 state8225_0919 (by kernel_check_true)

def state8225_0920 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,0)],[0,3,4,5,6,7],413663232⟩

private def saved8225_0920 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0902 verified8225_0902 (
    PriceSearch.Saved.insert state8225_0903 verified8225_0903 (
    PriceSearch.Saved.empty ledger8225 ranks8225))

theorem verified8225_0920 : state8225_0920.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0920 state8225_0920 (by kernel_check_true)

def state8225_0921 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,4)],[0,3,4,5,6,7],412680192⟩

private def saved8225_0921 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0905 verified8225_0905 (
    PriceSearch.Saved.insert state8225_0906 verified8225_0906 (
    PriceSearch.Saved.empty ledger8225 ranks8225))

theorem verified8225_0921 : state8225_0921.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0921 state8225_0921 (by kernel_check_true)

def state8225_0922 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,6)],[0,3,4,5,6,7],403832832⟩

private def saved8225_0922 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0910 verified8225_0910 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0922 : state8225_0922.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0922 state8225_0922 (by kernel_check_true)

def state8225_0923 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,3)],[0,3,4,5,6,7],357629952⟩

theorem verified8225_0923 : state8225_0923.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0923 (by kernel_check_true)

def state8225_0924 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,7,3)],[0,3,4,5,6,7],353697792⟩

theorem verified8225_0924 : state8225_0924.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0924 (by kernel_check_true)

def state8225_0925 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,2,3)],[0,3,4,5,6,7],348782592⟩

theorem verified8225_0925 : state8225_0925.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0925 (by kernel_check_true)

def state8225_0926 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,6,3)],[0,3,4,5,6,7],347799552⟩

theorem verified8225_0926 : state8225_0926.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0926 (by kernel_check_true)

def state8225_0927 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,8,3)],[0,3,4,5,6,7],352714752⟩

theorem verified8225_0927 : state8225_0927.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0927 (by kernel_check_true)

def state8225_0928 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,5,3)],[0,3,4,5,6,7],340918272⟩

theorem verified8225_0928 : state8225_0928.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0928 (by kernel_check_true)

def state8225_0929 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,4,3)],[0,3,4,5,6,7],351731712⟩

theorem verified8225_0929 : state8225_0929.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0929 (by kernel_check_true)

def state8225_0930 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,0,3)],[0,3,4,5,6,7],341901312⟩

theorem verified8225_0930 : state8225_0930.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0930 (by kernel_check_true)

def state8225_0931 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,5)],[0,3,4,5,6,7],305528832⟩

theorem verified8225_0931 : state8225_0931.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0931 (by kernel_check_true)

def state8225_0932 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,8,5)],[0,3,4,5,6,7],307494912⟩

theorem verified8225_0932 : state8225_0932.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0932 (by kernel_check_true)

def state8225_0933 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,7,5)],[0,3,4,5,6,7],309460992⟩

theorem verified8225_0933 : state8225_0933.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0933 (by kernel_check_true)

def state8225_0934 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,6,5)],[0,3,4,5,6,7],303562752⟩

theorem verified8225_0934 : state8225_0934.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0934 (by kernel_check_true)

def state8225_0935 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,4)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_0935 : state8225_0935.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0935 (by kernel_check_true)

def state8225_0936 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,6),(2,9,10)],[0,3,4,5,6,7],294961152⟩

theorem verified8225_0936 : state8225_0936.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0936 (by kernel_check_true)

def state8225_0937 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,2,4)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_0937 : state8225_0937.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0937 (by kernel_check_true)

def state8225_0938 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,5,9)],[0,3,4,5,6,7],284393472⟩

theorem verified8225_0938 : state8225_0938.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0938 (by kernel_check_true)

def state8225_0939 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,7,9)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_0939 : state8225_0939.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0939 (by kernel_check_true)

def state8225_0940 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,2)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_0940 : state8225_0940.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0940 (by kernel_check_true)

def state8225_0941 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,6)],[0,3,4,5,6,7],295206912⟩

theorem verified8225_0941 : state8225_0941.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0941 (by kernel_check_true)

def state8225_0942 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,8)],[0,3,4,5,6,7],291766272⟩

theorem verified8225_0942 : state8225_0942.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0942 (by kernel_check_true)

def state8225_0943 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,0)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_0943 : state8225_0943.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0943 (by kernel_check_true)

def state8225_0944 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,0,9)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_0944 : state8225_0944.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0944 (by kernel_check_true)

def state8225_0945 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,2,9)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_0945 : state8225_0945.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0945 (by kernel_check_true)

def state8225_0946 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,4,9)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_0946 : state8225_0946.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0946 (by kernel_check_true)

def state8225_0947 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,6,9)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_0947 : state8225_0947.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0947 (by kernel_check_true)

def state8225_0948 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,8,9)],[0,3,4,5,6,7],298156032⟩

theorem verified8225_0948 : state8225_0948.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0948 (by kernel_check_true)

def state8225_0949 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,7)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_0949 : state8225_0949.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0949 (by kernel_check_true)

def state8225_0950 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,6,4)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_0950 : state8225_0950.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0950 (by kernel_check_true)

def state8225_0951 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,8,4)],[0,3,4,5,6,7],296681472⟩

theorem verified8225_0951 : state8225_0951.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0951 (by kernel_check_true)

def state8225_0952 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,2,5)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_0952 : state8225_0952.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0952 (by kernel_check_true)

def state8225_0953 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,4,5)],[0,3,4,5,6,7],303562752⟩

theorem verified8225_0953 : state8225_0953.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0953 (by kernel_check_true)

def state8225_0954 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,4,2)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_0954 : state8225_0954.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0954 (by kernel_check_true)

def state8225_0955 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,5,2)],[0,3,4,5,6,7],280952832⟩

theorem verified8225_0955 : state8225_0955.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0955 (by kernel_check_true)

def state8225_0956 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,5,4)],[0,3,4,5,6,7],279969792⟩

theorem verified8225_0956 : state8225_0956.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0956 (by kernel_check_true)

def state8225_0957 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,5,6)],[0,3,4,5,6,7],282918912⟩

theorem verified8225_0957 : state8225_0957.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0957 (by kernel_check_true)

def state8225_0958 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,5,7)],[0,3,4,5,6,7],285868032⟩

theorem verified8225_0958 : state8225_0958.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0958 (by kernel_check_true)

def state8225_0959 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,5,8)],[0,3,4,5,6,7],279969792⟩

theorem verified8225_0959 : state8225_0959.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0959 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_0960 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,6,8)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_0960 : state8225_0960.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0960 (by kernel_check_true)

def state8225_0961 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,7,2)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_0961 : state8225_0961.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0961 (by kernel_check_true)

def state8225_0962 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,7,4)],[0,3,4,5,6,7],291766272⟩

theorem verified8225_0962 : state8225_0962.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0962 (by kernel_check_true)

def state8225_0963 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,7,6)],[0,3,4,5,6,7],295698432⟩

theorem verified8225_0963 : state8225_0963.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0963 (by kernel_check_true)

def state8225_0964 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,7,8)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_0964 : state8225_0964.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0964 (by kernel_check_true)

def state8225_0965 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,8,6)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_0965 : state8225_0965.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0965 (by kernel_check_true)

def state8225_0966 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,0,2)],[0,3,4,5,6,7],288817152⟩

theorem verified8225_0966 : state8225_0966.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0966 (by kernel_check_true)

def state8225_0967 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,0,4)],[0,3,4,5,6,7],287834112⟩

theorem verified8225_0967 : state8225_0967.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0967 (by kernel_check_true)

def state8225_0968 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,0,6)],[0,3,4,5,6,7],286851072⟩

theorem verified8225_0968 : state8225_0968.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0968 (by kernel_check_true)

def state8225_0969 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,0,8)],[0,3,4,5,6,7],287834112⟩

theorem verified8225_0969 : state8225_0969.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0969 (by kernel_check_true)

def state8225_0970 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,2,6)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_0970 : state8225_0970.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0970 (by kernel_check_true)

def state8225_0971 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,7),(2,1,3),(3,0,2),(4,1,5)],[0,5,6,7],903217152⟩

theorem verified8225_0971 : state8225_0971.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0971 (by kernel_check_true)

def state8225_0972 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,7),(2,1,3),(3,0,2),(4,1,9)],[0,5,6,7],850132992⟩

theorem verified8225_0972 : state8225_0972.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0972 (by kernel_check_true)

def state8225_0973 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,7),(2,1,3),(3,0,2),(4,1,3)],[0,5,6,7],844234752⟩

theorem verified8225_0973 : state8225_0973.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0973 (by kernel_check_true)

def state8225_0974 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,7),(2,1,3),(3,0,2),(4,1,2)],[0,5,6,7],847183872⟩

theorem verified8225_0974 : state8225_0974.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0974 (by kernel_check_true)

def state8225_0975 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,7),(2,1,3),(3,0,2),(4,1,4)],[0,5,6,7],844234752⟩

theorem verified8225_0975 : state8225_0975.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0975 (by kernel_check_true)

def state8225_0976 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,7),(2,1,3),(3,0,2),(4,1,6)],[0,5,6,7],844234752⟩

theorem verified8225_0976 : state8225_0976.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0976 (by kernel_check_true)

def state8225_0977 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,3),(3,0,2)],[0,4,5,6,7],675151872⟩

private def saved8225_0977 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0971 verified8225_0971 (
    PriceSearch.Saved.insert state8225_0972 verified8225_0972 (
    PriceSearch.Saved.insert state8225_0973 verified8225_0973 (
    PriceSearch.Saved.insert state8225_0974 verified8225_0974 (
    PriceSearch.Saved.insert state8225_0975 verified8225_0975 (
    PriceSearch.Saved.insert state8225_0976 verified8225_0976 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))

theorem verified8225_0977 : state8225_0977.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0977 state8225_0977 (by kernel_check_true)

def state8225_0978 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,1,3),(3,0,9)],[0,4,5,6,7],629440512⟩

theorem verified8225_0978 : state8225_0978.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0978 (by kernel_check_true)

def state8225_0979 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,3),(3,0,8)],[0,4,5,6,7],629932032⟩

theorem verified8225_0979 : state8225_0979.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0979 (by kernel_check_true)

def state8225_0980 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,3),(3,0,5)],[0,4,5,6,7],625016832⟩

theorem verified8225_0980 : state8225_0980.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0980 (by kernel_check_true)

def state8225_0981 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,3),(3,0,3)],[0,4,5,6,7],622067712⟩

theorem verified8225_0981 : state8225_0981.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0981 (by kernel_check_true)

def state8225_0982 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,3),(3,0,1)],[0,4,5,6,7],622067712⟩

theorem verified8225_0982 : state8225_0982.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0982 (by kernel_check_true)

def state8225_0983 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,3),(3,0,4)],[0,4,5,6,7],613220352⟩

theorem verified8225_0983 : state8225_0983.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0983 (by kernel_check_true)

def state8225_0984 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,3),(3,0,6)],[0,4,5,6,7],629932032⟩

theorem verified8225_0984 : state8225_0984.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0984 (by kernel_check_true)

def state8225_0985 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,3),(3,0,7)],[0,4,5,6,7],605356032⟩

theorem verified8225_0985 : state8225_0985.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0985 (by kernel_check_true)

def state8225_0986 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,1,3),(3,9,2)],[0,4,5,6,7],579305472⟩

theorem verified8225_0986 : state8225_0986.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0986 (by kernel_check_true)

def state8225_0987 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,3),(3,4,2)],[0,4,5,6,7],585695232⟩

theorem verified8225_0987 : state8225_0987.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0987 (by kernel_check_true)

def state8225_0988 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,1,9),(3,0,2)],[0,4,5,6,7],629440512⟩

theorem verified8225_0988 : state8225_0988.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0988 (by kernel_check_true)

def state8225_0989 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(2,1,9),(3,0,10)],[0,4,5,6,7],579796992⟩

theorem verified8225_0989 : state8225_0989.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0989 (by kernel_check_true)

def state8225_0990 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,1,9),(3,0,6)],[0,4,5,6,7],583237632⟩

theorem verified8225_0990 : state8225_0990.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0990 (by kernel_check_true)

def state8225_0991 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,0),(3,0,2)],[0,4,5,6,7],622067712⟩

theorem verified8225_0991 : state8225_0991.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0991 (by kernel_check_true)

def state8225_0992 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,2),(3,0,2)],[0,4,5,6,7],622067712⟩

theorem verified8225_0992 : state8225_0992.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0992 (by kernel_check_true)

def state8225_0993 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,4),(3,0,2)],[0,4,5,6,7],625016832⟩

theorem verified8225_0993 : state8225_0993.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0993 (by kernel_check_true)

def state8225_0994 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,5),(3,0,2)],[0,4,5,6,7],629932032⟩

theorem verified8225_0994 : state8225_0994.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0994 (by kernel_check_true)

def state8225_0995 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,6),(3,0,2)],[0,4,5,6,7],622067712⟩

theorem verified8225_0995 : state8225_0995.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0995 (by kernel_check_true)

def state8225_0996 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,7),(3,0,2)],[0,4,5,6,7],626982912⟩

theorem verified8225_0996 : state8225_0996.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0996 (by kernel_check_true)

def state8225_0997 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,1,8),(3,0,2)],[0,4,5,6,7],625016832⟩

theorem verified8225_0997 : state8225_0997.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0997 (by kernel_check_true)

def state8225_0998 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,3)],[0,3,4,5,6,7],458883072⟩

private def saved8225_0998 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0977 verified8225_0977 (
    PriceSearch.Saved.insert state8225_0978 verified8225_0978 (
    PriceSearch.Saved.insert state8225_0979 verified8225_0979 (
    PriceSearch.Saved.insert state8225_0980 verified8225_0980 (
    PriceSearch.Saved.insert state8225_0981 verified8225_0981 (
    PriceSearch.Saved.insert state8225_0982 verified8225_0982 (
    PriceSearch.Saved.insert state8225_0983 verified8225_0983 (
    PriceSearch.Saved.insert state8225_0984 verified8225_0984 (
    PriceSearch.Saved.insert state8225_0985 verified8225_0985 (
    PriceSearch.Saved.insert state8225_0986 verified8225_0986 (
    PriceSearch.Saved.insert state8225_0987 verified8225_0987 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))))

theorem verified8225_0998 : state8225_0998.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0998 state8225_0998 (by kernel_check_true)

def state8225_0999 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,1,9)],[0,3,4,5,6,7],407273472⟩

private def saved8225_0999 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0988 verified8225_0988 (
    PriceSearch.Saved.insert state8225_0989 verified8225_0989 (
    PriceSearch.Saved.insert state8225_0990 verified8225_0990 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))

theorem verified8225_0999 : state8225_0999.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0999 state8225_0999 (by kernel_check_true)

def state8225_1000 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,4)],[0,3,4,5,6,7],400883712⟩

private def saved8225_1000 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0993 verified8225_0993 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1000 : state8225_1000.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1000 state8225_1000 (by kernel_check_true)

def state8225_1001 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,8)],[0,3,4,5,6,7],404815872⟩

private def saved8225_1001 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0997 verified8225_0997 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1001 : state8225_1001.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1001 state8225_1001 (by kernel_check_true)

def state8225_1002 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,5)],[0,3,4,5,6,7],405798912⟩

private def saved8225_1002 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0994 verified8225_0994 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1002 : state8225_1002.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1002 state8225_1002 (by kernel_check_true)

def state8225_1003 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,2)],[0,3,4,5,6,7],400883712⟩

private def saved8225_1003 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0992 verified8225_0992 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1003 : state8225_1003.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1003 state8225_1003 (by kernel_check_true)

def state8225_1004 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,6)],[0,3,4,5,6,7],400883712⟩

private def saved8225_1004 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0995 verified8225_0995 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1004 : state8225_1004.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1004 state8225_1004 (by kernel_check_true)

def state8225_1005 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,7)],[0,3,4,5,6,7],403832832⟩

private def saved8225_1005 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0996 verified8225_0996 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1005 : state8225_1005.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1005 state8225_1005 (by kernel_check_true)

def state8225_1006 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,0)],[0,3,4,5,6,7],398917632⟩

private def saved8225_1006 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0991 verified8225_0991 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1006 : state8225_1006.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1006 state8225_1006 (by kernel_check_true)

def state8225_1007 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,3)],[0,3,4,5,6,7],356646912⟩

theorem verified8225_1007 : state8225_1007.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1007 (by kernel_check_true)

def state8225_1008 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,2,3)],[0,3,4,5,6,7],347799552⟩

theorem verified8225_1008 : state8225_1008.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1008 (by kernel_check_true)

def state8225_1009 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,5,3)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_1009 : state8225_1009.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1009 (by kernel_check_true)

def state8225_1010 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,7,3)],[0,3,4,5,6,7],345833472⟩

theorem verified8225_1010 : state8225_1010.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1010 (by kernel_check_true)

def state8225_1011 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,4,3)],[0,3,4,5,6,7],351731712⟩

theorem verified8225_1011 : state8225_1011.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1011 (by kernel_check_true)

def state8225_1012 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,6,3)],[0,3,4,5,6,7],353697792⟩

theorem verified8225_1012 : state8225_1012.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1012 (by kernel_check_true)

def state8225_1013 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,8,3)],[0,3,4,5,6,7],340918272⟩

theorem verified8225_1013 : state8225_1013.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1013 (by kernel_check_true)

def state8225_1014 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,0,3)],[0,3,4,5,6,7],342884352⟩

theorem verified8225_1014 : state8225_1014.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1014 (by kernel_check_true)

def state8225_1015 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,6,8)],[0,3,4,5,6,7],307494912⟩

theorem verified8225_1015 : state8225_1015.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1015 (by kernel_check_true)

def state8225_1016 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(2,9,10)],[0,3,4,5,6,7],292995072⟩

theorem verified8225_1016 : state8225_1016.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1016 (by kernel_check_true)

def state8225_1017 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,5,9)],[0,3,4,5,6,7],294223872⟩

theorem verified8225_1017 : state8225_1017.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1017 (by kernel_check_true)

def state8225_1018 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,7,9)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_1018 : state8225_1018.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1018 (by kernel_check_true)

def state8225_1019 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,2)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_1019 : state8225_1019.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1019 (by kernel_check_true)

def state8225_1020 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,4)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_1020 : state8225_1020.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1020 (by kernel_check_true)

def state8225_1021 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,6)],[0,3,4,5,6,7],289800192⟩

theorem verified8225_1021 : state8225_1021.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1021 (by kernel_check_true)

def state8225_1022 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,8)],[0,3,4,5,6,7],301596672⟩

theorem verified8225_1022 : state8225_1022.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1022 (by kernel_check_true)

def state8225_1023 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,0)],[0,3,4,5,6,7],288817152⟩

theorem verified8225_1023 : state8225_1023.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1023 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_1024 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,0,9)],[0,3,4,5,6,7],297172992⟩

theorem verified8225_1024 : state8225_1024.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1024 (by kernel_check_true)

def state8225_1025 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,2,9)],[0,3,4,5,6,7],291274752⟩

theorem verified8225_1025 : state8225_1025.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1025 (by kernel_check_true)

def state8225_1026 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,4,9)],[0,3,4,5,6,7],295206912⟩

theorem verified8225_1026 : state8225_1026.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1026 (by kernel_check_true)

def state8225_1027 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,6,9)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_1027 : state8225_1027.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1027 (by kernel_check_true)

def state8225_1028 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,8,9)],[0,3,4,5,6,7],284393472⟩

theorem verified8225_1028 : state8225_1028.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1028 (by kernel_check_true)

def state8225_1029 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,5)],[0,3,4,5,6,7],291766272⟩

theorem verified8225_1029 : state8225_1029.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1029 (by kernel_check_true)

def state8225_1030 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,7)],[0,3,4,5,6,7],295206912⟩

theorem verified8225_1030 : state8225_1030.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1030 (by kernel_check_true)

def state8225_1031 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,0,8)],[0,3,4,5,6,7],304545792⟩

theorem verified8225_1031 : state8225_1031.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1031 (by kernel_check_true)

def state8225_1032 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,2,4)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_1032 : state8225_1032.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1032 (by kernel_check_true)

def state8225_1033 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,4,2)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_1033 : state8225_1033.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1033 (by kernel_check_true)

def state8225_1034 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,5,2)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_1034 : state8225_1034.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1034 (by kernel_check_true)

def state8225_1035 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,5,4)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_1035 : state8225_1035.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1035 (by kernel_check_true)

def state8225_1036 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,5,6)],[0,3,4,5,6,7],288817152⟩

theorem verified8225_1036 : state8225_1036.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1036 (by kernel_check_true)

def state8225_1037 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,5,7)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_1037 : state8225_1037.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1037 (by kernel_check_true)

def state8225_1038 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,5,8)],[0,3,4,5,6,7],301596672⟩

theorem verified8225_1038 : state8225_1038.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1038 (by kernel_check_true)

def state8225_1039 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,7,2)],[0,3,4,5,6,7],291766272⟩

theorem verified8225_1039 : state8225_1039.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1039 (by kernel_check_true)

def state8225_1040 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,7,4)],[0,3,4,5,6,7],284884992⟩

theorem verified8225_1040 : state8225_1040.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1040 (by kernel_check_true)

def state8225_1041 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,7,5)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_1041 : state8225_1041.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1041 (by kernel_check_true)

def state8225_1042 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,7,6)],[0,3,4,5,6,7],284884992⟩

theorem verified8225_1042 : state8225_1042.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1042 (by kernel_check_true)

def state8225_1043 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,7,8)],[0,3,4,5,6,7],295698432⟩

theorem verified8225_1043 : state8225_1043.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1043 (by kernel_check_true)

def state8225_1044 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,8,6)],[0,3,4,5,6,7],283901952⟩

theorem verified8225_1044 : state8225_1044.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1044 (by kernel_check_true)

def state8225_1045 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,0,2)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_1045 : state8225_1045.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1045 (by kernel_check_true)

def state8225_1046 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,0,4)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_1046 : state8225_1046.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1046 (by kernel_check_true)

def state8225_1047 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,0,6)],[0,3,4,5,6,7],291766272⟩

theorem verified8225_1047 : state8225_1047.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1047 (by kernel_check_true)

def state8225_1048 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,2,6)],[0,3,4,5,6,7],284884992⟩

theorem verified8225_1048 : state8225_1048.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1048 (by kernel_check_true)

def state8225_1049 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,2,8)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_1049 : state8225_1049.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1049 (by kernel_check_true)

def state8225_1050 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,4,6)],[0,3,4,5,6,7],289800192⟩

theorem verified8225_1050 : state8225_1050.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1050 (by kernel_check_true)

def state8225_1051 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,4,8)],[0,3,4,5,6,7],301596672⟩

theorem verified8225_1051 : state8225_1051.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1051 (by kernel_check_true)

def state8225_1052 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,6,2)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_1052 : state8225_1052.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1052 (by kernel_check_true)

def state8225_1053 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,6,4)],[0,3,4,5,6,7],291766272⟩

theorem verified8225_1053 : state8225_1053.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1053 (by kernel_check_true)

def state8225_1054 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,8,2)],[0,3,4,5,6,7],280952832⟩

theorem verified8225_1054 : state8225_1054.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1054 (by kernel_check_true)

def state8225_1055 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,8),(2,1,3),(3,0,2),(4,1,5)],[0,5,6,7],897318912⟩

theorem verified8225_1055 : state8225_1055.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1055 (by kernel_check_true)

def state8225_1056 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(2,1,3),(3,0,2),(4,1,9)],[0,5,6,7],840794112⟩

theorem verified8225_1056 : state8225_1056.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1056 (by kernel_check_true)

def state8225_1057 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,8),(2,1,3),(3,0,2),(4,1,3)],[0,5,6,7],834404352⟩

theorem verified8225_1057 : state8225_1057.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1057 (by kernel_check_true)

def state8225_1058 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,3),(3,0,2)],[0,4,5,6,7],682033152⟩

private def saved8225_1058 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1055 verified8225_1055 (
    PriceSearch.Saved.insert state8225_1056 verified8225_1056 (
    PriceSearch.Saved.insert state8225_1057 verified8225_1057 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))

theorem verified8225_1058 : state8225_1058.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1058 state8225_1058 (by kernel_check_true)

def state8225_1059 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,1,3),(3,0,9)],[0,4,5,6,7],638779392⟩

theorem verified8225_1059 : state8225_1059.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1059 (by kernel_check_true)

def state8225_1060 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,3),(3,0,7)],[0,4,5,6,7],629932032⟩

theorem verified8225_1060 : state8225_1060.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1060 (by kernel_check_true)

def state8225_1061 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,3),(3,0,1)],[0,4,5,6,7],637796352⟩

theorem verified8225_1061 : state8225_1061.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1061 (by kernel_check_true)

def state8225_1062 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,3),(3,0,3)],[0,4,5,6,7],633864192⟩

theorem verified8225_1062 : state8225_1062.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1062 (by kernel_check_true)

def state8225_1063 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,3),(3,0,5)],[0,4,5,6,7],629932032⟩

theorem verified8225_1063 : state8225_1063.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1063 (by kernel_check_true)

def state8225_1064 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,3),(3,0,8)],[0,4,5,6,7],624033792⟩

theorem verified8225_1064 : state8225_1064.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1064 (by kernel_check_true)

def state8225_1065 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,3),(3,0,6)],[0,4,5,6,7],643694592⟩

theorem verified8225_1065 : state8225_1065.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1065 (by kernel_check_true)

def state8225_1066 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,3),(3,0,4)],[0,4,5,6,7],620101632⟩

theorem verified8225_1066 : state8225_1066.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1066 (by kernel_check_true)

def state8225_1067 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,1,3),(3,9,2)],[0,4,5,6,7],583237632⟩

theorem verified8225_1067 : state8225_1067.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1067 (by kernel_check_true)

def state8225_1068 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,3),(3,4,2)],[0,4,5,6,7],590610432⟩

theorem verified8225_1068 : state8225_1068.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1068 (by kernel_check_true)

def state8225_1069 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,3),(3,6,2)],[0,4,5,6,7],567017472⟩

theorem verified8225_1069 : state8225_1069.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1069 (by kernel_check_true)

def state8225_1070 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,1,9),(3,0,2)],[0,4,5,6,7],638779392⟩

theorem verified8225_1070 : state8225_1070.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1070 (by kernel_check_true)

def state8225_1071 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,1,9),(3,0,1)],[0,4,5,6,7],591101952⟩

theorem verified8225_1071 : state8225_1071.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1071 (by kernel_check_true)

def state8225_1072 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,1,9),(3,0,6)],[0,4,5,6,7],598376448⟩

theorem verified8225_1072 : state8225_1072.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1072 (by kernel_check_true)

def state8225_1073 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(2,1,9),(3,0,10)],[0,4,5,6,7],590856192⟩

theorem verified8225_1073 : state8225_1073.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1073 (by kernel_check_true)

def state8225_1074 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,0),(3,0,2)],[0,4,5,6,7],637796352⟩

theorem verified8225_1074 : state8225_1074.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1074 (by kernel_check_true)

def state8225_1075 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,2),(3,0,2)],[0,4,5,6,7],633864192⟩

theorem verified8225_1075 : state8225_1075.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1075 (by kernel_check_true)

def state8225_1076 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,4),(3,0,2)],[0,4,5,6,7],636813312⟩

theorem verified8225_1076 : state8225_1076.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1076 (by kernel_check_true)

def state8225_1077 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,5),(3,0,2)],[0,4,5,6,7],640745472⟩

theorem verified8225_1077 : state8225_1077.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1077 (by kernel_check_true)

def state8225_1078 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,1,5),(3,0,9)],[0,4,5,6,7],594444288⟩

theorem verified8225_1078 : state8225_1078.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1078 (by kernel_check_true)

def state8225_1079 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,6),(3,0,2)],[0,4,5,6,7],629932032⟩

theorem verified8225_1079 : state8225_1079.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1079 (by kernel_check_true)

def state8225_1080 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,7),(3,0,2)],[0,4,5,6,7],643694592⟩

theorem verified8225_1080 : state8225_1080.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1080 (by kernel_check_true)

def state8225_1081 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,1,7),(3,0,9)],[0,4,5,6,7],598376448⟩

theorem verified8225_1081 : state8225_1081.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1081 (by kernel_check_true)

def state8225_1082 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,8),(3,0,2)],[0,4,5,6,7],626982912⟩

theorem verified8225_1082 : state8225_1082.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1082 (by kernel_check_true)

def state8225_1083 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,0)],[0,3,4,5,6,7],413663232⟩

private def saved8225_1083 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1074 verified8225_1074 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1083 : state8225_1083.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1083 state8225_1083 (by kernel_check_true)

def state8225_1084 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,7)],[0,3,4,5,6,7],419561472⟩

private def saved8225_1084 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1080 verified8225_1080 (
    PriceSearch.Saved.insert state8225_1081 verified8225_1081 (
    PriceSearch.Saved.empty ledger8225 ranks8225))

theorem verified8225_1084 : state8225_1084.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1084 state8225_1084 (by kernel_check_true)

def state8225_1085 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,3)],[0,3,4,5,6,7],461832192⟩

private def saved8225_1085 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1058 verified8225_1058 (
    PriceSearch.Saved.insert state8225_1059 verified8225_1059 (
    PriceSearch.Saved.insert state8225_1060 verified8225_1060 (
    PriceSearch.Saved.insert state8225_1061 verified8225_1061 (
    PriceSearch.Saved.insert state8225_1062 verified8225_1062 (
    PriceSearch.Saved.insert state8225_1063 verified8225_1063 (
    PriceSearch.Saved.insert state8225_1064 verified8225_1064 (
    PriceSearch.Saved.insert state8225_1065 verified8225_1065 (
    PriceSearch.Saved.insert state8225_1066 verified8225_1066 (
    PriceSearch.Saved.insert state8225_1067 verified8225_1067 (
    PriceSearch.Saved.insert state8225_1068 verified8225_1068 (
    PriceSearch.Saved.insert state8225_1069 verified8225_1069 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))))))))

theorem verified8225_1085 : state8225_1085.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1085 state8225_1085 (by kernel_check_true)

def state8225_1086 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,4)],[0,3,4,5,6,7],412680192⟩

private def saved8225_1086 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1076 verified8225_1076 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1086 : state8225_1086.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1086 state8225_1086 (by kernel_check_true)

def state8225_1087 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,2)],[0,3,4,5,6,7],409731072⟩

private def saved8225_1087 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1075 verified8225_1075 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1087 : state8225_1087.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1087 state8225_1087 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_1088 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,5)],[0,3,4,5,6,7],415629312⟩

private def saved8225_1088 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1077 verified8225_1077 (
    PriceSearch.Saved.insert state8225_1078 verified8225_1078 (
    PriceSearch.Saved.empty ledger8225 ranks8225))

theorem verified8225_1088 : state8225_1088.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1088 state8225_1088 (by kernel_check_true)

def state8225_1089 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,1,9)],[0,3,4,5,6,7],414646272⟩

private def saved8225_1089 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1070 verified8225_1070 (
    PriceSearch.Saved.insert state8225_1071 verified8225_1071 (
    PriceSearch.Saved.insert state8225_1072 verified8225_1072 (
    PriceSearch.Saved.insert state8225_1073 verified8225_1073 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))

theorem verified8225_1089 : state8225_1089.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1089 state8225_1089 (by kernel_check_true)

def state8225_1090 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,6)],[0,3,4,5,6,7],405798912⟩

private def saved8225_1090 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1079 verified8225_1079 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1090 : state8225_1090.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1090 state8225_1090 (by kernel_check_true)

def state8225_1091 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,8)],[0,3,4,5,6,7],403832832⟩

private def saved8225_1091 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1082 verified8225_1082 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1091 : state8225_1091.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1091 state8225_1091 (by kernel_check_true)

def state8225_1092 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,3)],[0,3,4,5,6,7],357629952⟩

theorem verified8225_1092 : state8225_1092.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1092 (by kernel_check_true)

def state8225_1093 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,5,3)],[0,3,4,5,6,7],353697792⟩

theorem verified8225_1093 : state8225_1093.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1093 (by kernel_check_true)

def state8225_1094 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,2,3)],[0,3,4,5,6,7],348782592⟩

theorem verified8225_1094 : state8225_1094.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1094 (by kernel_check_true)

def state8225_1095 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,6,3)],[0,3,4,5,6,7],352714752⟩

theorem verified8225_1095 : state8225_1095.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1095 (by kernel_check_true)

def state8225_1096 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,8,3)],[0,3,4,5,6,7],347799552⟩

theorem verified8225_1096 : state8225_1096.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1096 (by kernel_check_true)

def state8225_1097 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,7,3)],[0,3,4,5,6,7],340918272⟩

theorem verified8225_1097 : state8225_1097.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1097 (by kernel_check_true)

def state8225_1098 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,4,3)],[0,3,4,5,6,7],351731712⟩

theorem verified8225_1098 : state8225_1098.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1098 (by kernel_check_true)

def state8225_1099 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,0,3)],[0,3,4,5,6,7],341901312⟩

theorem verified8225_1099 : state8225_1099.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1099 (by kernel_check_true)

def state8225_1100 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,7)],[0,3,4,5,6,7],305528832⟩

theorem verified8225_1100 : state8225_1100.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1100 (by kernel_check_true)

def state8225_1101 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,6,7)],[0,3,4,5,6,7],307494912⟩

theorem verified8225_1101 : state8225_1101.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1101 (by kernel_check_true)

def state8225_1102 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,5,7)],[0,3,4,5,6,7],309460992⟩

theorem verified8225_1102 : state8225_1102.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1102 (by kernel_check_true)

def state8225_1103 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,8,7)],[0,3,4,5,6,7],303562752⟩

theorem verified8225_1103 : state8225_1103.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1103 (by kernel_check_true)

def state8225_1104 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,4)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_1104 : state8225_1104.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1104 (by kernel_check_true)

def state8225_1105 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(2,9,10)],[0,3,4,5,6,7],294961152⟩

theorem verified8225_1105 : state8225_1105.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1105 (by kernel_check_true)

def state8225_1106 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,2,4)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_1106 : state8225_1106.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1106 (by kernel_check_true)

def state8225_1107 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,5,9)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_1107 : state8225_1107.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1107 (by kernel_check_true)

def state8225_1108 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,7,9)],[0,3,4,5,6,7],284393472⟩

theorem verified8225_1108 : state8225_1108.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1108 (by kernel_check_true)

def state8225_1109 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,2)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_1109 : state8225_1109.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1109 (by kernel_check_true)

def state8225_1110 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,6)],[0,3,4,5,6,7],291766272⟩

theorem verified8225_1110 : state8225_1110.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1110 (by kernel_check_true)

def state8225_1111 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,8)],[0,3,4,5,6,7],295206912⟩

theorem verified8225_1111 : state8225_1111.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1111 (by kernel_check_true)

def state8225_1112 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,0)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_1112 : state8225_1112.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1112 (by kernel_check_true)

def state8225_1113 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,0,9)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_1113 : state8225_1113.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1113 (by kernel_check_true)

def state8225_1114 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,2,9)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_1114 : state8225_1114.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1114 (by kernel_check_true)

def state8225_1115 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,4,9)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_1115 : state8225_1115.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1115 (by kernel_check_true)

def state8225_1116 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,6,9)],[0,3,4,5,6,7],298156032⟩

theorem verified8225_1116 : state8225_1116.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1116 (by kernel_check_true)

def state8225_1117 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,8,9)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_1117 : state8225_1117.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1117 (by kernel_check_true)

def state8225_1118 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,5)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_1118 : state8225_1118.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1118 (by kernel_check_true)

def state8225_1119 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,6,4)],[0,3,4,5,6,7],296681472⟩

theorem verified8225_1119 : state8225_1119.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1119 (by kernel_check_true)

def state8225_1120 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,8,4)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_1120 : state8225_1120.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1120 (by kernel_check_true)

def state8225_1121 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,2,7)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_1121 : state8225_1121.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1121 (by kernel_check_true)

def state8225_1122 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,4,7)],[0,3,4,5,6,7],303562752⟩

theorem verified8225_1122 : state8225_1122.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1122 (by kernel_check_true)

def state8225_1123 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,4,2)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_1123 : state8225_1123.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1123 (by kernel_check_true)

def state8225_1124 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,5,2)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_1124 : state8225_1124.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1124 (by kernel_check_true)

def state8225_1125 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,5,4)],[0,3,4,5,6,7],291766272⟩

theorem verified8225_1125 : state8225_1125.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1125 (by kernel_check_true)

def state8225_1126 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,5,6)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_1126 : state8225_1126.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1126 (by kernel_check_true)

def state8225_1127 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,5,8)],[0,3,4,5,6,7],295698432⟩

theorem verified8225_1127 : state8225_1127.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1127 (by kernel_check_true)

def state8225_1128 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,6,8)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_1128 : state8225_1128.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1128 (by kernel_check_true)

def state8225_1129 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,7,2)],[0,3,4,5,6,7],280952832⟩

theorem verified8225_1129 : state8225_1129.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1129 (by kernel_check_true)

def state8225_1130 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,7,4)],[0,3,4,5,6,7],279969792⟩

theorem verified8225_1130 : state8225_1130.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1130 (by kernel_check_true)

def state8225_1131 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,7,5)],[0,3,4,5,6,7],285868032⟩

theorem verified8225_1131 : state8225_1131.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1131 (by kernel_check_true)

def state8225_1132 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,7,6)],[0,3,4,5,6,7],279969792⟩

theorem verified8225_1132 : state8225_1132.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1132 (by kernel_check_true)

def state8225_1133 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,7,8)],[0,3,4,5,6,7],282918912⟩

theorem verified8225_1133 : state8225_1133.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1133 (by kernel_check_true)

def state8225_1134 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,8,6)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_1134 : state8225_1134.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1134 (by kernel_check_true)

def state8225_1135 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,0,2)],[0,3,4,5,6,7],288817152⟩

theorem verified8225_1135 : state8225_1135.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1135 (by kernel_check_true)

def state8225_1136 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,0,4)],[0,3,4,5,6,7],287834112⟩

theorem verified8225_1136 : state8225_1136.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1136 (by kernel_check_true)

def state8225_1137 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,0,6)],[0,3,4,5,6,7],287834112⟩

theorem verified8225_1137 : state8225_1137.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1137 (by kernel_check_true)

def state8225_1138 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,0,8)],[0,3,4,5,6,7],286851072⟩

theorem verified8225_1138 : state8225_1138.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1138 (by kernel_check_true)

def state8225_1139 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,2,6)],[0,3,4,5,6,7],288817152⟩

theorem verified8225_1139 : state8225_1139.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1139 (by kernel_check_true)

def state8225_1140 : PriceSearch.SearchPosition := ⟨5,10,[(1,9,4),(2,1,3),(3,0,2)],[0,4,5,6,7],635338752⟩

theorem verified8225_1140 : state8225_1140.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1140 (by kernel_check_true)

def state8225_1141 : PriceSearch.SearchPosition := ⟨5,11,[(1,9,4),(2,1,3),(3,0,10)],[0,4,5,6,7],584957952⟩

theorem verified8225_1141 : state8225_1141.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1141 (by kernel_check_true)

def state8225_1142 : PriceSearch.SearchPosition := ⟨5,10,[(1,9,4),(2,1,3),(3,0,1)],[0,4,5,6,7],582746112⟩

theorem verified8225_1142 : state8225_1142.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1142 (by kernel_check_true)

def state8225_1143 : PriceSearch.SearchPosition := ⟨5,10,[(1,9,4),(2,1,3),(3,0,9)],[0,4,5,6,7],587169792⟩

theorem verified8225_1143 : state8225_1143.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1143 (by kernel_check_true)

def state8225_1144 : PriceSearch.SearchPosition := ⟨5,10,[(1,9,4),(2,1,3),(3,0,6)],[0,4,5,6,7],583237632⟩

theorem verified8225_1144 : state8225_1144.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1144 (by kernel_check_true)

def state8225_1145 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,1,3)],[0,3,4,5,6,7],415629312⟩

private def saved8225_1145 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1140 verified8225_1140 (
    PriceSearch.Saved.insert state8225_1141 verified8225_1141 (
    PriceSearch.Saved.insert state8225_1142 verified8225_1142 (
    PriceSearch.Saved.insert state8225_1143 verified8225_1143 (
    PriceSearch.Saved.insert state8225_1144 verified8225_1144 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))

theorem verified8225_1145 : state8225_1145.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1145 state8225_1145 (by kernel_check_true)

def state8225_1146 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,1,4)],[0,3,4,5,6,7],359104512⟩

theorem verified8225_1146 : state8225_1146.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1146 (by kernel_check_true)

def state8225_1147 : PriceSearch.SearchPosition := ⟨6,11,[(1,9,4),(2,1,10)],[0,3,4,5,6,7],361316352⟩

theorem verified8225_1147 : state8225_1147.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1147 (by kernel_check_true)

def state8225_1148 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,1,0)],[0,3,4,5,6,7],359104512⟩

theorem verified8225_1148 : state8225_1148.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1148 (by kernel_check_true)

def state8225_1149 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,1,5)],[0,3,4,5,6,7],357629952⟩

theorem verified8225_1149 : state8225_1149.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1149 (by kernel_check_true)

def state8225_1150 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,1,7)],[0,3,4,5,6,7],357629952⟩

theorem verified8225_1150 : state8225_1150.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1150 (by kernel_check_true)

def state8225_1151 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,1,9)],[0,3,4,5,6,7],357629952⟩

theorem verified8225_1151 : state8225_1151.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1151 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_1152 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,1,2)],[0,3,4,5,6,7],354189312⟩

theorem verified8225_1152 : state8225_1152.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1152 (by kernel_check_true)

def state8225_1153 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,1,6)],[0,3,4,5,6,7],356646912⟩

theorem verified8225_1153 : state8225_1153.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1153 (by kernel_check_true)

def state8225_1154 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,1,8)],[0,3,4,5,6,7],356646912⟩

theorem verified8225_1154 : state8225_1154.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1154 (by kernel_check_true)

def state8225_1155 : PriceSearch.SearchPosition := ⟨6,11,[(1,9,4),(2,10,3)],[0,3,4,5,6,7],321011712⟩

theorem verified8225_1155 : state8225_1155.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1155 (by kernel_check_true)

def state8225_1156 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,9,3)],[0,3,4,5,6,7],314376192⟩

theorem verified8225_1156 : state8225_1156.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1156 (by kernel_check_true)

def state8225_1157 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,4,3)],[0,3,4,5,6,7],319291392⟩

theorem verified8225_1157 : state8225_1157.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1157 (by kernel_check_true)

def state8225_1158 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,7,3)],[0,3,4,5,6,7],316342272⟩

theorem verified8225_1158 : state8225_1158.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1158 (by kernel_check_true)

def state8225_1159 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,5,3)],[0,3,4,5,6,7],316342272⟩

theorem verified8225_1159 : state8225_1159.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1159 (by kernel_check_true)

def state8225_1160 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,6,3)],[0,3,4,5,6,7],313884672⟩

theorem verified8225_1160 : state8225_1160.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1160 (by kernel_check_true)

def state8225_1161 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,8,3)],[0,3,4,5,6,7],313884672⟩

theorem verified8225_1161 : state8225_1161.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1161 (by kernel_check_true)

def state8225_1162 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,2,3)],[0,3,4,5,6,7],307003392⟩

theorem verified8225_1162 : state8225_1162.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1162 (by kernel_check_true)

def state8225_1163 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,0,3)],[0,3,4,5,6,7],309952512⟩

theorem verified8225_1163 : state8225_1163.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1163 (by kernel_check_true)

def state8225_1164 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,4,2)],[0,3,4,5,6,7],263258112⟩

theorem verified8225_1164 : state8225_1164.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1164 (by kernel_check_true)

def state8225_1165 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(2,5,9)],[0,3,4,5,6,7],259817472⟩

theorem verified8225_1165 : state8225_1165.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1165 (by kernel_check_true)

def state8225_1166 : PriceSearch.SearchPosition := ⟨5,9,[(1,2,4),(2,1,3),(3,0,2)],[0,4,5,6,7],645660672⟩

theorem verified8225_1166 : state8225_1166.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1166 (by kernel_check_true)

def state8225_1167 : PriceSearch.SearchPosition := ⟨5,10,[(1,2,4),(2,1,3),(3,0,9)],[0,4,5,6,7],593068032⟩

theorem verified8225_1167 : state8225_1167.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1167 (by kernel_check_true)

def state8225_1168 : PriceSearch.SearchPosition := ⟨5,9,[(1,2,4),(2,1,3),(3,0,8)],[0,4,5,6,7],590610432⟩

theorem verified8225_1168 : state8225_1168.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1168 (by kernel_check_true)

def state8225_1169 : PriceSearch.SearchPosition := ⟨5,9,[(1,2,4),(2,1,3),(3,0,6)],[0,4,5,6,7],590610432⟩

theorem verified8225_1169 : state8225_1169.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1169 (by kernel_check_true)

def state8225_1170 : PriceSearch.SearchPosition := ⟨5,9,[(1,2,4),(2,1,3),(3,0,1)],[0,4,5,6,7],587661312⟩

theorem verified8225_1170 : state8225_1170.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1170 (by kernel_check_true)

def state8225_1171 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,4),(2,1,3)],[0,3,4,5,6,7],407764992⟩

private def saved8225_1171 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1166 verified8225_1166 (
    PriceSearch.Saved.insert state8225_1167 verified8225_1167 (
    PriceSearch.Saved.insert state8225_1168 verified8225_1168 (
    PriceSearch.Saved.insert state8225_1169 verified8225_1169 (
    PriceSearch.Saved.insert state8225_1170 verified8225_1170 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))

theorem verified8225_1171 : state8225_1171.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1171 state8225_1171 (by kernel_check_true)

def state8225_1172 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,4),(2,1,5)],[0,3,4,5,6,7],354680832⟩

theorem verified8225_1172 : state8225_1172.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1172 (by kernel_check_true)

def state8225_1173 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,4),(2,1,7)],[0,3,4,5,6,7],354680832⟩

theorem verified8225_1173 : state8225_1173.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1173 (by kernel_check_true)

def state8225_1174 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,4),(2,1,0)],[0,3,4,5,6,7],356646912⟩

theorem verified8225_1174 : state8225_1174.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1174 (by kernel_check_true)

def state8225_1175 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,4),(2,1,4)],[0,3,4,5,6,7],355663872⟩

theorem verified8225_1175 : state8225_1175.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1175 (by kernel_check_true)

def state8225_1176 : PriceSearch.SearchPosition := ⟨6,10,[(1,2,4),(2,1,9)],[0,3,4,5,6,7],356646912⟩

theorem verified8225_1176 : state8225_1176.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1176 (by kernel_check_true)

def state8225_1177 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,4),(2,1,6)],[0,3,4,5,6,7],353697792⟩

theorem verified8225_1177 : state8225_1177.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1177 (by kernel_check_true)

def state8225_1178 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,4),(2,1,8)],[0,3,4,5,6,7],353697792⟩

theorem verified8225_1178 : state8225_1178.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1178 (by kernel_check_true)

def state8225_1179 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,4),(2,1,2)],[0,3,4,5,6,7],345833472⟩

theorem verified8225_1179 : state8225_1179.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1179 (by kernel_check_true)

def state8225_1180 : PriceSearch.SearchPosition := ⟨5,9,[(1,6,4),(2,1,3),(3,0,2)],[0,4,5,6,7],625999872⟩

theorem verified8225_1180 : state8225_1180.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1180 (by kernel_check_true)

def state8225_1181 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,4),(2,1,3)],[0,3,4,5,6,7],407764992⟩

private def saved8225_1181 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1180 verified8225_1180 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1181 : state8225_1181.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1181 state8225_1181 (by kernel_check_true)

def state8225_1182 : PriceSearch.SearchPosition := ⟨6,10,[(1,6,4),(2,1,9)],[0,3,4,5,6,7],354189312⟩

theorem verified8225_1182 : state8225_1182.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1182 (by kernel_check_true)

def state8225_1183 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,4),(2,1,4)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_1183 : state8225_1183.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1183 (by kernel_check_true)

def state8225_1184 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,4),(2,1,7)],[0,3,4,5,6,7],354680832⟩

theorem verified8225_1184 : state8225_1184.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1184 (by kernel_check_true)

def state8225_1185 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,4),(2,1,0)],[0,3,4,5,6,7],349765632⟩

theorem verified8225_1185 : state8225_1185.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1185 (by kernel_check_true)

def state8225_1186 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,4),(2,1,2)],[0,3,4,5,6,7],348782592⟩

theorem verified8225_1186 : state8225_1186.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1186 (by kernel_check_true)

def state8225_1187 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,4),(2,1,5)],[0,3,4,5,6,7],340918272⟩

theorem verified8225_1187 : state8225_1187.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1187 (by kernel_check_true)

def state8225_1188 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,4),(2,1,6)],[0,3,4,5,6,7],345833472⟩

theorem verified8225_1188 : state8225_1188.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1188 (by kernel_check_true)

def state8225_1189 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,4),(2,1,8)],[0,3,4,5,6,7],349765632⟩

theorem verified8225_1189 : state8225_1189.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1189 (by kernel_check_true)

def state8225_1190 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,4),(2,5,3)],[0,3,4,5,6,7],312410112⟩

theorem verified8225_1190 : state8225_1190.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1190 (by kernel_check_true)

def state8225_1191 : PriceSearch.SearchPosition := ⟨6,10,[(1,6,4),(2,9,3)],[0,3,4,5,6,7],316342272⟩

theorem verified8225_1191 : state8225_1191.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1191 (by kernel_check_true)

def state8225_1192 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,4),(2,4,3)],[0,3,4,5,6,7],313393152⟩

theorem verified8225_1192 : state8225_1192.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1192 (by kernel_check_true)

def state8225_1193 : PriceSearch.SearchPosition := ⟨5,9,[(1,8,4),(2,1,3),(3,0,2)],[0,4,5,6,7],625999872⟩

theorem verified8225_1193 : state8225_1193.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1193 (by kernel_check_true)

def state8225_1194 : PriceSearch.SearchPosition := ⟨5,10,[(1,8,4),(2,1,3),(3,0,9)],[0,4,5,6,7],576356352⟩

theorem verified8225_1194 : state8225_1194.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1194 (by kernel_check_true)

def state8225_1195 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,4),(2,1,3)],[0,3,4,5,6,7],407764992⟩

private def saved8225_1195 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1193 verified8225_1193 (
    PriceSearch.Saved.insert state8225_1194 verified8225_1194 (
    PriceSearch.Saved.empty ledger8225 ranks8225))

theorem verified8225_1195 : state8225_1195.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1195 state8225_1195 (by kernel_check_true)

def state8225_1196 : PriceSearch.SearchPosition := ⟨6,10,[(1,8,4),(2,1,9)],[0,3,4,5,6,7],354189312⟩

theorem verified8225_1196 : state8225_1196.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1196 (by kernel_check_true)

def state8225_1197 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,4),(2,1,4)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_1197 : state8225_1197.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1197 (by kernel_check_true)

def state8225_1198 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,4),(2,1,5)],[0,3,4,5,6,7],354680832⟩

theorem verified8225_1198 : state8225_1198.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1198 (by kernel_check_true)

def state8225_1199 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,4),(2,1,0)],[0,3,4,5,6,7],349765632⟩

theorem verified8225_1199 : state8225_1199.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1199 (by kernel_check_true)

def state8225_1200 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,4),(2,1,2)],[0,3,4,5,6,7],348782592⟩

theorem verified8225_1200 : state8225_1200.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1200 (by kernel_check_true)

def state8225_1201 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,4),(2,1,6)],[0,3,4,5,6,7],349765632⟩

theorem verified8225_1201 : state8225_1201.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1201 (by kernel_check_true)

def state8225_1202 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,4),(2,1,7)],[0,3,4,5,6,7],340918272⟩

theorem verified8225_1202 : state8225_1202.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1202 (by kernel_check_true)

def state8225_1203 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,4),(2,1,8)],[0,3,4,5,6,7],345833472⟩

theorem verified8225_1203 : state8225_1203.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1203 (by kernel_check_true)

def state8225_1204 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,4),(2,7,3)],[0,3,4,5,6,7],312410112⟩

theorem verified8225_1204 : state8225_1204.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1204 (by kernel_check_true)

def state8225_1205 : PriceSearch.SearchPosition := ⟨6,10,[(1,8,4),(2,9,3)],[0,3,4,5,6,7],316342272⟩

theorem verified8225_1205 : state8225_1205.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1205 (by kernel_check_true)

def state8225_1206 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,4),(2,4,3)],[0,3,4,5,6,7],313393152⟩

theorem verified8225_1206 : state8225_1206.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1206 (by kernel_check_true)

def state8225_1207 : PriceSearch.SearchPosition := ⟨5,9,[(1,3,4),(2,1,3),(3,0,2)],[0,4,5,6,7],627965952⟩

theorem verified8225_1207 : state8225_1207.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1207 (by kernel_check_true)

def state8225_1208 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,4),(2,1,3)],[0,3,4,5,6,7],407764992⟩

private def saved8225_1208 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1207 verified8225_1207 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1208 : state8225_1208.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1208 state8225_1208 (by kernel_check_true)

def state8225_1209 : PriceSearch.SearchPosition := ⟨6,10,[(1,3,4),(2,1,9)],[0,3,4,5,6,7],357138432⟩

theorem verified8225_1209 : state8225_1209.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1209 (by kernel_check_true)

def state8225_1210 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,4),(2,1,0)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_1210 : state8225_1210.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1210 (by kernel_check_true)

def state8225_1211 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,4),(2,1,2)],[0,3,4,5,6,7],346816512⟩

theorem verified8225_1211 : state8225_1211.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1211 (by kernel_check_true)

def state8225_1212 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,4),(2,1,4)],[0,3,4,5,6,7],347799552⟩

theorem verified8225_1212 : state8225_1212.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1212 (by kernel_check_true)

def state8225_1213 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,4),(2,1,5)],[0,3,4,5,6,7],351731712⟩

theorem verified8225_1213 : state8225_1213.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1213 (by kernel_check_true)

def state8225_1214 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,4),(2,1,6)],[0,3,4,5,6,7],351731712⟩

theorem verified8225_1214 : state8225_1214.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1214 (by kernel_check_true)

def state8225_1215 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,4),(2,1,7)],[0,3,4,5,6,7],351731712⟩

theorem verified8225_1215 : state8225_1215.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1215 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_1216 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,4),(2,1,8)],[0,3,4,5,6,7],351731712⟩

theorem verified8225_1216 : state8225_1216.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1216 (by kernel_check_true)

def state8225_1217 : PriceSearch.SearchPosition := ⟨5,9,[(1,5,4),(2,1,3),(3,0,2)],[0,4,5,6,7],627965952⟩

theorem verified8225_1217 : state8225_1217.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1217 (by kernel_check_true)

def state8225_1218 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,4),(2,1,3)],[0,3,4,5,6,7],407764992⟩

private def saved8225_1218 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1217 verified8225_1217 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1218 : state8225_1218.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1218 state8225_1218 (by kernel_check_true)

def state8225_1219 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,4),(2,1,4)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_1219 : state8225_1219.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1219 (by kernel_check_true)

def state8225_1220 : PriceSearch.SearchPosition := ⟨6,10,[(1,5,4),(2,1,9)],[0,3,4,5,6,7],355172352⟩

theorem verified8225_1220 : state8225_1220.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1220 (by kernel_check_true)

def state8225_1221 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,4),(2,1,5)],[0,3,4,5,6,7],347799552⟩

theorem verified8225_1221 : state8225_1221.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1221 (by kernel_check_true)

def state8225_1222 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,4),(2,1,7)],[0,3,4,5,6,7],351731712⟩

theorem verified8225_1222 : state8225_1222.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1222 (by kernel_check_true)

def state8225_1223 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,4),(2,1,8)],[0,3,4,5,6,7],354680832⟩

theorem verified8225_1223 : state8225_1223.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1223 (by kernel_check_true)

def state8225_1224 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,4),(2,1,0)],[0,3,4,5,6,7],352714752⟩

theorem verified8225_1224 : state8225_1224.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1224 (by kernel_check_true)

def state8225_1225 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,4),(2,1,2)],[0,3,4,5,6,7],349765632⟩

theorem verified8225_1225 : state8225_1225.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1225 (by kernel_check_true)

def state8225_1226 : PriceSearch.SearchPosition := ⟨5,9,[(1,7,4),(2,1,3),(3,0,2)],[0,4,5,6,7],627965952⟩

theorem verified8225_1226 : state8225_1226.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1226 (by kernel_check_true)

def state8225_1227 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,4),(2,1,3)],[0,3,4,5,6,7],407764992⟩

private def saved8225_1227 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1226 verified8225_1226 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1227 : state8225_1227.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1227 state8225_1227 (by kernel_check_true)

def state8225_1228 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,4),(2,1,4)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_1228 : state8225_1228.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1228 (by kernel_check_true)

def state8225_1229 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,4),(2,1,9)],[0,3,4,5,6,7],355172352⟩

theorem verified8225_1229 : state8225_1229.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1229 (by kernel_check_true)

def state8225_1230 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,4),(2,1,5)],[0,3,4,5,6,7],351731712⟩

theorem verified8225_1230 : state8225_1230.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1230 (by kernel_check_true)

def state8225_1231 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,4),(2,1,6)],[0,3,4,5,6,7],354680832⟩

theorem verified8225_1231 : state8225_1231.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1231 (by kernel_check_true)

def state8225_1232 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,4),(2,1,7)],[0,3,4,5,6,7],347799552⟩

theorem verified8225_1232 : state8225_1232.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1232 (by kernel_check_true)

def state8225_1233 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,4),(2,1,0)],[0,3,4,5,6,7],352714752⟩

theorem verified8225_1233 : state8225_1233.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1233 (by kernel_check_true)

def state8225_1234 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,4),(2,1,2)],[0,3,4,5,6,7],349765632⟩

theorem verified8225_1234 : state8225_1234.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1234 (by kernel_check_true)

def state8225_1235 : PriceSearch.SearchPosition := ⟨5,9,[(1,1,4),(2,1,3),(3,0,2)],[0,4,5,6,7],617152512⟩

theorem verified8225_1235 : state8225_1235.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1235 (by kernel_check_true)

def state8225_1236 : PriceSearch.SearchPosition := ⟨6,9,[(1,1,4),(2,1,3)],[0,3,4,5,6,7],397934592⟩

private def saved8225_1236 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1235 verified8225_1235 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1236 : state8225_1236.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1236 state8225_1236 (by kernel_check_true)

def state8225_1237 : PriceSearch.SearchPosition := ⟨6,10,[(1,1,4),(2,1,9)],[0,3,4,5,6,7],347799552⟩

theorem verified8225_1237 : state8225_1237.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1237 (by kernel_check_true)

def state8225_1238 : PriceSearch.SearchPosition := ⟨6,9,[(1,1,4),(2,1,0)],[0,3,4,5,6,7],340918272⟩

theorem verified8225_1238 : state8225_1238.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1238 (by kernel_check_true)

def state8225_1239 : PriceSearch.SearchPosition := ⟨6,9,[(1,1,4),(2,1,5)],[0,3,4,5,6,7],341901312⟩

theorem verified8225_1239 : state8225_1239.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1239 (by kernel_check_true)

def state8225_1240 : PriceSearch.SearchPosition := ⟨6,9,[(1,1,4),(2,1,6)],[0,3,4,5,6,7],342884352⟩

theorem verified8225_1240 : state8225_1240.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1240 (by kernel_check_true)

def state8225_1241 : PriceSearch.SearchPosition := ⟨6,9,[(1,1,4),(2,1,7)],[0,3,4,5,6,7],341901312⟩

theorem verified8225_1241 : state8225_1241.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1241 (by kernel_check_true)

def state8225_1242 : PriceSearch.SearchPosition := ⟨6,9,[(1,1,4),(2,1,8)],[0,3,4,5,6,7],342884352⟩

theorem verified8225_1242 : state8225_1242.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1242 (by kernel_check_true)

def state8225_1243 : PriceSearch.SearchPosition := ⟨6,9,[(1,1,4),(2,1,4)],[0,3,4,5,6,7],337969152⟩

theorem verified8225_1243 : state8225_1243.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1243 (by kernel_check_true)

def state8225_1244 : PriceSearch.SearchPosition := ⟨6,9,[(1,1,4),(2,1,2)],[0,3,4,5,6,7],337969152⟩

theorem verified8225_1244 : state8225_1244.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1244 (by kernel_check_true)

def state8225_1245 : PriceSearch.SearchPosition := ⟨6,10,[(1,2,9),(2,1,3)],[0,3,4,5,6,7],354680832⟩

theorem verified8225_1245 : state8225_1245.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1245 (by kernel_check_true)

def state8225_1246 : PriceSearch.SearchPosition := ⟨6,11,[(1,2,9),(2,1,10)],[0,3,4,5,6,7],314621952⟩

theorem verified8225_1246 : state8225_1246.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1246 (by kernel_check_true)

def state8225_1247 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,6),(2,1,3)],[0,3,4,5,6,7],352714752⟩

theorem verified8225_1247 : state8225_1247.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1247 (by kernel_check_true)

def state8225_1248 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],278003712⟩

private def saved8225_1248 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0334 verified8225_0334 (
    PriceSearch.Saved.insert state8225_0335 verified8225_0335 (
    PriceSearch.Saved.insert state8225_0336 verified8225_0336 (
    PriceSearch.Saved.insert state8225_0337 verified8225_0337 (
    PriceSearch.Saved.insert state8225_0338 verified8225_0338 (
    PriceSearch.Saved.insert state8225_0339 verified8225_0339 (
    PriceSearch.Saved.insert state8225_0340 verified8225_0340 (
    PriceSearch.Saved.insert state8225_0341 verified8225_0341 (
    PriceSearch.Saved.insert state8225_0342 verified8225_0342 (
    PriceSearch.Saved.insert state8225_0343 verified8225_0343 (
    PriceSearch.Saved.insert state8225_0344 verified8225_0344 (
    PriceSearch.Saved.insert state8225_0345 verified8225_0345 (
    PriceSearch.Saved.insert state8225_0346 verified8225_0346 (
    PriceSearch.Saved.insert state8225_0347 verified8225_0347 (
    PriceSearch.Saved.insert state8225_0348 verified8225_0348 (
    PriceSearch.Saved.insert state8225_0349 verified8225_0349 (
    PriceSearch.Saved.insert state8225_0350 verified8225_0350 (
    PriceSearch.Saved.insert state8225_0351 verified8225_0351 (
    PriceSearch.Saved.insert state8225_0352 verified8225_0352 (
    PriceSearch.Saved.insert state8225_0353 verified8225_0353 (
    PriceSearch.Saved.insert state8225_0354 verified8225_0354 (
    PriceSearch.Saved.insert state8225_0355 verified8225_0355 (
    PriceSearch.Saved.insert state8225_0356 verified8225_0356 (
    PriceSearch.Saved.insert state8225_0357 verified8225_0357 (
    PriceSearch.Saved.insert state8225_0358 verified8225_0358 (
    PriceSearch.Saved.insert state8225_0359 verified8225_0359 (
    PriceSearch.Saved.insert state8225_0360 verified8225_0360 (
    PriceSearch.Saved.insert state8225_0361 verified8225_0361 (
    PriceSearch.Saved.insert state8225_0362 verified8225_0362 (
    PriceSearch.Saved.insert state8225_0363 verified8225_0363 (
    PriceSearch.Saved.insert state8225_0364 verified8225_0364 (
    PriceSearch.Saved.insert state8225_0365 verified8225_0365 (
    PriceSearch.Saved.insert state8225_0366 verified8225_0366 (
    PriceSearch.Saved.insert state8225_0367 verified8225_0367 (
    PriceSearch.Saved.insert state8225_0368 verified8225_0368 (
    PriceSearch.Saved.insert state8225_0369 verified8225_0369 (
    PriceSearch.Saved.insert state8225_0370 verified8225_0370 (
    PriceSearch.Saved.insert state8225_0371 verified8225_0371 (
    PriceSearch.Saved.insert state8225_0372 verified8225_0372 (
    PriceSearch.Saved.insert state8225_0373 verified8225_0373 (
    PriceSearch.Saved.insert state8225_0374 verified8225_0374 (
    PriceSearch.Saved.insert state8225_0375 verified8225_0375 (
    PriceSearch.Saved.insert state8225_0376 verified8225_0376 (
    PriceSearch.Saved.insert state8225_0377 verified8225_0377 (
    PriceSearch.Saved.insert state8225_0378 verified8225_0378 (
    PriceSearch.Saved.insert state8225_0379 verified8225_0379 (
    PriceSearch.Saved.insert state8225_0380 verified8225_0380 (
    PriceSearch.Saved.insert state8225_0381 verified8225_0381 (
    PriceSearch.Saved.insert state8225_0382 verified8225_0382 (
    PriceSearch.Saved.insert state8225_0383 verified8225_0383 (
    PriceSearch.Saved.insert state8225_0384 verified8225_0384 (
    PriceSearch.Saved.insert state8225_0385 verified8225_0385 (
    PriceSearch.Saved.insert state8225_0386 verified8225_0386 (
    PriceSearch.Saved.insert state8225_0387 verified8225_0387 (
    PriceSearch.Saved.insert state8225_0388 verified8225_0388 (
    PriceSearch.Saved.insert state8225_0389 verified8225_0389 (
    PriceSearch.Saved.insert state8225_0390 verified8225_0390 (
    PriceSearch.Saved.insert state8225_0391 verified8225_0391 (
    PriceSearch.Saved.insert state8225_0392 verified8225_0392 (
    PriceSearch.Saved.insert state8225_0393 verified8225_0393 (
    PriceSearch.Saved.insert state8225_0394 verified8225_0394 (
    PriceSearch.Saved.insert state8225_0395 verified8225_0395 (
    PriceSearch.Saved.insert state8225_0396 verified8225_0396 (
    PriceSearch.Saved.insert state8225_0397 verified8225_0397 (
    PriceSearch.Saved.insert state8225_0398 verified8225_0398 (
    PriceSearch.Saved.insert state8225_0399 verified8225_0399 (
    PriceSearch.Saved.insert state8225_0400 verified8225_0400 (
    PriceSearch.Saved.insert state8225_0401 verified8225_0401 (
    PriceSearch.Saved.insert state8225_0402 verified8225_0402 (
    PriceSearch.Saved.insert state8225_0403 verified8225_0403 (
    PriceSearch.Saved.insert state8225_0404 verified8225_0404 (
    PriceSearch.Saved.insert state8225_0405 verified8225_0405 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8225_1248 : state8225_1248.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1248 state8225_1248 (by kernel_check_true)

def state8225_1249 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],230817792⟩

private def saved8225_1249 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0467 verified8225_0467 (
    PriceSearch.Saved.insert state8225_0468 verified8225_0468 (
    PriceSearch.Saved.insert state8225_0469 verified8225_0469 (
    PriceSearch.Saved.insert state8225_0470 verified8225_0470 (
    PriceSearch.Saved.insert state8225_0471 verified8225_0471 (
    PriceSearch.Saved.insert state8225_0472 verified8225_0472 (
    PriceSearch.Saved.insert state8225_0473 verified8225_0473 (
    PriceSearch.Saved.insert state8225_0474 verified8225_0474 (
    PriceSearch.Saved.insert state8225_0475 verified8225_0475 (
    PriceSearch.Saved.insert state8225_0476 verified8225_0476 (
    PriceSearch.Saved.insert state8225_0477 verified8225_0477 (
    PriceSearch.Saved.insert state8225_0478 verified8225_0478 (
    PriceSearch.Saved.insert state8225_0479 verified8225_0479 (
    PriceSearch.Saved.insert state8225_0480 verified8225_0480 (
    PriceSearch.Saved.insert state8225_0481 verified8225_0481 (
    PriceSearch.Saved.insert state8225_0482 verified8225_0482 (
    PriceSearch.Saved.insert state8225_0483 verified8225_0483 (
    PriceSearch.Saved.insert state8225_0484 verified8225_0484 (
    PriceSearch.Saved.insert state8225_0485 verified8225_0485 (
    PriceSearch.Saved.insert state8225_0486 verified8225_0486 (
    PriceSearch.Saved.insert state8225_0487 verified8225_0487 (
    PriceSearch.Saved.insert state8225_0488 verified8225_0488 (
    PriceSearch.Saved.insert state8225_0489 verified8225_0489 (
    PriceSearch.Saved.insert state8225_0490 verified8225_0490 (
    PriceSearch.Saved.insert state8225_0491 verified8225_0491 (
    PriceSearch.Saved.insert state8225_0492 verified8225_0492 (
    PriceSearch.Saved.insert state8225_0493 verified8225_0493 (
    PriceSearch.Saved.insert state8225_0494 verified8225_0494 (
    PriceSearch.Saved.insert state8225_0495 verified8225_0495 (
    PriceSearch.Saved.insert state8225_0496 verified8225_0496 (
    PriceSearch.Saved.insert state8225_0497 verified8225_0497 (
    PriceSearch.Saved.insert state8225_0498 verified8225_0498 (
    PriceSearch.Saved.insert state8225_0499 verified8225_0499 (
    PriceSearch.Saved.insert state8225_0500 verified8225_0500 (
    PriceSearch.Saved.insert state8225_0501 verified8225_0501 (
    PriceSearch.Saved.insert state8225_0502 verified8225_0502 (
    PriceSearch.Saved.insert state8225_0503 verified8225_0503 (
    PriceSearch.Saved.insert state8225_0504 verified8225_0504 (
    PriceSearch.Saved.insert state8225_0505 verified8225_0505 (
    PriceSearch.Saved.insert state8225_0506 verified8225_0506 (
    PriceSearch.Saved.insert state8225_0507 verified8225_0507 (
    PriceSearch.Saved.insert state8225_0508 verified8225_0508 (
    PriceSearch.Saved.insert state8225_0509 verified8225_0509 (
    PriceSearch.Saved.insert state8225_0510 verified8225_0510 (
    PriceSearch.Saved.insert state8225_0511 verified8225_0511 (
    PriceSearch.Saved.insert state8225_0512 verified8225_0512 (
    PriceSearch.Saved.insert state8225_0513 verified8225_0513 (
    PriceSearch.Saved.insert state8225_0514 verified8225_0514 (
    PriceSearch.Saved.insert state8225_0515 verified8225_0515 (
    PriceSearch.Saved.insert state8225_0516 verified8225_0516 (
    PriceSearch.Saved.insert state8225_0517 verified8225_0517 (
    PriceSearch.Saved.insert state8225_0518 verified8225_0518 (
    PriceSearch.Saved.insert state8225_0519 verified8225_0519 (
    PriceSearch.Saved.insert state8225_0520 verified8225_0520 (
    PriceSearch.Saved.insert state8225_0521 verified8225_0521 (
    PriceSearch.Saved.insert state8225_0522 verified8225_0522 (
    PriceSearch.Saved.insert state8225_0523 verified8225_0523 (
    PriceSearch.Saved.insert state8225_0524 verified8225_0524 (
    PriceSearch.Saved.insert state8225_0525 verified8225_0525 (
    PriceSearch.Saved.insert state8225_0526 verified8225_0526 (
    PriceSearch.Saved.insert state8225_0527 verified8225_0527 (
    PriceSearch.Saved.insert state8225_0528 verified8225_0528 (
    PriceSearch.Saved.insert state8225_0529 verified8225_0529 (
    PriceSearch.Saved.insert state8225_0530 verified8225_0530 (
    PriceSearch.Saved.insert state8225_0531 verified8225_0531 (
    PriceSearch.Saved.insert state8225_0532 verified8225_0532 (
    PriceSearch.Saved.insert state8225_0533 verified8225_0533 (
    PriceSearch.Saved.insert state8225_0534 verified8225_0534 (
    PriceSearch.Saved.insert state8225_0535 verified8225_0535 (
    PriceSearch.Saved.insert state8225_0536 verified8225_0536 (
    PriceSearch.Saved.insert state8225_0537 verified8225_0537 (
    PriceSearch.Saved.insert state8225_0538 verified8225_0538 (
    PriceSearch.Saved.insert state8225_0539 verified8225_0539 (
    PriceSearch.Saved.insert state8225_0540 verified8225_0540 (
    PriceSearch.Saved.insert state8225_0541 verified8225_0541 (
    PriceSearch.Saved.insert state8225_0542 verified8225_0542 (
    PriceSearch.Saved.insert state8225_0543 verified8225_0543 (
    PriceSearch.Saved.insert state8225_0544 verified8225_0544 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8225_1249 : state8225_1249.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1249 state8225_1249 (by kernel_check_true)

def state8225_1250 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,4)],[0,2,3,4,5,6,7],169869312⟩

private def saved8225_1250 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1208 verified8225_1208 (
    PriceSearch.Saved.insert state8225_1209 verified8225_1209 (
    PriceSearch.Saved.insert state8225_1210 verified8225_1210 (
    PriceSearch.Saved.insert state8225_1211 verified8225_1211 (
    PriceSearch.Saved.insert state8225_1212 verified8225_1212 (
    PriceSearch.Saved.insert state8225_1213 verified8225_1213 (
    PriceSearch.Saved.insert state8225_1214 verified8225_1214 (
    PriceSearch.Saved.insert state8225_1215 verified8225_1215 (
    PriceSearch.Saved.insert state8225_1216 verified8225_1216 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))

theorem verified8225_1250 : state8225_1250.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1250 state8225_1250 (by kernel_check_true)

def state8225_1251 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,8)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8225_1251 : state8225_1251.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1251 (by kernel_check_true)

def state8225_1252 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,4)],[0,2,3,4,5,6,7],178225152⟩

private def saved8225_1252 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1145 verified8225_1145 (
    PriceSearch.Saved.insert state8225_1146 verified8225_1146 (
    PriceSearch.Saved.insert state8225_1147 verified8225_1147 (
    PriceSearch.Saved.insert state8225_1148 verified8225_1148 (
    PriceSearch.Saved.insert state8225_1149 verified8225_1149 (
    PriceSearch.Saved.insert state8225_1150 verified8225_1150 (
    PriceSearch.Saved.insert state8225_1151 verified8225_1151 (
    PriceSearch.Saved.insert state8225_1152 verified8225_1152 (
    PriceSearch.Saved.insert state8225_1153 verified8225_1153 (
    PriceSearch.Saved.insert state8225_1154 verified8225_1154 (
    PriceSearch.Saved.insert state8225_1155 verified8225_1155 (
    PriceSearch.Saved.insert state8225_1156 verified8225_1156 (
    PriceSearch.Saved.insert state8225_1157 verified8225_1157 (
    PriceSearch.Saved.insert state8225_1158 verified8225_1158 (
    PriceSearch.Saved.insert state8225_1159 verified8225_1159 (
    PriceSearch.Saved.insert state8225_1160 verified8225_1160 (
    PriceSearch.Saved.insert state8225_1161 verified8225_1161 (
    PriceSearch.Saved.insert state8225_1162 verified8225_1162 (
    PriceSearch.Saved.insert state8225_1163 verified8225_1163 (
    PriceSearch.Saved.insert state8225_1164 verified8225_1164 (
    PriceSearch.Saved.insert state8225_1165 verified8225_1165 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))))))))))))))

theorem verified8225_1252 : state8225_1252.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1252 state8225_1252 (by kernel_check_true)

def state8225_1253 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],224919552⟩

private def saved8225_1253 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0580 verified8225_0580 (
    PriceSearch.Saved.insert state8225_0581 verified8225_0581 (
    PriceSearch.Saved.insert state8225_0582 verified8225_0582 (
    PriceSearch.Saved.insert state8225_0583 verified8225_0583 (
    PriceSearch.Saved.insert state8225_0584 verified8225_0584 (
    PriceSearch.Saved.insert state8225_0585 verified8225_0585 (
    PriceSearch.Saved.insert state8225_0586 verified8225_0586 (
    PriceSearch.Saved.insert state8225_0587 verified8225_0587 (
    PriceSearch.Saved.insert state8225_0588 verified8225_0588 (
    PriceSearch.Saved.insert state8225_0589 verified8225_0589 (
    PriceSearch.Saved.insert state8225_0590 verified8225_0590 (
    PriceSearch.Saved.insert state8225_0591 verified8225_0591 (
    PriceSearch.Saved.insert state8225_0592 verified8225_0592 (
    PriceSearch.Saved.insert state8225_0593 verified8225_0593 (
    PriceSearch.Saved.insert state8225_0594 verified8225_0594 (
    PriceSearch.Saved.insert state8225_0595 verified8225_0595 (
    PriceSearch.Saved.insert state8225_0596 verified8225_0596 (
    PriceSearch.Saved.insert state8225_0597 verified8225_0597 (
    PriceSearch.Saved.insert state8225_0598 verified8225_0598 (
    PriceSearch.Saved.insert state8225_0599 verified8225_0599 (
    PriceSearch.Saved.insert state8225_0600 verified8225_0600 (
    PriceSearch.Saved.insert state8225_0601 verified8225_0601 (
    PriceSearch.Saved.insert state8225_0602 verified8225_0602 (
    PriceSearch.Saved.insert state8225_0603 verified8225_0603 (
    PriceSearch.Saved.insert state8225_0604 verified8225_0604 (
    PriceSearch.Saved.insert state8225_0605 verified8225_0605 (
    PriceSearch.Saved.insert state8225_0606 verified8225_0606 (
    PriceSearch.Saved.insert state8225_0607 verified8225_0607 (
    PriceSearch.Saved.insert state8225_0608 verified8225_0608 (
    PriceSearch.Saved.insert state8225_0609 verified8225_0609 (
    PriceSearch.Saved.insert state8225_0610 verified8225_0610 (
    PriceSearch.Saved.insert state8225_0611 verified8225_0611 (
    PriceSearch.Saved.insert state8225_0612 verified8225_0612 (
    PriceSearch.Saved.insert state8225_0613 verified8225_0613 (
    PriceSearch.Saved.insert state8225_0614 verified8225_0614 (
    PriceSearch.Saved.insert state8225_0615 verified8225_0615 (
    PriceSearch.Saved.insert state8225_0616 verified8225_0616 (
    PriceSearch.Saved.insert state8225_0617 verified8225_0617 (
    PriceSearch.Saved.insert state8225_0618 verified8225_0618 (
    PriceSearch.Saved.insert state8225_0619 verified8225_0619 (
    PriceSearch.Saved.insert state8225_0620 verified8225_0620 (
    PriceSearch.Saved.insert state8225_0621 verified8225_0621 (
    PriceSearch.Saved.insert state8225_0622 verified8225_0622 (
    PriceSearch.Saved.insert state8225_0623 verified8225_0623 (
    PriceSearch.Saved.insert state8225_0624 verified8225_0624 (
    PriceSearch.Saved.insert state8225_0625 verified8225_0625 (
    PriceSearch.Saved.insert state8225_0626 verified8225_0626 (
    PriceSearch.Saved.insert state8225_0627 verified8225_0627 (
    PriceSearch.Saved.insert state8225_0628 verified8225_0628 (
    PriceSearch.Saved.insert state8225_0629 verified8225_0629 (
    PriceSearch.Saved.insert state8225_0630 verified8225_0630 (
    PriceSearch.Saved.insert state8225_0631 verified8225_0631 (
    PriceSearch.Saved.insert state8225_0632 verified8225_0632 (
    PriceSearch.Saved.insert state8225_0633 verified8225_0633 (
    PriceSearch.Saved.insert state8225_0634 verified8225_0634 (
    PriceSearch.Saved.insert state8225_0635 verified8225_0635 (
    PriceSearch.Saved.insert state8225_0636 verified8225_0636 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8225_1253 : state8225_1253.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1253 state8225_1253 (by kernel_check_true)

def state8225_1254 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],224919552⟩

private def saved8225_1254 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0739 verified8225_0739 (
    PriceSearch.Saved.insert state8225_0740 verified8225_0740 (
    PriceSearch.Saved.insert state8225_0741 verified8225_0741 (
    PriceSearch.Saved.insert state8225_0742 verified8225_0742 (
    PriceSearch.Saved.insert state8225_0743 verified8225_0743 (
    PriceSearch.Saved.insert state8225_0744 verified8225_0744 (
    PriceSearch.Saved.insert state8225_0745 verified8225_0745 (
    PriceSearch.Saved.insert state8225_0746 verified8225_0746 (
    PriceSearch.Saved.insert state8225_0747 verified8225_0747 (
    PriceSearch.Saved.insert state8225_0748 verified8225_0748 (
    PriceSearch.Saved.insert state8225_0749 verified8225_0749 (
    PriceSearch.Saved.insert state8225_0750 verified8225_0750 (
    PriceSearch.Saved.insert state8225_0751 verified8225_0751 (
    PriceSearch.Saved.insert state8225_0752 verified8225_0752 (
    PriceSearch.Saved.insert state8225_0753 verified8225_0753 (
    PriceSearch.Saved.insert state8225_0754 verified8225_0754 (
    PriceSearch.Saved.insert state8225_0755 verified8225_0755 (
    PriceSearch.Saved.insert state8225_0756 verified8225_0756 (
    PriceSearch.Saved.insert state8225_0757 verified8225_0757 (
    PriceSearch.Saved.insert state8225_0758 verified8225_0758 (
    PriceSearch.Saved.insert state8225_0759 verified8225_0759 (
    PriceSearch.Saved.insert state8225_0760 verified8225_0760 (
    PriceSearch.Saved.insert state8225_0761 verified8225_0761 (
    PriceSearch.Saved.insert state8225_0762 verified8225_0762 (
    PriceSearch.Saved.insert state8225_0763 verified8225_0763 (
    PriceSearch.Saved.insert state8225_0764 verified8225_0764 (
    PriceSearch.Saved.insert state8225_0765 verified8225_0765 (
    PriceSearch.Saved.insert state8225_0766 verified8225_0766 (
    PriceSearch.Saved.insert state8225_0767 verified8225_0767 (
    PriceSearch.Saved.insert state8225_0768 verified8225_0768 (
    PriceSearch.Saved.insert state8225_0769 verified8225_0769 (
    PriceSearch.Saved.insert state8225_0770 verified8225_0770 (
    PriceSearch.Saved.insert state8225_0771 verified8225_0771 (
    PriceSearch.Saved.insert state8225_0772 verified8225_0772 (
    PriceSearch.Saved.insert state8225_0773 verified8225_0773 (
    PriceSearch.Saved.insert state8225_0774 verified8225_0774 (
    PriceSearch.Saved.insert state8225_0775 verified8225_0775 (
    PriceSearch.Saved.insert state8225_0776 verified8225_0776 (
    PriceSearch.Saved.insert state8225_0777 verified8225_0777 (
    PriceSearch.Saved.insert state8225_0778 verified8225_0778 (
    PriceSearch.Saved.insert state8225_0779 verified8225_0779 (
    PriceSearch.Saved.insert state8225_0780 verified8225_0780 (
    PriceSearch.Saved.insert state8225_0781 verified8225_0781 (
    PriceSearch.Saved.insert state8225_0782 verified8225_0782 (
    PriceSearch.Saved.insert state8225_0783 verified8225_0783 (
    PriceSearch.Saved.insert state8225_0784 verified8225_0784 (
    PriceSearch.Saved.insert state8225_0785 verified8225_0785 (
    PriceSearch.Saved.insert state8225_0786 verified8225_0786 (
    PriceSearch.Saved.insert state8225_0787 verified8225_0787 (
    PriceSearch.Saved.insert state8225_0788 verified8225_0788 (
    PriceSearch.Saved.insert state8225_0789 verified8225_0789 (
    PriceSearch.Saved.insert state8225_0790 verified8225_0790 (
    PriceSearch.Saved.insert state8225_0791 verified8225_0791 (
    PriceSearch.Saved.insert state8225_0792 verified8225_0792 (
    PriceSearch.Saved.insert state8225_0793 verified8225_0793 (
    PriceSearch.Saved.insert state8225_0794 verified8225_0794 (
    PriceSearch.Saved.insert state8225_0795 verified8225_0795 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8225_1254 : state8225_1254.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1254 state8225_1254 (by kernel_check_true)

def state8225_1255 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,5)],[0,2,3,4,5,6,7],224919552⟩

private def saved8225_1255 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0823 verified8225_0823 (
    PriceSearch.Saved.insert state8225_0824 verified8225_0824 (
    PriceSearch.Saved.insert state8225_0825 verified8225_0825 (
    PriceSearch.Saved.insert state8225_0826 verified8225_0826 (
    PriceSearch.Saved.insert state8225_0827 verified8225_0827 (
    PriceSearch.Saved.insert state8225_0828 verified8225_0828 (
    PriceSearch.Saved.insert state8225_0829 verified8225_0829 (
    PriceSearch.Saved.insert state8225_0830 verified8225_0830 (
    PriceSearch.Saved.insert state8225_0831 verified8225_0831 (
    PriceSearch.Saved.insert state8225_0832 verified8225_0832 (
    PriceSearch.Saved.insert state8225_0833 verified8225_0833 (
    PriceSearch.Saved.insert state8225_0834 verified8225_0834 (
    PriceSearch.Saved.insert state8225_0835 verified8225_0835 (
    PriceSearch.Saved.insert state8225_0836 verified8225_0836 (
    PriceSearch.Saved.insert state8225_0837 verified8225_0837 (
    PriceSearch.Saved.insert state8225_0838 verified8225_0838 (
    PriceSearch.Saved.insert state8225_0839 verified8225_0839 (
    PriceSearch.Saved.insert state8225_0840 verified8225_0840 (
    PriceSearch.Saved.insert state8225_0841 verified8225_0841 (
    PriceSearch.Saved.insert state8225_0842 verified8225_0842 (
    PriceSearch.Saved.insert state8225_0843 verified8225_0843 (
    PriceSearch.Saved.insert state8225_0844 verified8225_0844 (
    PriceSearch.Saved.insert state8225_0845 verified8225_0845 (
    PriceSearch.Saved.insert state8225_0846 verified8225_0846 (
    PriceSearch.Saved.insert state8225_0847 verified8225_0847 (
    PriceSearch.Saved.insert state8225_0848 verified8225_0848 (
    PriceSearch.Saved.insert state8225_0849 verified8225_0849 (
    PriceSearch.Saved.insert state8225_0850 verified8225_0850 (
    PriceSearch.Saved.insert state8225_0851 verified8225_0851 (
    PriceSearch.Saved.insert state8225_0852 verified8225_0852 (
    PriceSearch.Saved.insert state8225_0853 verified8225_0853 (
    PriceSearch.Saved.insert state8225_0854 verified8225_0854 (
    PriceSearch.Saved.insert state8225_0855 verified8225_0855 (
    PriceSearch.Saved.insert state8225_0856 verified8225_0856 (
    PriceSearch.Saved.insert state8225_0857 verified8225_0857 (
    PriceSearch.Saved.insert state8225_0858 verified8225_0858 (
    PriceSearch.Saved.insert state8225_0859 verified8225_0859 (
    PriceSearch.Saved.insert state8225_0860 verified8225_0860 (
    PriceSearch.Saved.insert state8225_0861 verified8225_0861 (
    PriceSearch.Saved.insert state8225_0862 verified8225_0862 (
    PriceSearch.Saved.insert state8225_0863 verified8225_0863 (
    PriceSearch.Saved.insert state8225_0864 verified8225_0864 (
    PriceSearch.Saved.insert state8225_0865 verified8225_0865 (
    PriceSearch.Saved.insert state8225_0866 verified8225_0866 (
    PriceSearch.Saved.insert state8225_0867 verified8225_0867 (
    PriceSearch.Saved.insert state8225_0868 verified8225_0868 (
    PriceSearch.Saved.insert state8225_0869 verified8225_0869 (
    PriceSearch.Saved.insert state8225_0870 verified8225_0870 (
    PriceSearch.Saved.insert state8225_0871 verified8225_0871 (
    PriceSearch.Saved.insert state8225_0872 verified8225_0872 (
    PriceSearch.Saved.insert state8225_0873 verified8225_0873 (
    PriceSearch.Saved.insert state8225_0874 verified8225_0874 (
    PriceSearch.Saved.insert state8225_0875 verified8225_0875 (
    PriceSearch.Saved.insert state8225_0876 verified8225_0876 (
    PriceSearch.Saved.insert state8225_0877 verified8225_0877 (
    PriceSearch.Saved.insert state8225_0878 verified8225_0878 (
    PriceSearch.Saved.insert state8225_0879 verified8225_0879 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8225_1255 : state8225_1255.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1255 state8225_1255 (by kernel_check_true)

def state8225_1256 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,6)],[0,2,3,4,5,6,7],224919552⟩

private def saved8225_1256 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0914 verified8225_0914 (
    PriceSearch.Saved.insert state8225_0915 verified8225_0915 (
    PriceSearch.Saved.insert state8225_0916 verified8225_0916 (
    PriceSearch.Saved.insert state8225_0917 verified8225_0917 (
    PriceSearch.Saved.insert state8225_0918 verified8225_0918 (
    PriceSearch.Saved.insert state8225_0919 verified8225_0919 (
    PriceSearch.Saved.insert state8225_0920 verified8225_0920 (
    PriceSearch.Saved.insert state8225_0921 verified8225_0921 (
    PriceSearch.Saved.insert state8225_0922 verified8225_0922 (
    PriceSearch.Saved.insert state8225_0923 verified8225_0923 (
    PriceSearch.Saved.insert state8225_0924 verified8225_0924 (
    PriceSearch.Saved.insert state8225_0925 verified8225_0925 (
    PriceSearch.Saved.insert state8225_0926 verified8225_0926 (
    PriceSearch.Saved.insert state8225_0927 verified8225_0927 (
    PriceSearch.Saved.insert state8225_0928 verified8225_0928 (
    PriceSearch.Saved.insert state8225_0929 verified8225_0929 (
    PriceSearch.Saved.insert state8225_0930 verified8225_0930 (
    PriceSearch.Saved.insert state8225_0931 verified8225_0931 (
    PriceSearch.Saved.insert state8225_0932 verified8225_0932 (
    PriceSearch.Saved.insert state8225_0933 verified8225_0933 (
    PriceSearch.Saved.insert state8225_0934 verified8225_0934 (
    PriceSearch.Saved.insert state8225_0935 verified8225_0935 (
    PriceSearch.Saved.insert state8225_0936 verified8225_0936 (
    PriceSearch.Saved.insert state8225_0937 verified8225_0937 (
    PriceSearch.Saved.insert state8225_0938 verified8225_0938 (
    PriceSearch.Saved.insert state8225_0939 verified8225_0939 (
    PriceSearch.Saved.insert state8225_0940 verified8225_0940 (
    PriceSearch.Saved.insert state8225_0941 verified8225_0941 (
    PriceSearch.Saved.insert state8225_0942 verified8225_0942 (
    PriceSearch.Saved.insert state8225_0943 verified8225_0943 (
    PriceSearch.Saved.insert state8225_0944 verified8225_0944 (
    PriceSearch.Saved.insert state8225_0945 verified8225_0945 (
    PriceSearch.Saved.insert state8225_0946 verified8225_0946 (
    PriceSearch.Saved.insert state8225_0947 verified8225_0947 (
    PriceSearch.Saved.insert state8225_0948 verified8225_0948 (
    PriceSearch.Saved.insert state8225_0949 verified8225_0949 (
    PriceSearch.Saved.insert state8225_0950 verified8225_0950 (
    PriceSearch.Saved.insert state8225_0951 verified8225_0951 (
    PriceSearch.Saved.insert state8225_0952 verified8225_0952 (
    PriceSearch.Saved.insert state8225_0953 verified8225_0953 (
    PriceSearch.Saved.insert state8225_0954 verified8225_0954 (
    PriceSearch.Saved.insert state8225_0955 verified8225_0955 (
    PriceSearch.Saved.insert state8225_0956 verified8225_0956 (
    PriceSearch.Saved.insert state8225_0957 verified8225_0957 (
    PriceSearch.Saved.insert state8225_0958 verified8225_0958 (
    PriceSearch.Saved.insert state8225_0959 verified8225_0959 (
    PriceSearch.Saved.insert state8225_0960 verified8225_0960 (
    PriceSearch.Saved.insert state8225_0961 verified8225_0961 (
    PriceSearch.Saved.insert state8225_0962 verified8225_0962 (
    PriceSearch.Saved.insert state8225_0963 verified8225_0963 (
    PriceSearch.Saved.insert state8225_0964 verified8225_0964 (
    PriceSearch.Saved.insert state8225_0965 verified8225_0965 (
    PriceSearch.Saved.insert state8225_0966 verified8225_0966 (
    PriceSearch.Saved.insert state8225_0967 verified8225_0967 (
    PriceSearch.Saved.insert state8225_0968 verified8225_0968 (
    PriceSearch.Saved.insert state8225_0969 verified8225_0969 (
    PriceSearch.Saved.insert state8225_0970 verified8225_0970 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8225_1256 : state8225_1256.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1256 state8225_1256 (by kernel_check_true)

def state8225_1257 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,7)],[0,2,3,4,5,6,7],224919552⟩

private def saved8225_1257 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0998 verified8225_0998 (
    PriceSearch.Saved.insert state8225_0999 verified8225_0999 (
    PriceSearch.Saved.insert state8225_1000 verified8225_1000 (
    PriceSearch.Saved.insert state8225_1001 verified8225_1001 (
    PriceSearch.Saved.insert state8225_1002 verified8225_1002 (
    PriceSearch.Saved.insert state8225_1003 verified8225_1003 (
    PriceSearch.Saved.insert state8225_1004 verified8225_1004 (
    PriceSearch.Saved.insert state8225_1005 verified8225_1005 (
    PriceSearch.Saved.insert state8225_1006 verified8225_1006 (
    PriceSearch.Saved.insert state8225_1007 verified8225_1007 (
    PriceSearch.Saved.insert state8225_1008 verified8225_1008 (
    PriceSearch.Saved.insert state8225_1009 verified8225_1009 (
    PriceSearch.Saved.insert state8225_1010 verified8225_1010 (
    PriceSearch.Saved.insert state8225_1011 verified8225_1011 (
    PriceSearch.Saved.insert state8225_1012 verified8225_1012 (
    PriceSearch.Saved.insert state8225_1013 verified8225_1013 (
    PriceSearch.Saved.insert state8225_1014 verified8225_1014 (
    PriceSearch.Saved.insert state8225_1015 verified8225_1015 (
    PriceSearch.Saved.insert state8225_1016 verified8225_1016 (
    PriceSearch.Saved.insert state8225_1017 verified8225_1017 (
    PriceSearch.Saved.insert state8225_1018 verified8225_1018 (
    PriceSearch.Saved.insert state8225_1019 verified8225_1019 (
    PriceSearch.Saved.insert state8225_1020 verified8225_1020 (
    PriceSearch.Saved.insert state8225_1021 verified8225_1021 (
    PriceSearch.Saved.insert state8225_1022 verified8225_1022 (
    PriceSearch.Saved.insert state8225_1023 verified8225_1023 (
    PriceSearch.Saved.insert state8225_1024 verified8225_1024 (
    PriceSearch.Saved.insert state8225_1025 verified8225_1025 (
    PriceSearch.Saved.insert state8225_1026 verified8225_1026 (
    PriceSearch.Saved.insert state8225_1027 verified8225_1027 (
    PriceSearch.Saved.insert state8225_1028 verified8225_1028 (
    PriceSearch.Saved.insert state8225_1029 verified8225_1029 (
    PriceSearch.Saved.insert state8225_1030 verified8225_1030 (
    PriceSearch.Saved.insert state8225_1031 verified8225_1031 (
    PriceSearch.Saved.insert state8225_1032 verified8225_1032 (
    PriceSearch.Saved.insert state8225_1033 verified8225_1033 (
    PriceSearch.Saved.insert state8225_1034 verified8225_1034 (
    PriceSearch.Saved.insert state8225_1035 verified8225_1035 (
    PriceSearch.Saved.insert state8225_1036 verified8225_1036 (
    PriceSearch.Saved.insert state8225_1037 verified8225_1037 (
    PriceSearch.Saved.insert state8225_1038 verified8225_1038 (
    PriceSearch.Saved.insert state8225_1039 verified8225_1039 (
    PriceSearch.Saved.insert state8225_1040 verified8225_1040 (
    PriceSearch.Saved.insert state8225_1041 verified8225_1041 (
    PriceSearch.Saved.insert state8225_1042 verified8225_1042 (
    PriceSearch.Saved.insert state8225_1043 verified8225_1043 (
    PriceSearch.Saved.insert state8225_1044 verified8225_1044 (
    PriceSearch.Saved.insert state8225_1045 verified8225_1045 (
    PriceSearch.Saved.insert state8225_1046 verified8225_1046 (
    PriceSearch.Saved.insert state8225_1047 verified8225_1047 (
    PriceSearch.Saved.insert state8225_1048 verified8225_1048 (
    PriceSearch.Saved.insert state8225_1049 verified8225_1049 (
    PriceSearch.Saved.insert state8225_1050 verified8225_1050 (
    PriceSearch.Saved.insert state8225_1051 verified8225_1051 (
    PriceSearch.Saved.insert state8225_1052 verified8225_1052 (
    PriceSearch.Saved.insert state8225_1053 verified8225_1053 (
    PriceSearch.Saved.insert state8225_1054 verified8225_1054 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8225_1257 : state8225_1257.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1257 state8225_1257 (by kernel_check_true)

def state8225_1258 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],224919552⟩

private def saved8225_1258 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1083 verified8225_1083 (
    PriceSearch.Saved.insert state8225_1084 verified8225_1084 (
    PriceSearch.Saved.insert state8225_1085 verified8225_1085 (
    PriceSearch.Saved.insert state8225_1086 verified8225_1086 (
    PriceSearch.Saved.insert state8225_1087 verified8225_1087 (
    PriceSearch.Saved.insert state8225_1088 verified8225_1088 (
    PriceSearch.Saved.insert state8225_1089 verified8225_1089 (
    PriceSearch.Saved.insert state8225_1090 verified8225_1090 (
    PriceSearch.Saved.insert state8225_1091 verified8225_1091 (
    PriceSearch.Saved.insert state8225_1092 verified8225_1092 (
    PriceSearch.Saved.insert state8225_1093 verified8225_1093 (
    PriceSearch.Saved.insert state8225_1094 verified8225_1094 (
    PriceSearch.Saved.insert state8225_1095 verified8225_1095 (
    PriceSearch.Saved.insert state8225_1096 verified8225_1096 (
    PriceSearch.Saved.insert state8225_1097 verified8225_1097 (
    PriceSearch.Saved.insert state8225_1098 verified8225_1098 (
    PriceSearch.Saved.insert state8225_1099 verified8225_1099 (
    PriceSearch.Saved.insert state8225_1100 verified8225_1100 (
    PriceSearch.Saved.insert state8225_1101 verified8225_1101 (
    PriceSearch.Saved.insert state8225_1102 verified8225_1102 (
    PriceSearch.Saved.insert state8225_1103 verified8225_1103 (
    PriceSearch.Saved.insert state8225_1104 verified8225_1104 (
    PriceSearch.Saved.insert state8225_1105 verified8225_1105 (
    PriceSearch.Saved.insert state8225_1106 verified8225_1106 (
    PriceSearch.Saved.insert state8225_1107 verified8225_1107 (
    PriceSearch.Saved.insert state8225_1108 verified8225_1108 (
    PriceSearch.Saved.insert state8225_1109 verified8225_1109 (
    PriceSearch.Saved.insert state8225_1110 verified8225_1110 (
    PriceSearch.Saved.insert state8225_1111 verified8225_1111 (
    PriceSearch.Saved.insert state8225_1112 verified8225_1112 (
    PriceSearch.Saved.insert state8225_1113 verified8225_1113 (
    PriceSearch.Saved.insert state8225_1114 verified8225_1114 (
    PriceSearch.Saved.insert state8225_1115 verified8225_1115 (
    PriceSearch.Saved.insert state8225_1116 verified8225_1116 (
    PriceSearch.Saved.insert state8225_1117 verified8225_1117 (
    PriceSearch.Saved.insert state8225_1118 verified8225_1118 (
    PriceSearch.Saved.insert state8225_1119 verified8225_1119 (
    PriceSearch.Saved.insert state8225_1120 verified8225_1120 (
    PriceSearch.Saved.insert state8225_1121 verified8225_1121 (
    PriceSearch.Saved.insert state8225_1122 verified8225_1122 (
    PriceSearch.Saved.insert state8225_1123 verified8225_1123 (
    PriceSearch.Saved.insert state8225_1124 verified8225_1124 (
    PriceSearch.Saved.insert state8225_1125 verified8225_1125 (
    PriceSearch.Saved.insert state8225_1126 verified8225_1126 (
    PriceSearch.Saved.insert state8225_1127 verified8225_1127 (
    PriceSearch.Saved.insert state8225_1128 verified8225_1128 (
    PriceSearch.Saved.insert state8225_1129 verified8225_1129 (
    PriceSearch.Saved.insert state8225_1130 verified8225_1130 (
    PriceSearch.Saved.insert state8225_1131 verified8225_1131 (
    PriceSearch.Saved.insert state8225_1132 verified8225_1132 (
    PriceSearch.Saved.insert state8225_1133 verified8225_1133 (
    PriceSearch.Saved.insert state8225_1134 verified8225_1134 (
    PriceSearch.Saved.insert state8225_1135 verified8225_1135 (
    PriceSearch.Saved.insert state8225_1136 verified8225_1136 (
    PriceSearch.Saved.insert state8225_1137 verified8225_1137 (
    PriceSearch.Saved.insert state8225_1138 verified8225_1138 (
    PriceSearch.Saved.insert state8225_1139 verified8225_1139 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8225_1258 : state8225_1258.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1258 state8225_1258 (by kernel_check_true)

def state8225_1259 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],224919552⟩

private def saved8225_1259 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0650 verified8225_0650 (
    PriceSearch.Saved.insert state8225_0651 verified8225_0651 (
    PriceSearch.Saved.insert state8225_0652 verified8225_0652 (
    PriceSearch.Saved.insert state8225_0653 verified8225_0653 (
    PriceSearch.Saved.insert state8225_0654 verified8225_0654 (
    PriceSearch.Saved.insert state8225_0655 verified8225_0655 (
    PriceSearch.Saved.insert state8225_0656 verified8225_0656 (
    PriceSearch.Saved.insert state8225_0657 verified8225_0657 (
    PriceSearch.Saved.insert state8225_0658 verified8225_0658 (
    PriceSearch.Saved.insert state8225_0659 verified8225_0659 (
    PriceSearch.Saved.insert state8225_0660 verified8225_0660 (
    PriceSearch.Saved.insert state8225_0661 verified8225_0661 (
    PriceSearch.Saved.insert state8225_0662 verified8225_0662 (
    PriceSearch.Saved.insert state8225_0663 verified8225_0663 (
    PriceSearch.Saved.insert state8225_0664 verified8225_0664 (
    PriceSearch.Saved.insert state8225_0665 verified8225_0665 (
    PriceSearch.Saved.insert state8225_0666 verified8225_0666 (
    PriceSearch.Saved.insert state8225_0667 verified8225_0667 (
    PriceSearch.Saved.insert state8225_0668 verified8225_0668 (
    PriceSearch.Saved.insert state8225_0669 verified8225_0669 (
    PriceSearch.Saved.insert state8225_0670 verified8225_0670 (
    PriceSearch.Saved.insert state8225_0671 verified8225_0671 (
    PriceSearch.Saved.insert state8225_0672 verified8225_0672 (
    PriceSearch.Saved.insert state8225_0673 verified8225_0673 (
    PriceSearch.Saved.insert state8225_0674 verified8225_0674 (
    PriceSearch.Saved.insert state8225_0675 verified8225_0675 (
    PriceSearch.Saved.insert state8225_0676 verified8225_0676 (
    PriceSearch.Saved.insert state8225_0677 verified8225_0677 (
    PriceSearch.Saved.insert state8225_0678 verified8225_0678 (
    PriceSearch.Saved.insert state8225_0679 verified8225_0679 (
    PriceSearch.Saved.insert state8225_0680 verified8225_0680 (
    PriceSearch.Saved.insert state8225_0681 verified8225_0681 (
    PriceSearch.Saved.insert state8225_0682 verified8225_0682 (
    PriceSearch.Saved.insert state8225_0683 verified8225_0683 (
    PriceSearch.Saved.insert state8225_0684 verified8225_0684 (
    PriceSearch.Saved.insert state8225_0685 verified8225_0685 (
    PriceSearch.Saved.insert state8225_0686 verified8225_0686 (
    PriceSearch.Saved.insert state8225_0687 verified8225_0687 (
    PriceSearch.Saved.insert state8225_0688 verified8225_0688 (
    PriceSearch.Saved.insert state8225_0689 verified8225_0689 (
    PriceSearch.Saved.insert state8225_0690 verified8225_0690 (
    PriceSearch.Saved.insert state8225_0691 verified8225_0691 (
    PriceSearch.Saved.insert state8225_0692 verified8225_0692 (
    PriceSearch.Saved.insert state8225_0693 verified8225_0693 (
    PriceSearch.Saved.insert state8225_0694 verified8225_0694 (
    PriceSearch.Saved.insert state8225_0695 verified8225_0695 (
    PriceSearch.Saved.insert state8225_0696 verified8225_0696 (
    PriceSearch.Saved.insert state8225_0697 verified8225_0697 (
    PriceSearch.Saved.insert state8225_0698 verified8225_0698 (
    PriceSearch.Saved.insert state8225_0699 verified8225_0699 (
    PriceSearch.Saved.insert state8225_0700 verified8225_0700 (
    PriceSearch.Saved.insert state8225_0701 verified8225_0701 (
    PriceSearch.Saved.insert state8225_0702 verified8225_0702 (
    PriceSearch.Saved.insert state8225_0703 verified8225_0703 (
    PriceSearch.Saved.insert state8225_0704 verified8225_0704 (
    PriceSearch.Saved.insert state8225_0705 verified8225_0705 (
    PriceSearch.Saved.insert state8225_0706 verified8225_0706 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8225_1259 : state8225_1259.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1259 state8225_1259 (by kernel_check_true)

def state8225_1260 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,4)],[0,2,3,4,5,6,7],169869312⟩

private def saved8225_1260 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1218 verified8225_1218 (
    PriceSearch.Saved.insert state8225_1219 verified8225_1219 (
    PriceSearch.Saved.insert state8225_1220 verified8225_1220 (
    PriceSearch.Saved.insert state8225_1221 verified8225_1221 (
    PriceSearch.Saved.insert state8225_1222 verified8225_1222 (
    PriceSearch.Saved.insert state8225_1223 verified8225_1223 (
    PriceSearch.Saved.insert state8225_1224 verified8225_1224 (
    PriceSearch.Saved.insert state8225_1225 verified8225_1225 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))))

theorem verified8225_1260 : state8225_1260.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1260 state8225_1260 (by kernel_check_true)

def state8225_1261 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,4)],[0,2,3,4,5,6,7],169869312⟩

private def saved8225_1261 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1227 verified8225_1227 (
    PriceSearch.Saved.insert state8225_1228 verified8225_1228 (
    PriceSearch.Saved.insert state8225_1229 verified8225_1229 (
    PriceSearch.Saved.insert state8225_1230 verified8225_1230 (
    PriceSearch.Saved.insert state8225_1231 verified8225_1231 (
    PriceSearch.Saved.insert state8225_1232 verified8225_1232 (
    PriceSearch.Saved.insert state8225_1233 verified8225_1233 (
    PriceSearch.Saved.insert state8225_1234 verified8225_1234 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))))

theorem verified8225_1261 : state8225_1261.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1261 state8225_1261 (by kernel_check_true)

def state8225_1262 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,4)],[0,2,3,4,5,6,7],170852352⟩

private def saved8225_1262 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1171 verified8225_1171 (
    PriceSearch.Saved.insert state8225_1172 verified8225_1172 (
    PriceSearch.Saved.insert state8225_1173 verified8225_1173 (
    PriceSearch.Saved.insert state8225_1174 verified8225_1174 (
    PriceSearch.Saved.insert state8225_1175 verified8225_1175 (
    PriceSearch.Saved.insert state8225_1176 verified8225_1176 (
    PriceSearch.Saved.insert state8225_1177 verified8225_1177 (
    PriceSearch.Saved.insert state8225_1178 verified8225_1178 (
    PriceSearch.Saved.insert state8225_1179 verified8225_1179 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))

theorem verified8225_1262 : state8225_1262.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1262 state8225_1262 (by kernel_check_true)

def state8225_1263 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,4)],[0,2,3,4,5,6,7],170852352⟩

private def saved8225_1263 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1195 verified8225_1195 (
    PriceSearch.Saved.insert state8225_1196 verified8225_1196 (
    PriceSearch.Saved.insert state8225_1197 verified8225_1197 (
    PriceSearch.Saved.insert state8225_1198 verified8225_1198 (
    PriceSearch.Saved.insert state8225_1199 verified8225_1199 (
    PriceSearch.Saved.insert state8225_1200 verified8225_1200 (
    PriceSearch.Saved.insert state8225_1201 verified8225_1201 (
    PriceSearch.Saved.insert state8225_1202 verified8225_1202 (
    PriceSearch.Saved.insert state8225_1203 verified8225_1203 (
    PriceSearch.Saved.insert state8225_1204 verified8225_1204 (
    PriceSearch.Saved.insert state8225_1205 verified8225_1205 (
    PriceSearch.Saved.insert state8225_1206 verified8225_1206 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))))))))

theorem verified8225_1263 : state8225_1263.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1263 state8225_1263 (by kernel_check_true)

def state8225_1264 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,4)],[0,2,3,4,5,6,7],170852352⟩

private def saved8225_1264 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1181 verified8225_1181 (
    PriceSearch.Saved.insert state8225_1182 verified8225_1182 (
    PriceSearch.Saved.insert state8225_1183 verified8225_1183 (
    PriceSearch.Saved.insert state8225_1184 verified8225_1184 (
    PriceSearch.Saved.insert state8225_1185 verified8225_1185 (
    PriceSearch.Saved.insert state8225_1186 verified8225_1186 (
    PriceSearch.Saved.insert state8225_1187 verified8225_1187 (
    PriceSearch.Saved.insert state8225_1188 verified8225_1188 (
    PriceSearch.Saved.insert state8225_1189 verified8225_1189 (
    PriceSearch.Saved.insert state8225_1190 verified8225_1190 (
    PriceSearch.Saved.insert state8225_1191 verified8225_1191 (
    PriceSearch.Saved.insert state8225_1192 verified8225_1192 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))))))))

theorem verified8225_1264 : state8225_1264.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1264 state8225_1264 (by kernel_check_true)

def state8225_1265 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,3)],[0,2,3,4,5,6,7],117768192⟩

theorem verified8225_1265 : state8225_1265.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1265 (by kernel_check_true)

def state8225_1266 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,9)],[0,2,3,4,5,6,7],115802112⟩

private def saved8225_1266 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1245 verified8225_1245 (
    PriceSearch.Saved.insert state8225_1246 verified8225_1246 (
    PriceSearch.Saved.empty ledger8225 ranks8225))

theorem verified8225_1266 : state8225_1266.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1266 state8225_1266 (by kernel_check_true)

def state8225_1267 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,4)],[0,2,3,4,5,6,7],161021952⟩

private def saved8225_1267 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1236 verified8225_1236 (
    PriceSearch.Saved.insert state8225_1237 verified8225_1237 (
    PriceSearch.Saved.insert state8225_1238 verified8225_1238 (
    PriceSearch.Saved.insert state8225_1239 verified8225_1239 (
    PriceSearch.Saved.insert state8225_1240 verified8225_1240 (
    PriceSearch.Saved.insert state8225_1241 verified8225_1241 (
    PriceSearch.Saved.insert state8225_1242 verified8225_1242 (
    PriceSearch.Saved.insert state8225_1243 verified8225_1243 (
    PriceSearch.Saved.insert state8225_1244 verified8225_1244 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))

theorem verified8225_1267 : state8225_1267.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1267 state8225_1267 (by kernel_check_true)

def state8225_1268 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,1)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8225_1268 : state8225_1268.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1268 (by kernel_check_true)

def state8225_1269 : PriceSearch.SearchPosition := ⟨7,11,[(1,9,10)],[0,2,3,4,5,6,7],113590272⟩

theorem verified8225_1269 : state8225_1269.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1269 (by kernel_check_true)

def state8225_1270 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,5)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8225_1270 : state8225_1270.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1270 (by kernel_check_true)

def state8225_1271 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,7)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8225_1271 : state8225_1271.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1271 (by kernel_check_true)

def state8225_1272 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,9)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8225_1272 : state8225_1272.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1272 (by kernel_check_true)

def state8225_1273 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,9)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8225_1273 : state8225_1273.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1273 (by kernel_check_true)

def state8225_1274 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,9)],[0,2,3,4,5,6,7],112361472⟩

theorem verified8225_1274 : state8225_1274.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1274 (by kernel_check_true)

def state8225_1275 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,6)],[0,2,3,4,5,6,7],109903872⟩

private def saved8225_1275 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1247 verified8225_1247 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_1275 : state8225_1275.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1275 state8225_1275 (by kernel_check_true)

def state8225_1276 : PriceSearch.SearchPosition := ⟨7,10,[(1,1,9)],[0,2,3,4,5,6,7],113344512⟩

theorem verified8225_1276 : state8225_1276.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1276 (by kernel_check_true)

def state8225_1277 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,1)],[0,2,3,4,5,6,7],113836032⟩

theorem verified8225_1277 : state8225_1277.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1277 (by kernel_check_true)

def state8225_1278 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,5)],[0,2,3,4,5,6,7],114819072⟩

theorem verified8225_1278 : state8225_1278.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1278 (by kernel_check_true)

def state8225_1279 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,7)],[0,2,3,4,5,6,7],114819072⟩

theorem verified8225_1279 : state8225_1279.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1279 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_1280 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,6)],[0,2,3,4,5,6,7],111378432⟩

theorem verified8225_1280 : state8225_1280.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1280 (by kernel_check_true)

def state8225_1281 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,8)],[0,2,3,4,5,6,7],111378432⟩

theorem verified8225_1281 : state8225_1281.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1281 (by kernel_check_true)

def state8225_1282 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,3)],[0,2,3,4,5,6,7],114819072⟩

theorem verified8225_1282 : state8225_1282.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1282 (by kernel_check_true)

def state8225_1283 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,9)],[0,2,3,4,5,6,7],112361472⟩

theorem verified8225_1283 : state8225_1283.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1283 (by kernel_check_true)

def state8225_1284 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,9)],[0,2,3,4,5,6,7],112361472⟩

theorem verified8225_1284 : state8225_1284.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1284 (by kernel_check_true)

def state8225_1285 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,2)],[0,2,3,4,5,6,7],111378432⟩

theorem verified8225_1285 : state8225_1285.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1285 (by kernel_check_true)

def state8225_1286 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,5)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8225_1286 : state8225_1286.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1286 (by kernel_check_true)

def state8225_1287 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,7)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8225_1287 : state8225_1287.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1287 (by kernel_check_true)

def state8225_1288 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,5)],[0,2,3,4,5,6,7],110886912⟩

theorem verified8225_1288 : state8225_1288.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1288 (by kernel_check_true)

def state8225_1289 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,7)],[0,2,3,4,5,6,7],110886912⟩

theorem verified8225_1289 : state8225_1289.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1289 (by kernel_check_true)

def state8225_1290 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,7)],[0,2,3,4,5,6,7],117768192⟩

theorem verified8225_1290 : state8225_1290.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1290 (by kernel_check_true)

def state8225_1291 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,5)],[0,2,3,4,5,6,7],117768192⟩

theorem verified8225_1291 : state8225_1291.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1291 (by kernel_check_true)

def state8225_1292 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,5)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8225_1292 : state8225_1292.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1292 (by kernel_check_true)

def state8225_1293 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,7)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8225_1293 : state8225_1293.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1293 (by kernel_check_true)

def state8225_1294 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,3)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8225_1294 : state8225_1294.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1294 (by kernel_check_true)

def state8225_1295 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,3)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8225_1295 : state8225_1295.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1295 (by kernel_check_true)

def state8225_1296 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,1)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8225_1296 : state8225_1296.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1296 (by kernel_check_true)

def state8225_1297 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,1)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8225_1297 : state8225_1297.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1297 (by kernel_check_true)

def state8225_1298 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,6)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8225_1298 : state8225_1298.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1298 (by kernel_check_true)

def state8225_1299 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,8)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8225_1299 : state8225_1299.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1299 (by kernel_check_true)

def state8225_1300 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,8)],[0,2,3,4,5,6,7],110886912⟩

theorem verified8225_1300 : state8225_1300.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1300 (by kernel_check_true)

def state8225_1301 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,6)],[0,2,3,4,5,6,7],110886912⟩

theorem verified8225_1301 : state8225_1301.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1301 (by kernel_check_true)

def state8225_1302 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,6)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8225_1302 : state8225_1302.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1302 (by kernel_check_true)

def state8225_1303 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,8)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8225_1303 : state8225_1303.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1303 (by kernel_check_true)

def state8225_1304 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,6)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8225_1304 : state8225_1304.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1304 (by kernel_check_true)

def state8225_1305 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,7)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8225_1305 : state8225_1305.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1305 (by kernel_check_true)

def state8225_1306 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,8)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8225_1306 : state8225_1306.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1306 (by kernel_check_true)

def state8225_1307 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,5)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8225_1307 : state8225_1307.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1307 (by kernel_check_true)

def state8225_1308 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,3)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8225_1308 : state8225_1308.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1308 (by kernel_check_true)

def state8225_1309 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,3)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8225_1309 : state8225_1309.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1309 (by kernel_check_true)

def state8225_1310 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,2)],[0,2,3,4,5,6,7],110886912⟩

theorem verified8225_1310 : state8225_1310.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1310 (by kernel_check_true)

def state8225_1311 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,2)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8225_1311 : state8225_1311.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1311 (by kernel_check_true)

def state8225_1312 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,2)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8225_1312 : state8225_1312.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1312 (by kernel_check_true)

def state8225_1313 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,1)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8225_1313 : state8225_1313.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1313 (by kernel_check_true)

def state8225_1314 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,1)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8225_1314 : state8225_1314.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1314 (by kernel_check_true)

def state8225_1315 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,6)],[0,2,3,4,5,6,7],104005632⟩

theorem verified8225_1315 : state8225_1315.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1315 (by kernel_check_true)

def state8225_1316 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,1)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8225_1316 : state8225_1316.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1316 (by kernel_check_true)

def state8225_1317 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,2)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8225_1317 : state8225_1317.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1317 (by kernel_check_true)

def state8225_1318 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,2)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8225_1318 : state8225_1318.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1318 (by kernel_check_true)

def state8225_1319 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,8)],[0,2,3,4,5,6,7],104005632⟩

theorem verified8225_1319 : state8225_1319.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1319 (by kernel_check_true)

def state8225_1320 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,3)],[0,2,3,4,5,6,7],110886912⟩

theorem verified8225_1320 : state8225_1320.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1320 (by kernel_check_true)

def state8225_1321 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,2)],[0,2,3,4,5,6,7],104005632⟩

theorem verified8225_1321 : state8225_1321.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_1321 (by kernel_check_true)

def state8225_1322 : PriceSearch.SearchPosition := ledger8225.rootPosition

private def saved8225_1322 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_1248 verified8225_1248 (
    PriceSearch.Saved.insert state8225_1249 verified8225_1249 (
    PriceSearch.Saved.insert state8225_1250 verified8225_1250 (
    PriceSearch.Saved.insert state8225_1251 verified8225_1251 (
    PriceSearch.Saved.insert state8225_1252 verified8225_1252 (
    PriceSearch.Saved.insert state8225_1253 verified8225_1253 (
    PriceSearch.Saved.insert state8225_1254 verified8225_1254 (
    PriceSearch.Saved.insert state8225_1255 verified8225_1255 (
    PriceSearch.Saved.insert state8225_1256 verified8225_1256 (
    PriceSearch.Saved.insert state8225_1257 verified8225_1257 (
    PriceSearch.Saved.insert state8225_1258 verified8225_1258 (
    PriceSearch.Saved.insert state8225_1259 verified8225_1259 (
    PriceSearch.Saved.insert state8225_1260 verified8225_1260 (
    PriceSearch.Saved.insert state8225_1261 verified8225_1261 (
    PriceSearch.Saved.insert state8225_1262 verified8225_1262 (
    PriceSearch.Saved.insert state8225_1263 verified8225_1263 (
    PriceSearch.Saved.insert state8225_1264 verified8225_1264 (
    PriceSearch.Saved.insert state8225_1265 verified8225_1265 (
    PriceSearch.Saved.insert state8225_1266 verified8225_1266 (
    PriceSearch.Saved.insert state8225_1267 verified8225_1267 (
    PriceSearch.Saved.insert state8225_1268 verified8225_1268 (
    PriceSearch.Saved.insert state8225_1269 verified8225_1269 (
    PriceSearch.Saved.insert state8225_1270 verified8225_1270 (
    PriceSearch.Saved.insert state8225_1271 verified8225_1271 (
    PriceSearch.Saved.insert state8225_1272 verified8225_1272 (
    PriceSearch.Saved.insert state8225_1273 verified8225_1273 (
    PriceSearch.Saved.insert state8225_1274 verified8225_1274 (
    PriceSearch.Saved.insert state8225_1275 verified8225_1275 (
    PriceSearch.Saved.insert state8225_1276 verified8225_1276 (
    PriceSearch.Saved.insert state8225_1277 verified8225_1277 (
    PriceSearch.Saved.insert state8225_1278 verified8225_1278 (
    PriceSearch.Saved.insert state8225_1279 verified8225_1279 (
    PriceSearch.Saved.insert state8225_1280 verified8225_1280 (
    PriceSearch.Saved.insert state8225_1281 verified8225_1281 (
    PriceSearch.Saved.insert state8225_1282 verified8225_1282 (
    PriceSearch.Saved.insert state8225_1283 verified8225_1283 (
    PriceSearch.Saved.insert state8225_1284 verified8225_1284 (
    PriceSearch.Saved.insert state8225_1285 verified8225_1285 (
    PriceSearch.Saved.insert state8225_1286 verified8225_1286 (
    PriceSearch.Saved.insert state8225_1287 verified8225_1287 (
    PriceSearch.Saved.insert state8225_1288 verified8225_1288 (
    PriceSearch.Saved.insert state8225_1289 verified8225_1289 (
    PriceSearch.Saved.insert state8225_1290 verified8225_1290 (
    PriceSearch.Saved.insert state8225_1291 verified8225_1291 (
    PriceSearch.Saved.insert state8225_1292 verified8225_1292 (
    PriceSearch.Saved.insert state8225_1293 verified8225_1293 (
    PriceSearch.Saved.insert state8225_1294 verified8225_1294 (
    PriceSearch.Saved.insert state8225_1295 verified8225_1295 (
    PriceSearch.Saved.insert state8225_1296 verified8225_1296 (
    PriceSearch.Saved.insert state8225_1297 verified8225_1297 (
    PriceSearch.Saved.insert state8225_1298 verified8225_1298 (
    PriceSearch.Saved.insert state8225_1299 verified8225_1299 (
    PriceSearch.Saved.insert state8225_1300 verified8225_1300 (
    PriceSearch.Saved.insert state8225_1301 verified8225_1301 (
    PriceSearch.Saved.insert state8225_1302 verified8225_1302 (
    PriceSearch.Saved.insert state8225_1303 verified8225_1303 (
    PriceSearch.Saved.insert state8225_1304 verified8225_1304 (
    PriceSearch.Saved.insert state8225_1305 verified8225_1305 (
    PriceSearch.Saved.insert state8225_1306 verified8225_1306 (
    PriceSearch.Saved.insert state8225_1307 verified8225_1307 (
    PriceSearch.Saved.insert state8225_1308 verified8225_1308 (
    PriceSearch.Saved.insert state8225_1309 verified8225_1309 (
    PriceSearch.Saved.insert state8225_1310 verified8225_1310 (
    PriceSearch.Saved.insert state8225_1311 verified8225_1311 (
    PriceSearch.Saved.insert state8225_1312 verified8225_1312 (
    PriceSearch.Saved.insert state8225_1313 verified8225_1313 (
    PriceSearch.Saved.insert state8225_1314 verified8225_1314 (
    PriceSearch.Saved.insert state8225_1315 verified8225_1315 (
    PriceSearch.Saved.insert state8225_1316 verified8225_1316 (
    PriceSearch.Saved.insert state8225_1317 verified8225_1317 (
    PriceSearch.Saved.insert state8225_1318 verified8225_1318 (
    PriceSearch.Saved.insert state8225_1319 verified8225_1319 (
    PriceSearch.Saved.insert state8225_1320 verified8225_1320 (
    PriceSearch.Saved.insert state8225_1321 verified8225_1321 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8225_1322 : state8225_1322.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_1322 state8225_1322 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
