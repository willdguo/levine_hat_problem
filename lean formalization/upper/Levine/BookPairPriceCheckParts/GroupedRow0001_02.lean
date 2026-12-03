import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow0001_01

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0896 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,6)],[0,4,5,6,7],636813312⟩

private def saved0001_0896 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0886 verified0001_0886 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0896 : state0001_0896.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0896 state0001_0896 (by kernel_check_true)

def state0001_0897 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,5)],[0,4,5,6,7],636813312⟩

private def saved0001_0897 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0885 verified0001_0885 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0897 : state0001_0897.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0897 state0001_0897 (by kernel_check_true)

def state0001_0898 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,0)],[0,4,5,6,7],603389952⟩

theorem verified0001_0898 : state0001_0898.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0898 (by kernel_check_true)

def state0001_0899 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,0,2)],[0,4,5,6,7],581763072⟩

theorem verified0001_0899 : state0001_0899.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0899 (by kernel_check_true)

def state0001_0900 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,10),(2,11,2)],[0,4,5,6,7],564314112⟩

theorem verified0001_0900 : state0001_0900.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0900 (by kernel_check_true)

def state0001_0901 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,10),(2,11,10)],[0,4,5,6,7],553746432⟩

theorem verified0001_0901 : state0001_0901.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0901 (by kernel_check_true)

def state0001_0902 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,10),(2,0,11)],[0,4,5,6,7],543424512⟩

theorem verified0001_0902 : state0001_0902.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0902 (by kernel_check_true)

def state0001_0903 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,3,2)],[0,4,5,6,7],560627712⟩

theorem verified0001_0903 : state0001_0903.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0903 (by kernel_check_true)

def state0001_0904 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,4,2)],[0,4,5,6,7],560627712⟩

theorem verified0001_0904 : state0001_0904.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0904 (by kernel_check_true)

def state0001_0905 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,8,2)],[0,4,5,6,7],563085312⟩

theorem verified0001_0905 : state0001_0905.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0905 (by kernel_check_true)

def state0001_0906 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,9,2)],[0,4,5,6,7],563085312⟩

theorem verified0001_0906 : state0001_0906.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0906 (by kernel_check_true)

def state0001_0907 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,5,2)],[0,4,5,6,7],562593792⟩

theorem verified0001_0907 : state0001_0907.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0907 (by kernel_check_true)

def state0001_0908 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,6,2)],[0,4,5,6,7],562593792⟩

theorem verified0001_0908 : state0001_0908.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0908 (by kernel_check_true)

def state0001_0909 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,7,2)],[0,4,5,6,7],561610752⟩

theorem verified0001_0909 : state0001_0909.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0909 (by kernel_check_true)

def state0001_0910 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,4,10)],[0,4,5,6,7],549814272⟩

theorem verified0001_0910 : state0001_0910.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0910 (by kernel_check_true)

def state0001_0911 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,0,10)],[0,4,5,6,7],565051392⟩

theorem verified0001_0911 : state0001_0911.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0911 (by kernel_check_true)

def state0001_0912 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,10,2)],[0,4,5,6,7],528678912⟩

theorem verified0001_0912 : state0001_0912.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0912 (by kernel_check_true)

def state0001_0913 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,8,10)],[0,4,5,6,7],552271872⟩

theorem verified0001_0913 : state0001_0913.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0913 (by kernel_check_true)

def state0001_0914 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,9,10)],[0,4,5,6,7],552271872⟩

theorem verified0001_0914 : state0001_0914.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0914 (by kernel_check_true)

def state0001_0915 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,3,10)],[0,4,5,6,7],549814272⟩

theorem verified0001_0915 : state0001_0915.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0915 (by kernel_check_true)

def state0001_0916 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,5,10)],[0,4,5,6,7],549322752⟩

theorem verified0001_0916 : state0001_0916.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0916 (by kernel_check_true)

def state0001_0917 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,6,10)],[0,4,5,6,7],549322752⟩

theorem verified0001_0917 : state0001_0917.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0917 (by kernel_check_true)

def state0001_0918 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,7,10)],[0,4,5,6,7],546373632⟩

theorem verified0001_0918 : state0001_0918.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0918 (by kernel_check_true)

def state0001_0919 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,0,3)],[0,4,5,6,7],545390592⟩

theorem verified0001_0919 : state0001_0919.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0919 (by kernel_check_true)

def state0001_0920 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,0,8)],[0,4,5,6,7],540475392⟩

theorem verified0001_0920 : state0001_0920.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0920 (by kernel_check_true)

def state0001_0921 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,0,9)],[0,4,5,6,7],540475392⟩

theorem verified0001_0921 : state0001_0921.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0921 (by kernel_check_true)

def state0001_0922 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,0,5)],[0,4,5,6,7],537526272⟩

theorem verified0001_0922 : state0001_0922.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0922 (by kernel_check_true)

def state0001_0923 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,0,6)],[0,4,5,6,7],537526272⟩

theorem verified0001_0923 : state0001_0923.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0923 (by kernel_check_true)

def state0001_0924 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,0,7)],[0,4,5,6,7],537526272⟩

theorem verified0001_0924 : state0001_0924.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0924 (by kernel_check_true)

def state0001_0925 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,0,4)],[0,4,5,6,7],545390592⟩

theorem verified0001_0925 : state0001_0925.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0925 (by kernel_check_true)

def state0001_0926 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,1),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1083113472⟩

theorem verified0001_0926 : state0001_0926.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0926 (by kernel_check_true)

def state0001_0927 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,1),(2,1,2),(4,1,3)],[0,5,6,7],883556352⟩

private def saved0001_0927 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0926 verified0001_0926 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0927 : state0001_0927.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0927 state0001_0927 (by kernel_check_true)

def state0001_0928 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,1),(2,1,2),(4,1,10)],[0,5,6,7],824573952⟩

theorem verified0001_0928 : state0001_0928.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0928 (by kernel_check_true)

def state0001_0929 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,1),(2,1,2),(4,1,4)],[0,5,6,7],818675712⟩

theorem verified0001_0929 : state0001_0929.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0929 (by kernel_check_true)

def state0001_0930 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,1),(2,1,2),(4,1,8)],[0,5,6,7],821624832⟩

theorem verified0001_0930 : state0001_0930.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0930 (by kernel_check_true)

def state0001_0931 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,1),(2,1,2),(4,1,9)],[0,5,6,7],821624832⟩

theorem verified0001_0931 : state0001_0931.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0931 (by kernel_check_true)

def state0001_0932 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,1),(2,1,2),(4,1,5)],[0,5,6,7],818675712⟩

theorem verified0001_0932 : state0001_0932.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0932 (by kernel_check_true)

def state0001_0933 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,1),(2,1,2),(4,1,7)],[0,5,6,7],818675712⟩

theorem verified0001_0933 : state0001_0933.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0933 (by kernel_check_true)

def state0001_0934 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,1),(2,1,2),(4,1,6)],[0,5,6,7],816709632⟩

theorem verified0001_0934 : state0001_0934.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0934 (by kernel_check_true)

def state0001_0935 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,2)],[0,4,5,6,7],656474112⟩

private def saved0001_0935 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0927 verified0001_0927 (
    PriceSearch.Saved.insert state0001_0928 verified0001_0928 (
    PriceSearch.Saved.insert state0001_0929 verified0001_0929 (
    PriceSearch.Saved.insert state0001_0930 verified0001_0930 (
    PriceSearch.Saved.insert state0001_0931 verified0001_0931 (
    PriceSearch.Saved.insert state0001_0932 verified0001_0932 (
    PriceSearch.Saved.insert state0001_0933 verified0001_0933 (
    PriceSearch.Saved.insert state0001_0934 verified0001_0934 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_0935 : state0001_0935.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0935 state0001_0935 (by kernel_check_true)

def state0001_0936 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,1),(2,1,10)],[0,4,5,6,7],603389952⟩

theorem verified0001_0936 : state0001_0936.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0936 (by kernel_check_true)

def state0001_0937 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,3)],[0,4,5,6,7],603389952⟩

theorem verified0001_0937 : state0001_0937.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0937 (by kernel_check_true)

def state0001_0938 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,8)],[0,4,5,6,7],600440832⟩

theorem verified0001_0938 : state0001_0938.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0938 (by kernel_check_true)

def state0001_0939 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,9)],[0,4,5,6,7],600440832⟩

theorem verified0001_0939 : state0001_0939.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0939 (by kernel_check_true)

def state0001_0940 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,6)],[0,4,5,6,7],596508672⟩

theorem verified0001_0940 : state0001_0940.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0940 (by kernel_check_true)

def state0001_0941 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,5)],[0,4,5,6,7],596508672⟩

theorem verified0001_0941 : state0001_0941.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0941 (by kernel_check_true)

def state0001_0942 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,7)],[0,4,5,6,7],594542592⟩

theorem verified0001_0942 : state0001_0942.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0942 (by kernel_check_true)

def state0001_0943 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,4)],[0,4,5,6,7],603389952⟩

theorem verified0001_0943 : state0001_0943.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0943 (by kernel_check_true)

def state0001_0944 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,4,2)],[0,4,5,6,7],562102272⟩

theorem verified0001_0944 : state0001_0944.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0944 (by kernel_check_true)

def state0001_0945 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,0,2)],[0,4,5,6,7],566034432⟩

theorem verified0001_0945 : state0001_0945.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0945 (by kernel_check_true)

def state0001_0946 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,1),(2,10,2)],[0,4,5,6,7],566525952⟩

theorem verified0001_0946 : state0001_0946.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0946 (by kernel_check_true)

def state0001_0947 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,0)],[0,4,5,6,7],559153152⟩

theorem verified0001_0947 : state0001_0947.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0947 (by kernel_check_true)

def state0001_0948 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,3,2)],[0,4,5,6,7],562102272⟩

theorem verified0001_0948 : state0001_0948.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0948 (by kernel_check_true)

def state0001_0949 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,8,2)],[0,4,5,6,7],562102272⟩

theorem verified0001_0949 : state0001_0949.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0949 (by kernel_check_true)

def state0001_0950 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,9,2)],[0,4,5,6,7],562102272⟩

theorem verified0001_0950 : state0001_0950.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0950 (by kernel_check_true)

def state0001_0951 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,5,2)],[0,4,5,6,7],559153152⟩

theorem verified0001_0951 : state0001_0951.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0951 (by kernel_check_true)

def state0001_0952 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,6,2)],[0,4,5,6,7],559153152⟩

theorem verified0001_0952 : state0001_0952.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0952 (by kernel_check_true)

def state0001_0953 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,7,2)],[0,4,5,6,7],555220992⟩

theorem verified0001_0953 : state0001_0953.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0953 (by kernel_check_true)

def state0001_0954 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,1),(2,0,10)],[0,4,5,6,7],530644992⟩

theorem verified0001_0954 : state0001_0954.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0954 (by kernel_check_true)

def state0001_0955 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,4,3)],[0,4,5,6,7],522780672⟩

theorem verified0001_0955 : state0001_0955.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0955 (by kernel_check_true)

