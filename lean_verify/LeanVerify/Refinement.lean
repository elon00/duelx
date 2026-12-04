import LeanVerify.Correctness
namespace LeanVerify
def duelxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (duelxMint duelxInit 2 (2 * duelxUnitCostWei)).isSome = true := by decide
example : duelxMint { duelxInit with locked := 2 } 1 duelxUnitCostWei = none := by decide
example : duelxAcceptOwner duelxInit 0 = none := by decide
end LeanVerify
