import LeanVerify.Invariants
namespace LeanVerify
theorem duelx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : duelxMint st amt val = none := by
  simp [duelxMint, hLock]

theorem duelx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * duelxUnitCostWei) : duelxMint st amt val = none := by
  unfold duelxMint
  simp [Nat.not_le_of_lt hUnder]

theorem duelx_zero_owner_rejected (st : ContractState) :
    duelxAcceptOwner st 0 = none := by
  simp [duelxAcceptOwner]
end LeanVerify
