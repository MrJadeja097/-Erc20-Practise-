// SPDX-License-Identifier: MIT

pragma solidity ^0.8.28;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol";

contract eSparkBizToken is ERC20,ERC20Pausable {

    error eSparkBizToken__YouAreNotTheOwner();
    error eSparkBizToken__AddressNotFound(address user);
    error eSparkBizToken__UserIsBlocked(address user);

    address private immutable OWNER;
    mapping (address users => bool isBlocked) internal blockList;

    constructor () ERC20("eSparkBizToken", "ESP") {
        OWNER = msg.sender;
    }

    modifier onlyOwner() {
        if (msg.sender != OWNER) {
            revert eSparkBizToken__YouAreNotTheOwner();
        }
        _;
    }

    modifier notBlocked() {
        if (blockList[msg.sender] == true){
            revert eSparkBizToken__UserIsBlocked(msg.sender);
        }
        _;
    }

    function isBlocked(address user) internal view{
         if (blockList[user] == true){
            revert eSparkBizToken__UserIsBlocked(user);
        }
    }

    function pause() public onlyOwner {
        _pause();
    }

    function unpause() public onlyOwner {
        _unpause();
    }

    function _update(address from, address to, uint256 value)
        internal
        notBlocked
        override(ERC20, ERC20Pausable) 
    {
        isBlocked(from);
        isBlocked(to);
        super._update(from, to, value);
        
    }

    function _approve(address owner, address spender, uint256 value, bool emitEvent) internal override {
        if (owner != address(0)) {
            isBlocked(owner);
        }
        isBlocked(spender);
        super._approve(owner, spender, value, emitEvent);
    }

    function mint(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
    }

    function getOwner() external view returns (address) {
        return OWNER;
    }

    function addToBlockList(address user) external onlyOwner {
        if (user == address(0)){
            revert eSparkBizToken__AddressNotFound(user);
        }
        blockList[user] = true;
    }

    function checkBlocked(address user) external view returns(bool){
        return blockList[user];
    }
}