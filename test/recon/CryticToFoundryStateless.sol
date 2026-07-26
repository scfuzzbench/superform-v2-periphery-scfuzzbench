// SPDX-License-Identifier: GPL-2.0
pragma solidity ^0.8.0;

import { Test } from "forge-std/Test.sol";
import { CryticTester } from "./CryticTester.sol";

contract CryticToFoundryStateless is Test {
    CryticTester internal target;

    function setUp() public {
        // Keep this supplemental campaign isolated without removing state-dependent
        // assertions from the main stateful campaign.
        target = new CryticTester();

        targetSender(address(0x10000));
        targetSender(address(0x20000));
        targetSender(address(0x30000));
        targetContract(address(target));
        targetSelector(FuzzSelector({ addr: address(target), selectors: _statelessSelectors() }));
    }

    function _statelessSelectors() internal view returns (bytes4[] memory selectors) {
        selectors = new bytes4[](22);
        selectors[0] = target.doomsday_previewDepositEquivalence_ASSERTION_PREVIEW_DEPOSIT_EQUIVALENCE.selector;
        selectors[1] = target.doomsday_previewMintEquivalence_ASSERTION_PREVIEW_MINT_EQUIVALENCE.selector;
        selectors[2] = target.doomsday_mintRedeemSymmetrical_ASSERTION_MINT_REDEEM_SYMMETRICAL.selector;
        selectors[3] = target.doomsday_depositWithdrawSymmetrical_ASSERTION_DEPOSIT_WITHDRAW_SYMMETRICAL.selector;
        selectors[4] =
        target.doomsday_maxRedeemResetsAfterFullRedemption_ASSERTION_MAX_REDEEM_RESETS_AFTER_FULL_REDEMPTION.selector;
        selectors[5] =
        target.doomsday_maxWithdrawResetsAfterFullWithdrawal_ASSERTION_MAX_WITHDRAW_RESETS_AFTER_FULL_WITHDRAWAL
            .selector;
        selectors[6] =
        target.doomsday_fulfillDoesntOverRedeemMultipleActors_ASSERTION_FULFILL_DOESNT_OVER_REDEEM_MULTIPLE_ACTORS
            .selector;
        selectors[7] =
        target.doomsday_primaryManagerAlwaysChangeable_ASSERTION_PRIMARY_MANAGER_ALWAYS_CHANGEABLE.selector;
        selectors[8] = target.doomsday_allUsersCanWithdraw_ASSERTION_ALL_USERS_CAN_WITHDRAW_WHEN_UNPAUSED.selector;
        selectors[9] =
        target.doomsday_redemptionsNeverReverts_ASSERTION_REDEEM_SHOULD_NOT_REVERT_INVALID_REDEEM_CLAIM.selector;
        selectors[10] =
        target.global_previewEquivalenceFromShares_ASSERTION_GLOBAL_PREVIEW_EQUIVALENCE_FROM_SHARES.selector;
        selectors[11] =
        target.global_previewEquivalenceFromAssets_ASSERTION_GLOBAL_PREVIEW_EQUIVALENCE_FROM_ASSETS.selector;
        selectors[12] =
        target.global_comparePreviewMintAndConvertToAssets_ASSERTION_GLOBAL_PREVIEW_MINT_GTE_CONVERT_TO_ASSETS.selector;
        selectors[13] =
        target.global_comparePreviewDepositAndConvertToShares_ASSERTION_GLOBAL_CONVERT_TO_SHARES_GTE_PREVIEW_DEPOSIT
            .selector;
        selectors[14] = target.assert_canary_ASSERTION_CANARY.selector;
        selectors[15] = target.global_erc7540_4_deposit_ASSERTION_ERC7540_4_DEPOSIT.selector;
        selectors[16] = target.global_erc7540_4_mint_ASSERTION_ERC7540_4_MINT.selector;
        selectors[17] = target.global_erc7540_4_withdraw_ASSERTION_ERC7540_4_WITHDRAW.selector;
        selectors[18] = target.global_erc7540_4_redeem_ASSERTION_ERC7540_4_REDEEM.selector;
        selectors[19] = target.global_erc7540_5_ASSERTION_ERC7540_5.selector;
        selectors[20] = target.global_erc7540_7_withdraw_ASSERTION_ERC7540_7_WITHDRAW.selector;
        selectors[21] = target.global_erc7540_7_redeem_ASSERTION_ERC7540_7_REDEEM.selector;
    }

    function invariant_noop() public pure returns (bool) {
        return true;
    }
}
