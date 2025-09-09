// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol";

/**
 * @title Clovis Token
 * @dev ERC20 token with burn functionality, ownership control, and permit support
 */
contract Clovis is ERC20, ERC20Burnable, Ownable, ERC20Permit {
    uint8 private _decimals;

    /**
     * @dev Constructor that sets the token name, symbol, decimals, and initial supply
     * @param name The name of the token
     * @param symbol The symbol of the token
     * @param decimals_ The number of decimals for the token
     * @param initialSupply The initial supply of tokens (in smallest unit)
     * @param owner The address that will own the contract
     */
    constructor(string memory name, string memory symbol, uint8 decimals_, uint256 initialSupply, address owner)
        ERC20(name, symbol)
        Ownable(owner)
        ERC20Permit(name)
    {
        _decimals = decimals_;
        _mint(owner, initialSupply);
    }

    /**
     * @dev Returns the number of decimals used to get its user representation
     */
    function decimals() public view virtual override returns (uint8) {
        return _decimals;
    }

    /**
     * @dev Mint new tokens (only owner can call this)
     * @param to The address to mint tokens to
     * @param amount The amount of tokens to mint
     */
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}
