import LeanVerify.Invariants
namespace LeanVerify
theorem solidx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solidxMint st amt val = none := by
  simp [solidxMint, hLock]

theorem solidx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solidxUnitCostWei) : solidxMint st amt val = none := by
  unfold solidxMint
  simp [Nat.not_le_of_lt hUnder]

theorem solidx_zero_owner_rejected (st : ContractState) :
    solidxAcceptOwner st 0 = none := by
  simp [solidxAcceptOwner]
end LeanVerify