def state0001_0956 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,0,3)],[0,4,5,6,7],530644992⟩

theorem verified0001_0956 : state0001_0956.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0956 (by kernel_check_true)

def state0001_0957 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,0,8)],[0,4,5,6,7],527695872⟩

theorem verified0001_0957 : state0001_0957.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0957 (by kernel_check_true)

def state0001_0958 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,0,9)],[0,4,5,6,7],527695872⟩

theorem verified0001_0958 : state0001_0958.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0958 (by kernel_check_true)

def state0001_0959 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1342636032⟩

theorem verified0001_0959 : state0001_0959.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0959 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0960 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1115553792⟩

private def saved0001_0960 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0959 verified0001_0959 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0960 : state0001_0960.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0960 state0001_0960 (by kernel_check_true)

def state0001_0961 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1066401792⟩

theorem verified0001_0961 : state0001_0961.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0961 (by kernel_check_true)

def state0001_0962 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1061486592⟩

theorem verified0001_0962 : state0001_0962.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0962 (by kernel_check_true)

def state0001_0963 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1064927232⟩

theorem verified0001_0963 : state0001_0963.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0963 (by kernel_check_true)

def state0001_0964 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,3)],[0,5,6,7],909115392⟩

private def saved0001_0964 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0960 verified0001_0960 (
    PriceSearch.Saved.insert state0001_0961 verified0001_0961 (
    PriceSearch.Saved.insert state0001_0962 verified0001_0962 (
    PriceSearch.Saved.insert state0001_0963 verified0001_0963 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_0964 : state0001_0964.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0964 state0001_0964 (by kernel_check_true)

def state0001_0965 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,8),(2,1,2),(4,1,10)],[0,5,6,7],851116032⟩

theorem verified0001_0965 : state0001_0965.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0965 (by kernel_check_true)

def state0001_0966 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,2)],[0,5,6,7],849149952⟩

theorem verified0001_0966 : state0001_0966.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0966 (by kernel_check_true)

def state0001_0967 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,9)],[0,5,6,7],849149952⟩

theorem verified0001_0967 : state0001_0967.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0967 (by kernel_check_true)

def state0001_0968 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,7)],[0,5,6,7],847183872⟩

theorem verified0001_0968 : state0001_0968.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0968 (by kernel_check_true)

def state0001_0969 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,6)],[0,5,6,7],844234752⟩

theorem verified0001_0969 : state0001_0969.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0969 (by kernel_check_true)

def state0001_0970 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,8)],[0,5,6,7],844234752⟩

theorem verified0001_0970 : state0001_0970.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0970 (by kernel_check_true)

def state0001_0971 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,5)],[0,5,6,7],847183872⟩

theorem verified0001_0971 : state0001_0971.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0971 (by kernel_check_true)

def state0001_0972 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,0)],[0,5,6,7],846200832⟩

theorem verified0001_0972 : state0001_0972.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0972 (by kernel_check_true)

def state0001_0973 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,4)],[0,5,6,7],833421312⟩

theorem verified0001_0973 : state0001_0973.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0973 (by kernel_check_true)

def state0001_0974 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,2,3)],[0,5,6,7],797048832⟩

theorem verified0001_0974 : state0001_0974.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0974 (by kernel_check_true)

def state0001_0975 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,3),(4,1,3)],[0,5,6,7],851116032⟩

theorem verified0001_0975 : state0001_0975.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0975 (by kernel_check_true)

def state0001_0976 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,4),(4,1,3)],[0,5,6,7],848166912⟩

theorem verified0001_0976 : state0001_0976.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0976 (by kernel_check_true)

def state0001_0977 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,8),(2,1,10),(4,1,3)],[0,5,6,7],857014272⟩

theorem verified0001_0977 : state0001_0977.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0977 (by kernel_check_true)

def state0001_0978 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,8),(2,1,10),(4,1,11)],[0,5,6,7],801226752⟩

theorem verified0001_0978 : state0001_0978.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0978 (by kernel_check_true)

def state0001_0979 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,8),(2,1,8),(4,1,3),(5,0,4)],[0,6,7],1091960832⟩

theorem verified0001_0979 : state0001_0979.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0979 (by kernel_check_true)

def state0001_0980 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,8),(4,1,3)],[0,5,6,7],880607232⟩

private def saved0001_0980 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0979 verified0001_0979 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0980 : state0001_0980.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0980 state0001_0980 (by kernel_check_true)

def state0001_0981 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,8),(2,1,8),(4,1,10)],[0,5,6,7],828506112⟩

theorem verified0001_0981 : state0001_0981.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0981 (by kernel_check_true)

def state0001_0982 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,8),(4,1,2)],[0,5,6,7],833421312⟩

theorem verified0001_0982 : state0001_0982.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0982 (by kernel_check_true)

def state0001_0983 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,8),(4,1,9)],[0,5,6,7],829489152⟩

theorem verified0001_0983 : state0001_0983.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0983 (by kernel_check_true)

def state0001_0984 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,8),(4,1,5)],[0,5,6,7],826540032⟩

theorem verified0001_0984 : state0001_0984.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0984 (by kernel_check_true)

def state0001_0985 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,8),(4,1,0)],[0,5,6,7],824573952⟩

theorem verified0001_0985 : state0001_0985.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0985 (by kernel_check_true)

def state0001_0986 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,8),(4,1,7)],[0,5,6,7],823590912⟩

theorem verified0001_0986 : state0001_0986.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0986 (by kernel_check_true)

def state0001_0987 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,8),(4,1,6)],[0,5,6,7],822607872⟩

theorem verified0001_0987 : state0001_0987.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0987 (by kernel_check_true)

def state0001_0988 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,9),(4,1,3)],[0,5,6,7],854065152⟩

theorem verified0001_0988 : state0001_0988.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0988 (by kernel_check_true)

def state0001_0989 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,5),(5,0,4)],[0,4,6,7],853082112⟩

theorem verified0001_0989 : state0001_0989.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0989 (by kernel_check_true)

def state0001_0990 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,6),(5,0,4)],[0,4,6,7],852099072⟩

theorem verified0001_0990 : state0001_0990.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0990 (by kernel_check_true)

def state0001_0991 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,7),(5,0,4)],[0,4,6,7],852099072⟩

theorem verified0001_0991 : state0001_0991.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0991 (by kernel_check_true)

def state0001_0992 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,2)],[0,4,5,6,7],686948352⟩

private def saved0001_0992 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0964 verified0001_0964 (
    PriceSearch.Saved.insert state0001_0965 verified0001_0965 (
    PriceSearch.Saved.insert state0001_0966 verified0001_0966 (
    PriceSearch.Saved.insert state0001_0967 verified0001_0967 (
    PriceSearch.Saved.insert state0001_0968 verified0001_0968 (
    PriceSearch.Saved.insert state0001_0969 verified0001_0969 (
    PriceSearch.Saved.insert state0001_0970 verified0001_0970 (
    PriceSearch.Saved.insert state0001_0971 verified0001_0971 (
    PriceSearch.Saved.insert state0001_0972 verified0001_0972 (
    PriceSearch.Saved.insert state0001_0973 verified0001_0973 (
    PriceSearch.Saved.insert state0001_0974 verified0001_0974 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_0992 : state0001_0992.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0992 state0001_0992 (by kernel_check_true)

def state0001_0993 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,8),(2,1,10)],[0,4,5,6,7],639762432⟩

private def saved0001_0993 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0977 verified0001_0977 (
    PriceSearch.Saved.insert state0001_0978 verified0001_0978 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_0993 : state0001_0993.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0993 state0001_0993 (by kernel_check_true)

def state0001_0994 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,8)],[0,4,5,6,7],659423232⟩

private def saved0001_0994 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0980 verified0001_0980 (
    PriceSearch.Saved.insert state0001_0981 verified0001_0981 (
    PriceSearch.Saved.insert state0001_0982 verified0001_0982 (
    PriceSearch.Saved.insert state0001_0983 verified0001_0983 (
    PriceSearch.Saved.insert state0001_0984 verified0001_0984 (
    PriceSearch.Saved.insert state0001_0985 verified0001_0985 (
    PriceSearch.Saved.insert state0001_0986 verified0001_0986 (
    PriceSearch.Saved.insert state0001_0987 verified0001_0987 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_0994 : state0001_0994.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0994 state0001_0994 (by kernel_check_true)

def state0001_0995 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,9)],[0,4,5,6,7],641728512⟩

private def saved0001_0995 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0988 verified0001_0988 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0995 : state0001_0995.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0995 state0001_0995 (by kernel_check_true)

def state0001_0996 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,3)],[0,4,5,6,7],641728512⟩

private def saved0001_0996 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0975 verified0001_0975 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0996 : state0001_0996.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0996 state0001_0996 (by kernel_check_true)

def state0001_0997 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,4)],[0,4,5,6,7],641728512⟩

private def saved0001_0997 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0976 verified0001_0976 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0997 : state0001_0997.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0997 state0001_0997 (by kernel_check_true)

def state0001_0998 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,5)],[0,4,5,6,7],633864192⟩

private def saved0001_0998 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0989 verified0001_0989 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0998 : state0001_0998.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0998 state0001_0998 (by kernel_check_true)

def state0001_0999 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,6)],[0,4,5,6,7],633864192⟩

private def saved0001_0999 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0990 verified0001_0990 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0999 : state0001_0999.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0999 state0001_0999 (by kernel_check_true)

def state0001_1000 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,7)],[0,4,5,6,7],633864192⟩

private def saved0001_1000 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0991 verified0001_0991 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1000 : state0001_1000.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1000 state0001_1000 (by kernel_check_true)

def state0001_1001 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,0)],[0,4,5,6,7],600440832⟩

theorem verified0001_1001 : state0001_1001.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1001 (by kernel_check_true)

def state0001_1002 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,0,2)],[0,4,5,6,7],578813952⟩

theorem verified0001_1002 : state0001_1002.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1002 (by kernel_check_true)

def state0001_1003 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,8),(2,10,2)],[0,4,5,6,7],564559872⟩

theorem verified0001_1003 : state0001_1003.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1003 (by kernel_check_true)

def state0001_1004 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,8),(2,10,8)],[0,4,5,6,7],552271872⟩

theorem verified0001_1004 : state0001_1004.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1004 (by kernel_check_true)

def state0001_1005 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,8),(2,0,10)],[0,4,5,6,7],540475392⟩

theorem verified0001_1005 : state0001_1005.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1005 (by kernel_check_true)

def state0001_1006 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,3,2)],[0,4,5,6,7],560136192⟩

theorem verified0001_1006 : state0001_1006.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1006 (by kernel_check_true)

def state0001_1007 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,4,2)],[0,4,5,6,7],560136192⟩

theorem verified0001_1007 : state0001_1007.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1007 (by kernel_check_true)

def state0001_1008 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,9,2)],[0,4,5,6,7],558170112⟩

theorem verified0001_1008 : state0001_1008.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1008 (by kernel_check_true)

def state0001_1009 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,5,2)],[0,4,5,6,7],561119232⟩

theorem verified0001_1009 : state0001_1009.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1009 (by kernel_check_true)

