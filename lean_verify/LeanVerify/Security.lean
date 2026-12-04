import LeanVerify.Invariants
namespace LeanVerify
theorem blobx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blobxMint st amt val = none := by
  simp [blobxMint, hLock]

theorem blobx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blobxUnitCostWei) : blobxMint st amt val = none := by
  unfold blobxMint
  simp [Nat.not_le_of_lt hUnder]

theorem blobx_zero_owner_rejected (st : ContractState) :
    blobxAcceptOwner st 0 = none := by
  simp [blobxAcceptOwner]
end LeanVerify
