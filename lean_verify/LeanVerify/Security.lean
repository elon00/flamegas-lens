import LeanVerify.Invariants
namespace LeanVerify
theorem flamegas_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flamegas_lensMint st amt val = none := by
  simp [flamegas_lensMint, hLock]

theorem flamegas_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flamegas_lensUnitCostWei) : flamegas_lensMint st amt val = none := by
  unfold flamegas_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem flamegas_lens_zero_owner_rejected (st : ContractState) :
    flamegas_lensAcceptOwner st 0 = none := by
  simp [flamegas_lensAcceptOwner]
end LeanVerify