def state0001_1010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,6,2)],[0,4,5,6,7],561119232⟩

theorem verified0001_1010 : state0001_1010.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1010 (by kernel_check_true)

def state0001_1011 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,7,2)],[0,4,5,6,7],563085312⟩

theorem verified0001_1011 : state0001_1011.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1011 (by kernel_check_true)

def state0001_1012 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,4,8)],[0,4,5,6,7],547356672⟩

theorem verified0001_1012 : state0001_1012.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1012 (by kernel_check_true)

def state0001_1013 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,0,8)],[0,4,5,6,7],559153152⟩

theorem verified0001_1013 : state0001_1013.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1013 (by kernel_check_true)

def state0001_1014 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,8,2)],[0,4,5,6,7],527695872⟩

theorem verified0001_1014 : state0001_1014.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1014 (by kernel_check_true)

def state0001_1015 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,3,8)],[0,4,5,6,7],547356672⟩

theorem verified0001_1015 : state0001_1015.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1015 (by kernel_check_true)

def state0001_1016 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,9,8)],[0,4,5,6,7],555220992⟩

theorem verified0001_1016 : state0001_1016.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1016 (by kernel_check_true)

def state0001_1017 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,7,8)],[0,4,5,6,7],545390592⟩

theorem verified0001_1017 : state0001_1017.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1017 (by kernel_check_true)

def state0001_1018 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,5,8)],[0,4,5,6,7],544407552⟩

theorem verified0001_1018 : state0001_1018.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1018 (by kernel_check_true)

def state0001_1019 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,6,8)],[0,4,5,6,7],544407552⟩

theorem verified0001_1019 : state0001_1019.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1019 (by kernel_check_true)

def state0001_1020 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1342636032⟩

theorem verified0001_1020 : state0001_1020.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1020 (by kernel_check_true)

def state0001_1021 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1115553792⟩

private def saved0001_1021 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1020 verified0001_1020 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1021 : state0001_1021.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1021 state0001_1021 (by kernel_check_true)

def state0001_1022 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1066401792⟩

theorem verified0001_1022 : state0001_1022.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1022 (by kernel_check_true)

def state0001_1023 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1061486592⟩

theorem verified0001_1023 : state0001_1023.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1023 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1024 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1064927232⟩

theorem verified0001_1024 : state0001_1024.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1024 (by kernel_check_true)

def state0001_1025 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,3)],[0,5,6,7],909115392⟩

private def saved0001_1025 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1021 verified0001_1021 (
    PriceSearch.Saved.insert state0001_1022 verified0001_1022 (
    PriceSearch.Saved.insert state0001_1023 verified0001_1023 (
    PriceSearch.Saved.insert state0001_1024 verified0001_1024 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_1025 : state0001_1025.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1025 state0001_1025 (by kernel_check_true)

def state0001_1026 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,9),(2,1,2),(4,1,10)],[0,5,6,7],851116032⟩

theorem verified0001_1026 : state0001_1026.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1026 (by kernel_check_true)

def state0001_1027 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,2)],[0,5,6,7],849149952⟩

theorem verified0001_1027 : state0001_1027.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1027 (by kernel_check_true)

def state0001_1028 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,8)],[0,5,6,7],849149952⟩

theorem verified0001_1028 : state0001_1028.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1028 (by kernel_check_true)

def state0001_1029 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,7)],[0,5,6,7],847183872⟩

theorem verified0001_1029 : state0001_1029.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1029 (by kernel_check_true)

def state0001_1030 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,6)],[0,5,6,7],844234752⟩

theorem verified0001_1030 : state0001_1030.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1030 (by kernel_check_true)

def state0001_1031 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,9)],[0,5,6,7],844234752⟩

theorem verified0001_1031 : state0001_1031.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1031 (by kernel_check_true)

def state0001_1032 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,5)],[0,5,6,7],847183872⟩

theorem verified0001_1032 : state0001_1032.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1032 (by kernel_check_true)

def state0001_1033 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,0)],[0,5,6,7],846200832⟩

theorem verified0001_1033 : state0001_1033.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1033 (by kernel_check_true)

def state0001_1034 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,4)],[0,5,6,7],833421312⟩

theorem verified0001_1034 : state0001_1034.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1034 (by kernel_check_true)

def state0001_1035 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,2,3)],[0,5,6,7],797048832⟩

theorem verified0001_1035 : state0001_1035.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1035 (by kernel_check_true)

def state0001_1036 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,3),(4,1,3)],[0,5,6,7],851116032⟩

theorem verified0001_1036 : state0001_1036.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1036 (by kernel_check_true)

def state0001_1037 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,4),(4,1,3)],[0,5,6,7],848166912⟩

theorem verified0001_1037 : state0001_1037.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1037 (by kernel_check_true)

def state0001_1038 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,9),(2,1,10),(4,1,3)],[0,5,6,7],857014272⟩

theorem verified0001_1038 : state0001_1038.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1038 (by kernel_check_true)

def state0001_1039 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,9),(2,1,10),(4,1,11)],[0,5,6,7],801226752⟩

theorem verified0001_1039 : state0001_1039.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1039 (by kernel_check_true)

def state0001_1040 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,8),(4,1,3)],[0,5,6,7],854065152⟩

theorem verified0001_1040 : state0001_1040.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1040 (by kernel_check_true)

def state0001_1041 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,3),(5,0,4)],[0,6,7],1091960832⟩

theorem verified0001_1041 : state0001_1041.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1041 (by kernel_check_true)

def state0001_1042 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,3)],[0,5,6,7],880607232⟩

private def saved0001_1042 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1041 verified0001_1041 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1042 : state0001_1042.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1042 state0001_1042 (by kernel_check_true)

def state0001_1043 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,9),(2,1,9),(4,1,10)],[0,5,6,7],828506112⟩

theorem verified0001_1043 : state0001_1043.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1043 (by kernel_check_true)

def state0001_1044 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,2)],[0,5,6,7],833421312⟩

theorem verified0001_1044 : state0001_1044.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1044 (by kernel_check_true)

def state0001_1045 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,8)],[0,5,6,7],829489152⟩

theorem verified0001_1045 : state0001_1045.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1045 (by kernel_check_true)

def state0001_1046 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,5)],[0,5,6,7],826540032⟩

theorem verified0001_1046 : state0001_1046.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1046 (by kernel_check_true)

def state0001_1047 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,0)],[0,5,6,7],824573952⟩

theorem verified0001_1047 : state0001_1047.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1047 (by kernel_check_true)

def state0001_1048 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,7)],[0,5,6,7],823590912⟩

theorem verified0001_1048 : state0001_1048.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1048 (by kernel_check_true)

def state0001_1049 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,6)],[0,5,6,7],822607872⟩

theorem verified0001_1049 : state0001_1049.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1049 (by kernel_check_true)

def state0001_1050 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,5),(5,0,4)],[0,4,6,7],853082112⟩

theorem verified0001_1050 : state0001_1050.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1050 (by kernel_check_true)

def state0001_1051 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,6),(5,0,4)],[0,4,6,7],852099072⟩

theorem verified0001_1051 : state0001_1051.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1051 (by kernel_check_true)

def state0001_1052 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,7),(5,0,4)],[0,4,6,7],852099072⟩

theorem verified0001_1052 : state0001_1052.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1052 (by kernel_check_true)

def state0001_1053 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,2)],[0,4,5,6,7],686948352⟩

private def saved0001_1053 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1025 verified0001_1025 (
    PriceSearch.Saved.insert state0001_1026 verified0001_1026 (
    PriceSearch.Saved.insert state0001_1027 verified0001_1027 (
    PriceSearch.Saved.insert state0001_1028 verified0001_1028 (
    PriceSearch.Saved.insert state0001_1029 verified0001_1029 (
    PriceSearch.Saved.insert state0001_1030 verified0001_1030 (
    PriceSearch.Saved.insert state0001_1031 verified0001_1031 (
    PriceSearch.Saved.insert state0001_1032 verified0001_1032 (
    PriceSearch.Saved.insert state0001_1033 verified0001_1033 (
    PriceSearch.Saved.insert state0001_1034 verified0001_1034 (
    PriceSearch.Saved.insert state0001_1035 verified0001_1035 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_1053 : state0001_1053.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1053 state0001_1053 (by kernel_check_true)

def state0001_1054 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(2,1,10)],[0,4,5,6,7],639762432⟩

private def saved0001_1054 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1038 verified0001_1038 (
    PriceSearch.Saved.insert state0001_1039 verified0001_1039 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_1054 : state0001_1054.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1054 state0001_1054 (by kernel_check_true)

def state0001_1055 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,9)],[0,4,5,6,7],659423232⟩

private def saved0001_1055 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1042 verified0001_1042 (
    PriceSearch.Saved.insert state0001_1043 verified0001_1043 (
    PriceSearch.Saved.insert state0001_1044 verified0001_1044 (
    PriceSearch.Saved.insert state0001_1045 verified0001_1045 (
    PriceSearch.Saved.insert state0001_1046 verified0001_1046 (
    PriceSearch.Saved.insert state0001_1047 verified0001_1047 (
    PriceSearch.Saved.insert state0001_1048 verified0001_1048 (
    PriceSearch.Saved.insert state0001_1049 verified0001_1049 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_1055 : state0001_1055.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1055 state0001_1055 (by kernel_check_true)

def state0001_1056 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,8)],[0,4,5,6,7],641728512⟩

private def saved0001_1056 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1040 verified0001_1040 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1056 : state0001_1056.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1056 state0001_1056 (by kernel_check_true)

def state0001_1057 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,3)],[0,4,5,6,7],641728512⟩

private def saved0001_1057 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1036 verified0001_1036 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1057 : state0001_1057.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1057 state0001_1057 (by kernel_check_true)

def state0001_1058 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,4)],[0,4,5,6,7],641728512⟩

private def saved0001_1058 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1037 verified0001_1037 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1058 : state0001_1058.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1058 state0001_1058 (by kernel_check_true)

def state0001_1059 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,5)],[0,4,5,6,7],633864192⟩

private def saved0001_1059 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1050 verified0001_1050 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1059 : state0001_1059.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1059 state0001_1059 (by kernel_check_true)

def state0001_1060 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,6)],[0,4,5,6,7],633864192⟩

private def saved0001_1060 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1051 verified0001_1051 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1060 : state0001_1060.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1060 state0001_1060 (by kernel_check_true)

def state0001_1061 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,7)],[0,4,5,6,7],633864192⟩

private def saved0001_1061 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1052 verified0001_1052 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1061 : state0001_1061.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1061 state0001_1061 (by kernel_check_true)

def state0001_1062 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,0)],[0,4,5,6,7],600440832⟩

theorem verified0001_1062 : state0001_1062.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1062 (by kernel_check_true)

def state0001_1063 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,0,2)],[0,4,5,6,7],578813952⟩

theorem verified0001_1063 : state0001_1063.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1063 (by kernel_check_true)

def state0001_1064 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(2,10,2)],[0,4,5,6,7],564559872⟩

