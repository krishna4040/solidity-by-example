// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract Variables {
    string public text = "Hello";
    uint256 public num = 123;

    function doSomething() public view {
      uint256 i = 456;
      uint256 j = 789;
      address sender = msg.sender;
    }
}
