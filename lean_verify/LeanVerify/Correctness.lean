import LeanVerify.Security
namespace LeanVerify
theorem mercury_speed_quic_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : mercury_speed_quicMint st amt val = some st') :
    st'.totalSupply <= mercury_speed_quicMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold mercury_speed_quicMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem mercury_speed_quic_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : mercury_speed_quicMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold mercury_speed_quicMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