theorem verified0001_1064 : state0001_1064.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1064 (by kernel_check_true)

def state0001_1065 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(2,10,9)],[0,4,5,6,7],552271872⟩

theorem verified0001_1065 : state0001_1065.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1065 (by kernel_check_true)

def state0001_1066 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(2,0,10)],[0,4,5,6,7],540475392⟩

theorem verified0001_1066 : state0001_1066.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1066 (by kernel_check_true)

def state0001_1067 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,3,2)],[0,4,5,6,7],560136192⟩

theorem verified0001_1067 : state0001_1067.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1067 (by kernel_check_true)

def state0001_1068 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,4,2)],[0,4,5,6,7],560136192⟩

theorem verified0001_1068 : state0001_1068.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1068 (by kernel_check_true)

def state0001_1069 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,8,2)],[0,4,5,6,7],558170112⟩

theorem verified0001_1069 : state0001_1069.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1069 (by kernel_check_true)

def state0001_1070 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,5,2)],[0,4,5,6,7],561119232⟩

theorem verified0001_1070 : state0001_1070.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1070 (by kernel_check_true)

def state0001_1071 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,6,2)],[0,4,5,6,7],561119232⟩

theorem verified0001_1071 : state0001_1071.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1071 (by kernel_check_true)

def state0001_1072 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,7,2)],[0,4,5,6,7],563085312⟩

theorem verified0001_1072 : state0001_1072.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1072 (by kernel_check_true)

def state0001_1073 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,4,9)],[0,4,5,6,7],547356672⟩

theorem verified0001_1073 : state0001_1073.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1073 (by kernel_check_true)

def state0001_1074 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,0,9)],[0,4,5,6,7],559153152⟩

theorem verified0001_1074 : state0001_1074.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1074 (by kernel_check_true)

def state0001_1075 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,9,2)],[0,4,5,6,7],527695872⟩

theorem verified0001_1075 : state0001_1075.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1075 (by kernel_check_true)

def state0001_1076 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,3,9)],[0,4,5,6,7],547356672⟩

theorem verified0001_1076 : state0001_1076.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1076 (by kernel_check_true)

def state0001_1077 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,8,9)],[0,4,5,6,7],555220992⟩

theorem verified0001_1077 : state0001_1077.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1077 (by kernel_check_true)

def state0001_1078 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,7,9)],[0,4,5,6,7],545390592⟩

theorem verified0001_1078 : state0001_1078.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1078 (by kernel_check_true)

def state0001_1079 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,5,9)],[0,4,5,6,7],544407552⟩

theorem verified0001_1079 : state0001_1079.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1079 (by kernel_check_true)

def state0001_1080 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,6,9)],[0,4,5,6,7],544407552⟩

theorem verified0001_1080 : state0001_1080.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1080 (by kernel_check_true)

def state0001_1081 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1341652992⟩

theorem verified0001_1081 : state0001_1081.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1081 (by kernel_check_true)

def state0001_1082 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1114570752⟩

private def saved0001_1082 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1081 verified0001_1081 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1082 : state0001_1082.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1082 state0001_1082 (by kernel_check_true)

def state0001_1083 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1065418752⟩

theorem verified0001_1083 : state0001_1083.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1083 (by kernel_check_true)

def state0001_1084 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1063944192⟩

theorem verified0001_1084 : state0001_1084.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1084 (by kernel_check_true)

def state0001_1085 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1063944192⟩

theorem verified0001_1085 : state0001_1085.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1085 (by kernel_check_true)

def state0001_1086 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,3)],[0,5,6,7],907149312⟩

private def saved0001_1086 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1082 verified0001_1082 (
    PriceSearch.Saved.insert state0001_1083 verified0001_1083 (
    PriceSearch.Saved.insert state0001_1084 verified0001_1084 (
    PriceSearch.Saved.insert state0001_1085 verified0001_1085 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_1086 : state0001_1086.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1086 state0001_1086 (by kernel_check_true)

def state0001_1087 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,5),(2,1,2),(4,1,10)],[0,5,6,7],848658432⟩

theorem verified0001_1087 : state0001_1087.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1087 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1088 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,2)],[0,5,6,7],846200832⟩

theorem verified0001_1088 : state0001_1088.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1088 (by kernel_check_true)

def state0001_1089 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,7)],[0,5,6,7],843251712⟩

theorem verified0001_1089 : state0001_1089.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1089 (by kernel_check_true)

def state0001_1090 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,8)],[0,5,6,7],847183872⟩

theorem verified0001_1090 : state0001_1090.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1090 (by kernel_check_true)

def state0001_1091 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,9)],[0,5,6,7],847183872⟩

theorem verified0001_1091 : state0001_1091.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1091 (by kernel_check_true)

def state0001_1092 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,6)],[0,5,6,7],847183872⟩

theorem verified0001_1092 : state0001_1092.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1092 (by kernel_check_true)

def state0001_1093 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,5)],[0,5,6,7],839319552⟩

theorem verified0001_1093 : state0001_1093.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1093 (by kernel_check_true)

def state0001_1094 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,0)],[0,5,6,7],843251712⟩

theorem verified0001_1094 : state0001_1094.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1094 (by kernel_check_true)

def state0001_1095 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,4)],[0,5,6,7],831455232⟩

theorem verified0001_1095 : state0001_1095.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1095 (by kernel_check_true)

def state0001_1096 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,3),(4,1,3)],[0,5,6,7],848166912⟩

theorem verified0001_1096 : state0001_1096.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1096 (by kernel_check_true)

def state0001_1097 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,5),(2,1,10),(4,1,3)],[0,5,6,7],854556672⟩

theorem verified0001_1097 : state0001_1097.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1097 (by kernel_check_true)

def state0001_1098 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,8),(5,0,4)],[0,4,6,7],853082112⟩

theorem verified0001_1098 : state0001_1098.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1098 (by kernel_check_true)

def state0001_1099 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,9),(5,0,4)],[0,4,6,7],853082112⟩

theorem verified0001_1099 : state0001_1099.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1099 (by kernel_check_true)

def state0001_1100 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,5),(2,1,5),(4,1,3),(5,0,4)],[0,6,7],1088028672⟩

theorem verified0001_1100 : state0001_1100.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1100 (by kernel_check_true)

def state0001_1101 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,5),(4,1,3)],[0,5,6,7],875692032⟩

private def saved0001_1101 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1100 verified0001_1100 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1101 : state0001_1101.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1101 state0001_1101 (by kernel_check_true)

def state0001_1102 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,5),(4,1,2)],[0,5,6,7],828506112⟩

theorem verified0001_1102 : state0001_1102.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1102 (by kernel_check_true)

def state0001_1103 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,5),(2,1,5),(4,1,10)],[0,5,6,7],824082432⟩

theorem verified0001_1103 : state0001_1103.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1103 (by kernel_check_true)

def state0001_1104 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,5),(4,1,8)],[0,5,6,7],824573952⟩

theorem verified0001_1104 : state0001_1104.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1104 (by kernel_check_true)

def state0001_1105 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,5),(4,1,9)],[0,5,6,7],824573952⟩

theorem verified0001_1105 : state0001_1105.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1105 (by kernel_check_true)

def state0001_1106 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,5),(4,1,7)],[0,5,6,7],821624832⟩

theorem verified0001_1106 : state0001_1106.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1106 (by kernel_check_true)

def state0001_1107 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,5),(4,1,6)],[0,5,6,7],821624832⟩

theorem verified0001_1107 : state0001_1107.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1107 (by kernel_check_true)

def state0001_1108 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,6),(5,0,4)],[0,4,6,7],852099072⟩

theorem verified0001_1108 : state0001_1108.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1108 (by kernel_check_true)

def state0001_1109 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,2)],[0,4,5,6,7],683999232⟩

private def saved0001_1109 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1086 verified0001_1086 (
    PriceSearch.Saved.insert state0001_1087 verified0001_1087 (
    PriceSearch.Saved.insert state0001_1088 verified0001_1088 (
    PriceSearch.Saved.insert state0001_1089 verified0001_1089 (
    PriceSearch.Saved.insert state0001_1090 verified0001_1090 (
    PriceSearch.Saved.insert state0001_1091 verified0001_1091 (
    PriceSearch.Saved.insert state0001_1092 verified0001_1092 (
    PriceSearch.Saved.insert state0001_1093 verified0001_1093 (
    PriceSearch.Saved.insert state0001_1094 verified0001_1094 (
    PriceSearch.Saved.insert state0001_1095 verified0001_1095 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))

theorem verified0001_1109 : state0001_1109.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1109 state0001_1109 (by kernel_check_true)

def state0001_1110 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,4)],[0,4,5,6,7],638779392⟩

theorem verified0001_1110 : state0001_1110.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1110 (by kernel_check_true)

def state0001_1111 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,5),(2,1,10)],[0,4,5,6,7],636813312⟩

private def saved0001_1111 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1097 verified0001_1097 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1111 : state0001_1111.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1111 state0001_1111 (by kernel_check_true)

def state0001_1112 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,5)],[0,4,5,6,7],653524992⟩

private def saved0001_1112 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1101 verified0001_1101 (
    PriceSearch.Saved.insert state0001_1102 verified0001_1102 (
    PriceSearch.Saved.insert state0001_1103 verified0001_1103 (
    PriceSearch.Saved.insert state0001_1104 verified0001_1104 (
    PriceSearch.Saved.insert state0001_1105 verified0001_1105 (
    PriceSearch.Saved.insert state0001_1106 verified0001_1106 (
    PriceSearch.Saved.insert state0001_1107 verified0001_1107 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_1112 : state0001_1112.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1112 state0001_1112 (by kernel_check_true)

def state0001_1113 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,7)],[0,4,5,6,7],627965952⟩

theorem verified0001_1113 : state0001_1113.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1113 (by kernel_check_true)

def state0001_1114 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,3)],[0,4,5,6,7],638779392⟩

private def saved0001_1114 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1096 verified0001_1096 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1114 : state0001_1114.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1114 state0001_1114 (by kernel_check_true)

def state0001_1115 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,6)],[0,4,5,6,7],635830272⟩

private def saved0001_1115 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1108 verified0001_1108 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1115 : state0001_1115.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1115 state0001_1115 (by kernel_check_true)

def state0001_1116 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,8)],[0,4,5,6,7],633864192⟩

private def saved0001_1116 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1098 verified0001_1098 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1116 : state0001_1116.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1116 state0001_1116 (by kernel_check_true)

def state0001_1117 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,9)],[0,4,5,6,7],633864192⟩

private def saved0001_1117 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1099 verified0001_1099 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1117 : state0001_1117.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1117 state0001_1117 (by kernel_check_true)

def state0001_1118 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,0)],[0,4,5,6,7],596508672⟩

theorem verified0001_1118 : state0001_1118.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1118 (by kernel_check_true)

def state0001_1119 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,5),(2,10,2)],[0,4,5,6,7],564068352⟩

theorem verified0001_1119 : state0001_1119.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1119 (by kernel_check_true)

def state0001_1120 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,5),(2,10,5)],[0,4,5,6,7],551288832⟩

