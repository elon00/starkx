import LeanVerify.Correctness
namespace LeanVerify
def starkxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (starkxMint starkxInit 2 (2 * starkxUnitCostWei)).isSome = true := by decide
example : starkxMint { starkxInit with locked := 2 } 1 starkxUnitCostWei = none := by decide
example : starkxAcceptOwner starkxInit 0 = none := by decide
end LeanVerify
