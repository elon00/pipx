import LeanVerify.Correctness
namespace LeanVerify
def pipxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pipxMint pipxInit 2 (2 * pipxUnitCostWei)).isSome = true := by decide
example : pipxMint { pipxInit with locked := 2 } 1 pipxUnitCostWei = none := by decide
example : pipxAcceptOwner pipxInit 0 = none := by decide
end LeanVerify
