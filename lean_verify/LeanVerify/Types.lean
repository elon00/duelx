-- Grounded in duelx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def duelxUnitCostWei : Nat := 1
def duelxMaxCap : Nat := 10000
def duelxDecimals : Nat := 9
inductive DuelxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
