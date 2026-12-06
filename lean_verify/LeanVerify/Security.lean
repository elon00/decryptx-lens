import LeanVerify.Invariants
namespace LeanVerify
theorem decryptx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : decryptx_lensMint st amt val = none := by
  simp [decryptx_lensMint, hLock]

theorem decryptx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * decryptx_lensUnitCostWei) : decryptx_lensMint st amt val = none := by
  unfold decryptx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem decryptx_lens_zero_owner_rejected (st : ContractState) :
    decryptx_lensAcceptOwner st 0 = none := by
  simp [decryptx_lensAcceptOwner]
end LeanVerify