theorem verified0001_1120 : state0001_1120.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1120 (by kernel_check_true)

def state0001_1121 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,3,2)],[0,4,5,6,7],561119232⟩

theorem verified0001_1121 : state0001_1121.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1121 (by kernel_check_true)

def state0001_1122 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,4,2)],[0,4,5,6,7],559153152⟩

theorem verified0001_1122 : state0001_1122.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1122 (by kernel_check_true)

def state0001_1123 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,8,2)],[0,4,5,6,7],561119232⟩

theorem verified0001_1123 : state0001_1123.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1123 (by kernel_check_true)

def state0001_1124 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,9,2)],[0,4,5,6,7],561119232⟩

theorem verified0001_1124 : state0001_1124.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1124 (by kernel_check_true)

def state0001_1125 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,6,2)],[0,4,5,6,7],566034432⟩

theorem verified0001_1125 : state0001_1125.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1125 (by kernel_check_true)

def state0001_1126 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,7,2)],[0,4,5,6,7],556204032⟩

theorem verified0001_1126 : state0001_1126.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1126 (by kernel_check_true)

def state0001_1127 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,0,2)],[0,4,5,6,7],575864832⟩

theorem verified0001_1127 : state0001_1127.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1127 (by kernel_check_true)

def state0001_1128 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,4,5)],[0,4,5,6,7],544407552⟩

theorem verified0001_1128 : state0001_1128.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1128 (by kernel_check_true)

def state0001_1129 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,5),(2,0,10)],[0,4,5,6,7],537526272⟩

theorem verified0001_1129 : state0001_1129.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1129 (by kernel_check_true)

def state0001_1130 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,8,5)],[0,4,5,6,7],546373632⟩

theorem verified0001_1130 : state0001_1130.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1130 (by kernel_check_true)

def state0001_1131 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,9,5)],[0,4,5,6,7],546373632⟩

theorem verified0001_1131 : state0001_1131.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1131 (by kernel_check_true)

def state0001_1132 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,6,5)],[0,4,5,6,7],542441472⟩

theorem verified0001_1132 : state0001_1132.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1132 (by kernel_check_true)

def state0001_1133 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,7,5)],[0,4,5,6,7],536543232⟩

theorem verified0001_1133 : state0001_1133.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1133 (by kernel_check_true)

def state0001_1134 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,0,5)],[0,4,5,6,7],553254912⟩

theorem verified0001_1134 : state0001_1134.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1134 (by kernel_check_true)

def state0001_1135 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,5,2)],[0,4,5,6,7],526712832⟩

theorem verified0001_1135 : state0001_1135.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1135 (by kernel_check_true)

def state0001_1136 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,3,5)],[0,4,5,6,7],546373632⟩

theorem verified0001_1136 : state0001_1136.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1136 (by kernel_check_true)

def state0001_1137 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1341652992⟩

theorem verified0001_1137 : state0001_1137.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1137 (by kernel_check_true)

def state0001_1138 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1114570752⟩

private def saved0001_1138 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1137 verified0001_1137 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1138 : state0001_1138.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1138 state0001_1138 (by kernel_check_true)

def state0001_1139 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,6),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1064435712⟩

theorem verified0001_1139 : state0001_1139.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1139 (by kernel_check_true)

def state0001_1140 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1064435712⟩

theorem verified0001_1140 : state0001_1140.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1140 (by kernel_check_true)

def state0001_1141 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1062961152⟩

theorem verified0001_1141 : state0001_1141.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1141 (by kernel_check_true)

def state0001_1142 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,3)],[0,5,6,7],907149312⟩

private def saved0001_1142 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1138 verified0001_1138 (
    PriceSearch.Saved.insert state0001_1139 verified0001_1139 (
    PriceSearch.Saved.insert state0001_1140 verified0001_1140 (
    PriceSearch.Saved.insert state0001_1141 verified0001_1141 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_1142 : state0001_1142.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1142 state0001_1142 (by kernel_check_true)

def state0001_1143 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,6),(2,1,2),(4,1,10)],[0,5,6,7],849641472⟩

theorem verified0001_1143 : state0001_1143.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1143 (by kernel_check_true)

def state0001_1144 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,2)],[0,5,6,7],846200832⟩

theorem verified0001_1144 : state0001_1144.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1144 (by kernel_check_true)

def state0001_1145 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,8)],[0,5,6,7],846200832⟩

theorem verified0001_1145 : state0001_1145.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1145 (by kernel_check_true)

def state0001_1146 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,9)],[0,5,6,7],846200832⟩

theorem verified0001_1146 : state0001_1146.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1146 (by kernel_check_true)

def state0001_1147 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,5)],[0,5,6,7],849149952⟩

theorem verified0001_1147 : state0001_1147.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1147 (by kernel_check_true)

def state0001_1148 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,7)],[0,5,6,7],847183872⟩

theorem verified0001_1148 : state0001_1148.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1148 (by kernel_check_true)

def state0001_1149 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,6)],[0,5,6,7],839319552⟩

theorem verified0001_1149 : state0001_1149.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1149 (by kernel_check_true)

def state0001_1150 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,0)],[0,5,6,7],843251712⟩

theorem verified0001_1150 : state0001_1150.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1150 (by kernel_check_true)

def state0001_1151 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,4)],[0,5,6,7],831455232⟩

theorem verified0001_1151 : state0001_1151.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1151 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1152 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(4,2,3)],[0,5,6,7],795082752⟩

theorem verified0001_1152 : state0001_1152.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1152 (by kernel_check_true)

def state0001_1153 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,3),(4,1,3)],[0,5,6,7],848166912⟩

theorem verified0001_1153 : state0001_1153.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1153 (by kernel_check_true)

def state0001_1154 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,6),(2,1,10),(4,1,3)],[0,5,6,7],854556672⟩

theorem verified0001_1154 : state0001_1154.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1154 (by kernel_check_true)

def state0001_1155 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,8),(5,0,4)],[0,4,6,7],852099072⟩

theorem verified0001_1155 : state0001_1155.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1155 (by kernel_check_true)

def state0001_1156 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,9),(5,0,4)],[0,4,6,7],852099072⟩

theorem verified0001_1156 : state0001_1156.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1156 (by kernel_check_true)

def state0001_1157 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,5),(5,0,4)],[0,4,6,7],852099072⟩

theorem verified0001_1157 : state0001_1157.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1157 (by kernel_check_true)

def state0001_1158 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,6),(2,1,6),(4,1,3),(5,0,4)],[0,6,7],1088028672⟩

theorem verified0001_1158 : state0001_1158.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1158 (by kernel_check_true)

def state0001_1159 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,6),(4,1,3)],[0,5,6,7],875692032⟩

private def saved0001_1159 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1158 verified0001_1158 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1159 : state0001_1159.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1159 state0001_1159 (by kernel_check_true)

def state0001_1160 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,6),(2,1,6),(4,1,10)],[0,5,6,7],825065472⟩

theorem verified0001_1160 : state0001_1160.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1160 (by kernel_check_true)

def state0001_1161 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,6),(4,1,2)],[0,5,6,7],828506112⟩

theorem verified0001_1161 : state0001_1161.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1161 (by kernel_check_true)

def state0001_1162 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,6),(4,1,8)],[0,5,6,7],822607872⟩

theorem verified0001_1162 : state0001_1162.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1162 (by kernel_check_true)

def state0001_1163 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,6),(4,1,9)],[0,5,6,7],822607872⟩

theorem verified0001_1163 : state0001_1163.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1163 (by kernel_check_true)

def state0001_1164 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,6),(4,1,5)],[0,5,6,7],823590912⟩

theorem verified0001_1164 : state0001_1164.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1164 (by kernel_check_true)

def state0001_1165 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,6),(4,1,7)],[0,5,6,7],822607872⟩

theorem verified0001_1165 : state0001_1165.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1165 (by kernel_check_true)

def state0001_1166 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,2)],[0,4,5,6,7],683999232⟩

private def saved0001_1166 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1142 verified0001_1142 (
    PriceSearch.Saved.insert state0001_1143 verified0001_1143 (
    PriceSearch.Saved.insert state0001_1144 verified0001_1144 (
    PriceSearch.Saved.insert state0001_1145 verified0001_1145 (
    PriceSearch.Saved.insert state0001_1146 verified0001_1146 (
    PriceSearch.Saved.insert state0001_1147 verified0001_1147 (
    PriceSearch.Saved.insert state0001_1148 verified0001_1148 (
    PriceSearch.Saved.insert state0001_1149 verified0001_1149 (
    PriceSearch.Saved.insert state0001_1150 verified0001_1150 (
    PriceSearch.Saved.insert state0001_1151 verified0001_1151 (
    PriceSearch.Saved.insert state0001_1152 verified0001_1152 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_1166 : state0001_1166.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1166 state0001_1166 (by kernel_check_true)

def state0001_1167 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,4)],[0,4,5,6,7],638779392⟩

theorem verified0001_1167 : state0001_1167.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1167 (by kernel_check_true)

def state0001_1168 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,6)],[0,4,5,6,7],653524992⟩

private def saved0001_1168 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1159 verified0001_1159 (
    PriceSearch.Saved.insert state0001_1160 verified0001_1160 (
    PriceSearch.Saved.insert state0001_1161 verified0001_1161 (
    PriceSearch.Saved.insert state0001_1162 verified0001_1162 (
    PriceSearch.Saved.insert state0001_1163 verified0001_1163 (
    PriceSearch.Saved.insert state0001_1164 verified0001_1164 (
    PriceSearch.Saved.insert state0001_1165 verified0001_1165 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_1168 : state0001_1168.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1168 state0001_1168 (by kernel_check_true)

def state0001_1169 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,6),(2,1,10)],[0,4,5,6,7],636813312⟩

private def saved0001_1169 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1154 verified0001_1154 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1169 : state0001_1169.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1169 state0001_1169 (by kernel_check_true)

def state0001_1170 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,7)],[0,4,5,6,7],627965952⟩

theorem verified0001_1170 : state0001_1170.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1170 (by kernel_check_true)

def state0001_1171 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,3)],[0,4,5,6,7],638779392⟩

private def saved0001_1171 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1153 verified0001_1153 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1171 : state0001_1171.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1171 state0001_1171 (by kernel_check_true)

def state0001_1172 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,5)],[0,4,5,6,7],635830272⟩

private def saved0001_1172 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1157 verified0001_1157 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1172 : state0001_1172.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1172 state0001_1172 (by kernel_check_true)

def state0001_1173 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,8)],[0,4,5,6,7],633864192⟩

private def saved0001_1173 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1155 verified0001_1155 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1173 : state0001_1173.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1173 state0001_1173 (by kernel_check_true)

def state0001_1174 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,9)],[0,4,5,6,7],633864192⟩

private def saved0001_1174 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1156 verified0001_1156 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1174 : state0001_1174.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1174 state0001_1174 (by kernel_check_true)

def state0001_1175 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,0)],[0,4,5,6,7],596508672⟩

theorem verified0001_1175 : state0001_1175.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1175 (by kernel_check_true)

