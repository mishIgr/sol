// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Task_11 {
   address public owner;

   constructor() {
       owner = msg.sender;
   }

   modifier onlyOwner() {
       require(msg.sender == owner, "Not the contract owner");
       _;
   }

   function transferOwnership(address _newOwner) public onlyOwner {
       require(_newOwner != address(0), "New owner cannot be the zero address");
       owner = _newOwner;
   }
}