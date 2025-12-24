// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract HelloWorld {
    string private message;

    event MessageUpdated(
        string oldMessage,
        string newMessage,
        address indexed updatedBy
    );

    constructor(string memory initialMessage) {
        message = initialMessage;
    }

    function getMessage() public view returns (string memory) {
        return message;
    }

    function setMessage(string calldata newMessage) external {
        string memory old = message;
        message = newMessage;
        _afterUpdate();
        emit MessageUpdated(old, newMessage, msg.sender);
    }

    function _afterUpdate() private pure {}
}