def state0001_1176 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,6),(2,10,2)],[0,4,5,6,7],564068352⟩

theorem verified0001_1176 : state0001_1176.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1176 (by kernel_check_true)

def state0001_1177 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,6),(2,10,6)],[0,4,5,6,7],551288832⟩

theorem verified0001_1177 : state0001_1177.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1177 (by kernel_check_true)

def state0001_1178 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,3,2)],[0,4,5,6,7],559153152⟩

theorem verified0001_1178 : state0001_1178.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1178 (by kernel_check_true)

def state0001_1179 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,4,2)],[0,4,5,6,7],561119232⟩

theorem verified0001_1179 : state0001_1179.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1179 (by kernel_check_true)

def state0001_1180 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,8,2)],[0,4,5,6,7],561119232⟩

theorem verified0001_1180 : state0001_1180.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1180 (by kernel_check_true)

def state0001_1181 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,9,2)],[0,4,5,6,7],561119232⟩

theorem verified0001_1181 : state0001_1181.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1181 (by kernel_check_true)

def state0001_1182 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,5,2)],[0,4,5,6,7],566034432⟩

theorem verified0001_1182 : state0001_1182.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1182 (by kernel_check_true)

def state0001_1183 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,7,2)],[0,4,5,6,7],556204032⟩

theorem verified0001_1183 : state0001_1183.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1183 (by kernel_check_true)

def state0001_1184 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,0,2)],[0,4,5,6,7],575864832⟩

theorem verified0001_1184 : state0001_1184.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1184 (by kernel_check_true)

def state0001_1185 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,4,6)],[0,4,5,6,7],546373632⟩

theorem verified0001_1185 : state0001_1185.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1185 (by kernel_check_true)

def state0001_1186 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,6),(2,0,10)],[0,4,5,6,7],537526272⟩

theorem verified0001_1186 : state0001_1186.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1186 (by kernel_check_true)

def state0001_1187 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,8,6)],[0,4,5,6,7],546373632⟩

theorem verified0001_1187 : state0001_1187.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1187 (by kernel_check_true)

def state0001_1188 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,9,6)],[0,4,5,6,7],546373632⟩

theorem verified0001_1188 : state0001_1188.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1188 (by kernel_check_true)

def state0001_1189 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,5,6)],[0,4,5,6,7],542441472⟩

theorem verified0001_1189 : state0001_1189.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1189 (by kernel_check_true)

def state0001_1190 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,0,6)],[0,4,5,6,7],553254912⟩

theorem verified0001_1190 : state0001_1190.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1190 (by kernel_check_true)

def state0001_1191 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,6,2)],[0,4,5,6,7],526712832⟩

theorem verified0001_1191 : state0001_1191.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1191 (by kernel_check_true)

def state0001_1192 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,0,8)],[0,4,5,6,7],534577152⟩

theorem verified0001_1192 : state0001_1192.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1192 (by kernel_check_true)

def state0001_1193 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,0,9)],[0,4,5,6,7],534577152⟩

theorem verified0001_1193 : state0001_1193.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1193 (by kernel_check_true)

def state0001_1194 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,3,6)],[0,4,5,6,7],544407552⟩

theorem verified0001_1194 : state0001_1194.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1194 (by kernel_check_true)

def state0001_1195 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1339686912⟩

theorem verified0001_1195 : state0001_1195.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1195 (by kernel_check_true)

def state0001_1196 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1112604672⟩

private def saved0001_1196 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1195 verified0001_1195 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1196 : state0001_1196.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1196 state0001_1196 (by kernel_check_true)

def state0001_1197 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1063452672⟩

theorem verified0001_1197 : state0001_1197.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1197 (by kernel_check_true)

def state0001_1198 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1062961152⟩

theorem verified0001_1198 : state0001_1198.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1198 (by kernel_check_true)

def state0001_1199 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1062961152⟩

theorem verified0001_1199 : state0001_1199.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1199 (by kernel_check_true)

def state0001_1200 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,3)],[0,5,6,7],905183232⟩

private def saved0001_1200 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1196 verified0001_1196 (
    PriceSearch.Saved.insert state0001_1197 verified0001_1197 (
    PriceSearch.Saved.insert state0001_1198 verified0001_1198 (
    PriceSearch.Saved.insert state0001_1199 verified0001_1199 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_1200 : state0001_1200.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1200 state0001_1200 (by kernel_check_true)

def state0001_1201 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,7),(2,1,2),(4,1,10)],[0,5,6,7],847675392⟩

theorem verified0001_1201 : state0001_1201.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1201 (by kernel_check_true)

def state0001_1202 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,2)],[0,5,6,7],844234752⟩

theorem verified0001_1202 : state0001_1202.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1202 (by kernel_check_true)

def state0001_1203 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,8)],[0,5,6,7],845217792⟩

theorem verified0001_1203 : state0001_1203.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1203 (by kernel_check_true)

def state0001_1204 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,9)],[0,5,6,7],845217792⟩

theorem verified0001_1204 : state0001_1204.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1204 (by kernel_check_true)

def state0001_1205 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,5)],[0,5,6,7],841285632⟩

theorem verified0001_1205 : state0001_1205.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1205 (by kernel_check_true)

def state0001_1206 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,7)],[0,5,6,7],839319552⟩

theorem verified0001_1206 : state0001_1206.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1206 (by kernel_check_true)

def state0001_1207 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,6)],[0,5,6,7],843251712⟩

theorem verified0001_1207 : state0001_1207.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1207 (by kernel_check_true)

def state0001_1208 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,0)],[0,5,6,7],841285632⟩

theorem verified0001_1208 : state0001_1208.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1208 (by kernel_check_true)

def state0001_1209 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,4)],[0,5,6,7],829489152⟩

theorem verified0001_1209 : state0001_1209.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1209 (by kernel_check_true)

def state0001_1210 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,3),(4,1,3)],[0,5,6,7],846200832⟩

theorem verified0001_1210 : state0001_1210.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1210 (by kernel_check_true)

def state0001_1211 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,7),(2,1,10),(4,1,3)],[0,5,6,7],854556672⟩

theorem verified0001_1211 : state0001_1211.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1211 (by kernel_check_true)

def state0001_1212 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,8),(5,0,4)],[0,4,6,7],852099072⟩

theorem verified0001_1212 : state0001_1212.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1212 (by kernel_check_true)

def state0001_1213 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,9),(5,0,4)],[0,4,6,7],852099072⟩

theorem verified0001_1213 : state0001_1213.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1213 (by kernel_check_true)

def state0001_1214 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,7),(2,1,7),(4,1,3),(5,0,4)],[0,6,7],1088028672⟩

theorem verified0001_1214 : state0001_1214.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1214 (by kernel_check_true)

def state0001_1215 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,7),(4,1,3)],[0,5,6,7],875692032⟩

private def saved0001_1215 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1214 verified0001_1214 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1215 : state0001_1215.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1215 state0001_1215 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1216 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,7),(2,1,7),(4,1,10)],[0,5,6,7],824082432⟩

theorem verified0001_1216 : state0001_1216.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1216 (by kernel_check_true)

def state0001_1217 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,7),(4,1,2)],[0,5,6,7],828506112⟩

theorem verified0001_1217 : state0001_1217.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1217 (by kernel_check_true)

def state0001_1218 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,7),(4,1,8)],[0,5,6,7],821624832⟩

theorem verified0001_1218 : state0001_1218.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1218 (by kernel_check_true)

def state0001_1219 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,7),(4,1,9)],[0,5,6,7],821624832⟩

theorem verified0001_1219 : state0001_1219.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1219 (by kernel_check_true)

def state0001_1220 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,7),(4,1,5)],[0,5,6,7],821624832⟩

theorem verified0001_1220 : state0001_1220.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1220 (by kernel_check_true)

def state0001_1221 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,7),(4,1,6)],[0,5,6,7],820641792⟩

theorem verified0001_1221 : state0001_1221.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1221 (by kernel_check_true)

def state0001_1222 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,2)],[0,4,5,6,7],682033152⟩

private def saved0001_1222 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1200 verified0001_1200 (
    PriceSearch.Saved.insert state0001_1201 verified0001_1201 (
    PriceSearch.Saved.insert state0001_1202 verified0001_1202 (
    PriceSearch.Saved.insert state0001_1203 verified0001_1203 (
    PriceSearch.Saved.insert state0001_1204 verified0001_1204 (
    PriceSearch.Saved.insert state0001_1205 verified0001_1205 (
    PriceSearch.Saved.insert state0001_1206 verified0001_1206 (
    PriceSearch.Saved.insert state0001_1207 verified0001_1207 (
    PriceSearch.Saved.insert state0001_1208 verified0001_1208 (
    PriceSearch.Saved.insert state0001_1209 verified0001_1209 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))

theorem verified0001_1222 : state0001_1222.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1222 state0001_1222 (by kernel_check_true)

def state0001_1223 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,7),(2,1,10)],[0,4,5,6,7],636813312⟩

private def saved0001_1223 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1211 verified0001_1211 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1223 : state0001_1223.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1223 state0001_1223 (by kernel_check_true)

def state0001_1224 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,4)],[0,4,5,6,7],636813312⟩

theorem verified0001_1224 : state0001_1224.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1224 (by kernel_check_true)

def state0001_1225 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,7)],[0,4,5,6,7],653524992⟩

private def saved0001_1225 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1215 verified0001_1215 (
    PriceSearch.Saved.insert state0001_1216 verified0001_1216 (
    PriceSearch.Saved.insert state0001_1217 verified0001_1217 (
    PriceSearch.Saved.insert state0001_1218 verified0001_1218 (
    PriceSearch.Saved.insert state0001_1219 verified0001_1219 (
    PriceSearch.Saved.insert state0001_1220 verified0001_1220 (
    PriceSearch.Saved.insert state0001_1221 verified0001_1221 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_1225 : state0001_1225.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1225 state0001_1225 (by kernel_check_true)

def state0001_1226 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,5)],[0,4,5,6,7],627965952⟩

theorem verified0001_1226 : state0001_1226.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1226 (by kernel_check_true)

def state0001_1227 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,6)],[0,4,5,6,7],627965952⟩

theorem verified0001_1227 : state0001_1227.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1227 (by kernel_check_true)

def state0001_1228 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,3)],[0,4,5,6,7],636813312⟩

private def saved0001_1228 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1210 verified0001_1210 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1228 : state0001_1228.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1228 state0001_1228 (by kernel_check_true)

def state0001_1229 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,8)],[0,4,5,6,7],633864192⟩

private def saved0001_1229 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1212 verified0001_1212 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1229 : state0001_1229.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1229 state0001_1229 (by kernel_check_true)

def state0001_1230 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,9)],[0,4,5,6,7],633864192⟩

private def saved0001_1230 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1213 verified0001_1213 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1230 : state0001_1230.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1230 state0001_1230 (by kernel_check_true)

def state0001_1231 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,0)],[0,4,5,6,7],594542592⟩

theorem verified0001_1231 : state0001_1231.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1231 (by kernel_check_true)

def state0001_1232 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,7),(2,10,2)],[0,4,5,6,7],565051392⟩

