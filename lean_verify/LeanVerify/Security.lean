import LeanVerify.Invariants
namespace LeanVerify
theorem pipx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pipxMint st amt val = none := by
  simp [pipxMint, hLock]

theorem pipx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pipxUnitCostWei) : pipxMint st amt val = none := by
  unfold pipxMint
  simp [Nat.not_le_of_lt hUnder]

theorem pipx_zero_owner_rejected (st : ContractState) :
    pipxAcceptOwner st 0 = none := by
  simp [pipxAcceptOwner]
end LeanVerify
