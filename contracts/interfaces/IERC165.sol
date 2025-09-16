// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

// ERC165 Interface
interface IERC165 {
    function supportsInterface(bytes4 interfaceId) external view returns (bool);
}