theorem verified0001_1232 : state0001_1232.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1232 (by kernel_check_true)

def state0001_1233 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,7),(2,10,7)],[0,4,5,6,7],552271872⟩

theorem verified0001_1233 : state0001_1233.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1233 (by kernel_check_true)

def state0001_1234 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,3,2)],[0,4,5,6,7],559153152⟩

theorem verified0001_1234 : state0001_1234.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1234 (by kernel_check_true)

def state0001_1235 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,4,2)],[0,4,5,6,7],559153152⟩

theorem verified0001_1235 : state0001_1235.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1235 (by kernel_check_true)

def state0001_1236 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,8,2)],[0,4,5,6,7],565051392⟩

theorem verified0001_1236 : state0001_1236.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1236 (by kernel_check_true)

def state0001_1237 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,9,2)],[0,4,5,6,7],565051392⟩

theorem verified0001_1237 : state0001_1237.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1237 (by kernel_check_true)

def state0001_1238 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,5,2)],[0,4,5,6,7],558170112⟩

theorem verified0001_1238 : state0001_1238.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1238 (by kernel_check_true)

def state0001_1239 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,6,2)],[0,4,5,6,7],558170112⟩

theorem verified0001_1239 : state0001_1239.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1239 (by kernel_check_true)

def state0001_1240 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,0,2)],[0,4,5,6,7],573898752⟩

theorem verified0001_1240 : state0001_1240.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1240 (by kernel_check_true)

def state0001_1241 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,4,7)],[0,4,5,6,7],546373632⟩

theorem verified0001_1241 : state0001_1241.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1241 (by kernel_check_true)

def state0001_1242 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,7),(2,0,10)],[0,4,5,6,7],537526272⟩

theorem verified0001_1242 : state0001_1242.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1242 (by kernel_check_true)

def state0001_1243 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,8,7)],[0,4,5,6,7],551288832⟩

theorem verified0001_1243 : state0001_1243.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1243 (by kernel_check_true)

def state0001_1244 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,9,7)],[0,4,5,6,7],551288832⟩

theorem verified0001_1244 : state0001_1244.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1244 (by kernel_check_true)

def state0001_1245 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,5,7)],[0,4,5,6,7],540475392⟩

theorem verified0001_1245 : state0001_1245.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1245 (by kernel_check_true)

def state0001_1246 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,6,7)],[0,4,5,6,7],540475392⟩

theorem verified0001_1246 : state0001_1246.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1246 (by kernel_check_true)

def state0001_1247 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,0,7)],[0,4,5,6,7],553254912⟩

theorem verified0001_1247 : state0001_1247.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1247 (by kernel_check_true)

def state0001_1248 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,7,2)],[0,4,5,6,7],526712832⟩

theorem verified0001_1248 : state0001_1248.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1248 (by kernel_check_true)

def state0001_1249 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,3,7)],[0,4,5,6,7],546373632⟩

theorem verified0001_1249 : state0001_1249.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1249 (by kernel_check_true)

def state0001_1250 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,0,3)],[0,4,5,6,7],537526272⟩

theorem verified0001_1250 : state0001_1250.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1250 (by kernel_check_true)

def state0001_1251 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,10,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1090977792⟩

theorem verified0001_1251 : state0001_1251.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1251 (by kernel_check_true)

def state0001_1252 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,10,2),(2,1,2),(4,1,3)],[0,5,6,7],882573312⟩

private def saved0001_1252 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1251 verified0001_1251 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1252 : state0001_1252.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1252 state0001_1252 (by kernel_check_true)

def state0001_1253 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,10,2),(2,1,2),(4,1,11)],[0,5,6,7],821870592⟩

theorem verified0001_1253 : state0001_1253.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1253 (by kernel_check_true)

def state0001_1254 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,10,2),(2,1,2),(4,1,2)],[0,5,6,7],820641792⟩

theorem verified0001_1254 : state0001_1254.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1254 (by kernel_check_true)

def state0001_1255 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,10,2),(2,1,2),(4,1,0)],[0,5,6,7],818184192⟩

theorem verified0001_1255 : state0001_1255.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1255 (by kernel_check_true)

def state0001_1256 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,10,2),(2,1,2),(4,1,8)],[0,5,6,7],820150272⟩

theorem verified0001_1256 : state0001_1256.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1256 (by kernel_check_true)

def state0001_1257 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,10,2),(2,1,2),(4,1,9)],[0,5,6,7],820150272⟩

theorem verified0001_1257 : state0001_1257.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1257 (by kernel_check_true)

def state0001_1258 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,10,2),(2,1,2),(4,1,7)],[0,5,6,7],819658752⟩

theorem verified0001_1258 : state0001_1258.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1258 (by kernel_check_true)

def state0001_1259 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,10,2),(2,1,2),(4,1,10)],[0,5,6,7],817201152⟩

theorem verified0001_1259 : state0001_1259.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1259 (by kernel_check_true)

def state0001_1260 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,10,2),(2,1,2),(4,1,5)],[0,5,6,7],816709632⟩

theorem verified0001_1260 : state0001_1260.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1260 (by kernel_check_true)

def state0001_1261 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,10,2),(2,1,2),(4,1,6)],[0,5,6,7],817692672⟩

theorem verified0001_1261 : state0001_1261.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1261 (by kernel_check_true)

def state0001_1262 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,1,2)],[0,4,5,6,7],653033472⟩

private def saved0001_1262 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1252 verified0001_1252 (
    PriceSearch.Saved.insert state0001_1253 verified0001_1253 (
    PriceSearch.Saved.insert state0001_1254 verified0001_1254 (
    PriceSearch.Saved.insert state0001_1255 verified0001_1255 (
    PriceSearch.Saved.insert state0001_1256 verified0001_1256 (
    PriceSearch.Saved.insert state0001_1257 verified0001_1257 (
    PriceSearch.Saved.insert state0001_1258 verified0001_1258 (
    PriceSearch.Saved.insert state0001_1259 verified0001_1259 (
    PriceSearch.Saved.insert state0001_1260 verified0001_1260 (
    PriceSearch.Saved.insert state0001_1261 verified0001_1261 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))

theorem verified0001_1262 : state0001_1262.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1262 state0001_1262 (by kernel_check_true)

def state0001_1263 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,1,0)],[0,4,5,6,7],566525952⟩

theorem verified0001_1263 : state0001_1263.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1263 (by kernel_check_true)

def state0001_1264 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,10,2),(2,1,11)],[0,4,5,6,7],564314112⟩

theorem verified0001_1264 : state0001_1264.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1264 (by kernel_check_true)

def state0001_1265 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,10,2),(2,11,2)],[0,4,5,6,7],552763392⟩

theorem verified0001_1265 : state0001_1265.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1265 (by kernel_check_true)

def state0001_1266 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,1,3)],[0,4,5,6,7],566034432⟩

theorem verified0001_1266 : state0001_1266.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1266 (by kernel_check_true)

def state0001_1267 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,1,4)],[0,4,5,6,7],566034432⟩

theorem verified0001_1267 : state0001_1267.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1267 (by kernel_check_true)

def state0001_1268 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,1,8)],[0,4,5,6,7],564559872⟩

theorem verified0001_1268 : state0001_1268.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1268 (by kernel_check_true)

def state0001_1269 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,1,9)],[0,4,5,6,7],564559872⟩

theorem verified0001_1269 : state0001_1269.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1269 (by kernel_check_true)

def state0001_1270 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,1,5)],[0,4,5,6,7],564068352⟩

theorem verified0001_1270 : state0001_1270.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1270 (by kernel_check_true)

def state0001_1271 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,1,6)],[0,4,5,6,7],564068352⟩

theorem verified0001_1271 : state0001_1271.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1271 (by kernel_check_true)

def state0001_1272 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,1,7)],[0,4,5,6,7],565051392⟩

theorem verified0001_1272 : state0001_1272.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1272 (by kernel_check_true)

def state0001_1273 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,10,2)],[0,4,5,6,7],567017472⟩

theorem verified0001_1273 : state0001_1273.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1273 (by kernel_check_true)

def state0001_1274 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,4,2)],[0,4,5,6,7],548831232⟩

theorem verified0001_1274 : state0001_1274.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1274 (by kernel_check_true)

def state0001_1275 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,8,2)],[0,4,5,6,7],547848192⟩

theorem verified0001_1275 : state0001_1275.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1275 (by kernel_check_true)

def state0001_1276 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,9,2)],[0,4,5,6,7],547848192⟩

theorem verified0001_1276 : state0001_1276.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1276 (by kernel_check_true)

def state0001_1277 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,1,10)],[0,4,5,6,7],528678912⟩

theorem verified0001_1277 : state0001_1277.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1277 (by kernel_check_true)

def state0001_1278 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,3,2),(2,1,2),(4,1,3)],[0,5,6,7],875692032⟩

theorem verified0001_1278 : state0001_1278.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1278 (by kernel_check_true)

def state0001_1279 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,3,2),(2,1,2),(4,1,10)],[0,5,6,7],819658752⟩

theorem verified0001_1279 : state0001_1279.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1279 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1280 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,3,2),(2,1,2),(4,1,2)],[0,5,6,7],816709632⟩

theorem verified0001_1280 : state0001_1280.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1280 (by kernel_check_true)

def state0001_1281 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,3,2),(2,1,2),(4,1,8)],[0,5,6,7],817692672⟩

theorem verified0001_1281 : state0001_1281.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1281 (by kernel_check_true)

def state0001_1282 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,3,2),(2,1,2),(4,1,9)],[0,5,6,7],817692672⟩

theorem verified0001_1282 : state0001_1282.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1282 (by kernel_check_true)

def state0001_1283 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,3,2),(2,1,2),(4,1,0)],[0,5,6,7],812777472⟩

theorem verified0001_1283 : state0001_1283.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1283 (by kernel_check_true)

def state0001_1284 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,3,2),(2,1,2),(4,1,5)],[0,5,6,7],815726592⟩

theorem verified0001_1284 : state0001_1284.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1284 (by kernel_check_true)

def state0001_1285 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,3,2),(2,1,2),(4,1,7)],[0,5,6,7],815726592⟩

theorem verified0001_1285 : state0001_1285.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1285 (by kernel_check_true)

def state0001_1286 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,1,2)],[0,4,5,6,7],647626752⟩

private def saved0001_1286 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1278 verified0001_1278 (
    PriceSearch.Saved.insert state0001_1279 verified0001_1279 (
    PriceSearch.Saved.insert state0001_1280 verified0001_1280 (
    PriceSearch.Saved.insert state0001_1281 verified0001_1281 (
    PriceSearch.Saved.insert state0001_1282 verified0001_1282 (
    PriceSearch.Saved.insert state0001_1283 verified0001_1283 (
    PriceSearch.Saved.insert state0001_1284 verified0001_1284 (
    PriceSearch.Saved.insert state0001_1285 verified0001_1285 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_1286 : state0001_1286.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1286 state0001_1286 (by kernel_check_true)

def state0001_1287 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,3,2),(2,1,10)],[0,4,5,6,7],560627712⟩

theorem verified0001_1287 : state0001_1287.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1287 (by kernel_check_true)

def state0001_1288 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,3,2),(2,10,2)],[0,4,5,6,7],548831232⟩

theorem verified0001_1288 : state0001_1288.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1288 (by kernel_check_true)

def state0001_1289 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,1,4)],[0,4,5,6,7],564068352⟩

theorem verified0001_1289 : state0001_1289.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1289 (by kernel_check_true)

def state0001_1290 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,1,0)],[0,4,5,6,7],562102272⟩

