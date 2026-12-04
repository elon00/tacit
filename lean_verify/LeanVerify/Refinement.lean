import LeanVerify.Correctness
namespace LeanVerify
def tacitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tacitMint tacitInit 2 (2 * tacitUnitCostWei)).isSome = true := by decide
example : tacitMint { tacitInit with locked := 2 } 1 tacitUnitCostWei = none := by decide
example : tacitAcceptOwner tacitInit 0 = none := by decide
end LeanVerify
