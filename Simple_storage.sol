// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleStorage {
    // State variable to store a number
    uint256 private storedNumber;

    // Event to log when the number is updated
    event NumberUpdated(uint256 newNumber, address updatedBy);

    // Store a new number
    function setNumber(uint256 _number) public {
        storedNumber = _number;
        emit NumberUpdated(_number, msg.sender);
    }

    // Retrieve the stored number
    function getNumber() public view returns (uint256) {
        return storedNumber;
    }
}
