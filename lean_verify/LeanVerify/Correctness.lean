import LeanVerify.Security
namespace LeanVerify
theorem pipx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : pipxMint st amt val = some st') :
    st'.totalSupply <= pipxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold pipxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem pipx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : pipxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold pipxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
