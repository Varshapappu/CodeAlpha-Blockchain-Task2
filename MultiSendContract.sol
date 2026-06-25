// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * Multi Receiver Payment Contract
 * Created for CodeAlpha Blockchain Internship
 */

contract MultiSendContract {

    event PaymentCompleted(
        uint256 receivers,
        uint256 totalSent
    );

    function splitPayment(
        address payable[] memory walletList
    ) public payable {

        require(walletList.length > 0, "Recipient list is empty");

        uint256 amountForEach = msg.value / walletList.length;

        require(amountForEach > 0, "Ether amount too small");

        for (uint256 index = 0; index < walletList.length; index++) {

            address payable receiver = walletList[index];

            (bool transferred, ) = receiver.call{
                value: amountForEach
            }("");

            require(transferred, "Transaction failed");
        }

        emit PaymentCompleted(
            walletList.length,
            msg.value
        );
    }

    function contractBalance()
        public
        view
        returns(uint256)
    {
        return address(this).balance;
    }
}