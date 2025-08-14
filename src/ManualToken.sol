//SPDX - License - Identifier: MIT
pragma solidity ^0.8.24;

contract ManualToken {
    function name() public view returns (string memory){
        return "Manual Token";
    }

    function decimals() public view returns (uint8){
        return 8;
    }

    function totalSupply() public view returns (uint256){
        return 100 ether;
    }

}