theorem verified0001_1290 : state0001_1290.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1290 (by kernel_check_true)

def state0001_1291 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,1,8)],[0,4,5,6,7],560136192⟩

theorem verified0001_1291 : state0001_1291.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1291 (by kernel_check_true)

def state0001_1292 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,1,9)],[0,4,5,6,7],560136192⟩

theorem verified0001_1292 : state0001_1292.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1292 (by kernel_check_true)

def state0001_1293 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,1,5)],[0,4,5,6,7],561119232⟩

theorem verified0001_1293 : state0001_1293.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1293 (by kernel_check_true)

def state0001_1294 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,1,6)],[0,4,5,6,7],559153152⟩

theorem verified0001_1294 : state0001_1294.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1294 (by kernel_check_true)

def state0001_1295 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,1,7)],[0,4,5,6,7],559153152⟩

theorem verified0001_1295 : state0001_1295.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1295 (by kernel_check_true)

def state0001_1296 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,3,2)],[0,4,5,6,7],559153152⟩

theorem verified0001_1296 : state0001_1296.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1296 (by kernel_check_true)

def state0001_1297 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,4,2)],[0,4,5,6,7],545390592⟩

theorem verified0001_1297 : state0001_1297.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1297 (by kernel_check_true)

def state0001_1298 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,4,2),(2,1,2),(4,1,3)],[0,5,6,7],875692032⟩

theorem verified0001_1298 : state0001_1298.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1298 (by kernel_check_true)

def state0001_1299 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,4,2),(2,1,2),(4,1,10)],[0,5,6,7],818184192⟩

theorem verified0001_1299 : state0001_1299.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1299 (by kernel_check_true)

def state0001_1300 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,4,2),(2,1,2),(4,1,0)],[0,5,6,7],816709632⟩

theorem verified0001_1300 : state0001_1300.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1300 (by kernel_check_true)

def state0001_1301 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,4,2),(2,1,2),(4,1,8)],[0,5,6,7],817692672⟩

theorem verified0001_1301 : state0001_1301.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1301 (by kernel_check_true)

def state0001_1302 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,4,2),(2,1,2),(4,1,9)],[0,5,6,7],817692672⟩

theorem verified0001_1302 : state0001_1302.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1302 (by kernel_check_true)

def state0001_1303 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,4,2),(2,1,2),(4,1,7)],[0,5,6,7],817692672⟩

theorem verified0001_1303 : state0001_1303.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1303 (by kernel_check_true)

def state0001_1304 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,4,2),(2,1,2),(4,1,2)],[0,5,6,7],816709632⟩

theorem verified0001_1304 : state0001_1304.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1304 (by kernel_check_true)

def state0001_1305 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,4,2),(2,1,2),(4,1,5)],[0,5,6,7],815726592⟩

theorem verified0001_1305 : state0001_1305.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1305 (by kernel_check_true)

def state0001_1306 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,1,2)],[0,4,5,6,7],647626752⟩

private def saved0001_1306 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1298 verified0001_1298 (
    PriceSearch.Saved.insert state0001_1299 verified0001_1299 (
    PriceSearch.Saved.insert state0001_1300 verified0001_1300 (
    PriceSearch.Saved.insert state0001_1301 verified0001_1301 (
    PriceSearch.Saved.insert state0001_1302 verified0001_1302 (
    PriceSearch.Saved.insert state0001_1303 verified0001_1303 (
    PriceSearch.Saved.insert state0001_1304 verified0001_1304 (
    PriceSearch.Saved.insert state0001_1305 verified0001_1305 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_1306 : state0001_1306.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1306 state0001_1306 (by kernel_check_true)

def state0001_1307 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,1,0)],[0,4,5,6,7],562102272⟩

theorem verified0001_1307 : state0001_1307.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1307 (by kernel_check_true)

def state0001_1308 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,1,3)],[0,4,5,6,7],564068352⟩

theorem verified0001_1308 : state0001_1308.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1308 (by kernel_check_true)

def state0001_1309 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,4,2),(2,1,10)],[0,4,5,6,7],560627712⟩

theorem verified0001_1309 : state0001_1309.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1309 (by kernel_check_true)

def state0001_1310 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,4,2),(2,10,2)],[0,4,5,6,7],548831232⟩

theorem verified0001_1310 : state0001_1310.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1310 (by kernel_check_true)

def state0001_1311 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,1,8)],[0,4,5,6,7],560136192⟩

theorem verified0001_1311 : state0001_1311.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1311 (by kernel_check_true)

def state0001_1312 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,1,9)],[0,4,5,6,7],560136192⟩

theorem verified0001_1312 : state0001_1312.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1312 (by kernel_check_true)

def state0001_1313 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,1,5)],[0,4,5,6,7],559153152⟩

theorem verified0001_1313 : state0001_1313.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1313 (by kernel_check_true)

def state0001_1314 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,1,6)],[0,4,5,6,7],561119232⟩

theorem verified0001_1314 : state0001_1314.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1314 (by kernel_check_true)

def state0001_1315 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,1,7)],[0,4,5,6,7],559153152⟩

theorem verified0001_1315 : state0001_1315.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1315 (by kernel_check_true)

def state0001_1316 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,4,2)],[0,4,5,6,7],559153152⟩

theorem verified0001_1316 : state0001_1316.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1316 (by kernel_check_true)

def state0001_1317 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,8,2)],[0,4,5,6,7],543424512⟩

theorem verified0001_1317 : state0001_1317.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1317 (by kernel_check_true)

def state0001_1318 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,8,2),(2,1,2),(4,1,3)],[0,5,6,7],878641152⟩

theorem verified0001_1318 : state0001_1318.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1318 (by kernel_check_true)

def state0001_1319 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,8,2),(2,1,2),(4,1,10)],[0,5,6,7],818184192⟩

theorem verified0001_1319 : state0001_1319.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1319 (by kernel_check_true)

def state0001_1320 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,8,2),(2,1,2),(4,1,7)],[0,5,6,7],816709632⟩

theorem verified0001_1320 : state0001_1320.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1320 (by kernel_check_true)

def state0001_1321 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,8,2),(2,1,2),(4,1,0)],[0,5,6,7],813760512⟩

theorem verified0001_1321 : state0001_1321.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1321 (by kernel_check_true)

def state0001_1322 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,8,2),(2,1,2),(4,1,8)],[0,5,6,7],811794432⟩

theorem verified0001_1322 : state0001_1322.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1322 (by kernel_check_true)

def state0001_1323 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,8,2),(2,1,2),(4,1,9)],[0,5,6,7],812777472⟩

theorem verified0001_1323 : state0001_1323.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1323 (by kernel_check_true)

def state0001_1324 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,8,2),(2,1,2),(4,1,6)],[0,5,6,7],814743552⟩

theorem verified0001_1324 : state0001_1324.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1324 (by kernel_check_true)

def state0001_1325 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,8,2),(2,1,2),(4,1,5)],[0,5,6,7],809828352⟩

theorem verified0001_1325 : state0001_1325.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1325 (by kernel_check_true)

def state0001_1326 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,1,2)],[0,4,5,6,7],648609792⟩

private def saved0001_1326 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1318 verified0001_1318 (
    PriceSearch.Saved.insert state0001_1319 verified0001_1319 (
    PriceSearch.Saved.insert state0001_1320 verified0001_1320 (
    PriceSearch.Saved.insert state0001_1321 verified0001_1321 (
    PriceSearch.Saved.insert state0001_1322 verified0001_1322 (
    PriceSearch.Saved.insert state0001_1323 verified0001_1323 (
    PriceSearch.Saved.insert state0001_1324 verified0001_1324 (
    PriceSearch.Saved.insert state0001_1325 verified0001_1325 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_1326 : state0001_1326.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1326 state0001_1326 (by kernel_check_true)

def state0001_1327 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,8,2),(2,1,10)],[0,4,5,6,7],563085312⟩

theorem verified0001_1327 : state0001_1327.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1327 (by kernel_check_true)

def state0001_1328 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,8,2),(2,10,2)],[0,4,5,6,7],547848192⟩

theorem verified0001_1328 : state0001_1328.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1328 (by kernel_check_true)

def state0001_1329 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,1,3)],[0,4,5,6,7],564068352⟩

theorem verified0001_1329 : state0001_1329.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1329 (by kernel_check_true)

def state0001_1330 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,1,4)],[0,4,5,6,7],564068352⟩

theorem verified0001_1330 : state0001_1330.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1330 (by kernel_check_true)

def state0001_1331 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,1,0)],[0,4,5,6,7],562102272⟩

theorem verified0001_1331 : state0001_1331.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1331 (by kernel_check_true)

def state0001_1332 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,1,9)],[0,4,5,6,7],558170112⟩

theorem verified0001_1332 : state0001_1332.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1332 (by kernel_check_true)

def state0001_1333 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,1,5)],[0,4,5,6,7],561119232⟩

theorem verified0001_1333 : state0001_1333.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1333 (by kernel_check_true)

def state0001_1334 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,1,6)],[0,4,5,6,7],561119232⟩

theorem verified0001_1334 : state0001_1334.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1334 (by kernel_check_true)

def state0001_1335 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,1,7)],[0,4,5,6,7],568983552⟩

theorem verified0001_1335 : state0001_1335.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1335 (by kernel_check_true)

def state0001_1336 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,4,2)],[0,4,5,6,7],543424512⟩

theorem verified0001_1336 : state0001_1336.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1336 (by kernel_check_true)

def state0001_1337 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,8,2)],[0,4,5,6,7],557187072⟩

theorem verified0001_1337 : state0001_1337.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1337 (by kernel_check_true)

def state0001_1338 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,3)],[0,5,6,7],878641152⟩

theorem verified0001_1338 : state0001_1338.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1338 (by kernel_check_true)

def state0001_1339 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,9,2),(2,1,2),(4,1,10)],[0,5,6,7],818184192⟩

theorem verified0001_1339 : state0001_1339.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1339 (by kernel_check_true)

def state0001_1340 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,7)],[0,5,6,7],816709632⟩

theorem verified0001_1340 : state0001_1340.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1340 (by kernel_check_true)

def state0001_1341 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,0)],[0,5,6,7],813760512⟩

theorem verified0001_1341 : state0001_1341.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1341 (by kernel_check_true)

def state0001_1342 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,8)],[0,5,6,7],812777472⟩

theorem verified0001_1342 : state0001_1342.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1342 (by kernel_check_true)

def state0001_1343 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,9)],[0,5,6,7],811794432⟩

theorem verified0001_1343 : state0001_1343.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1343 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
