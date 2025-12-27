// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;


contract Task_02 {
   uint[] public dynamicArray;
   uint[5] public fixedArray;


   function addToDynamicArray(uint _value) external {
       dynamicArray.push(_value);
   }

   function sumDynamicArrayItems() external view returns (uint256) {
    uint256 sum = 0;
    for (uint i = 0; i < dynamicArray.length; ++i) {
      sum += dynamicArray[i];
    }
    return sum;
   }
}