import LeanVerify.Invariants
namespace LeanVerify
theorem autofx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : autofx_lensMint st amt val = none := by
  simp [autofx_lensMint, hLock]

theorem autofx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * autofx_lensUnitCostWei) : autofx_lensMint st amt val = none := by
  unfold autofx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem autofx_lens_zero_owner_rejected (st : ContractState) :
    autofx_lensAcceptOwner st 0 = none := by
  simp [autofx_lensAcceptOwner]
end LeanVerify
