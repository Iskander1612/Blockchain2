// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract GasArrayProfiler {
    uint256[] public arr;

    function reset() external {
        delete arr;
    }

    function pushNaive(uint256 n) external {
        for (uint256 i = 0; i < n; i++) {
            arr.push(i);
        }
    }

    function pushOptimized(uint256 n) external {
        uint256[] storage a = arr;
        for (uint256 i = 0; i < n; ) {
            a.push(i);
            unchecked {
                i++;
            }
        }
    }

    function pushUltra(uint256 n) external {
        uint256[] storage a = arr;
        uint256 start = a.length;
        uint256 newLen = start + n;

        while (a.length > newLen) {
            a.pop();
        }

        while (a.length < newLen) {
            a.push();
        }

        for (uint256 i = 0; i < n; ) {
            a[start + i] = i;
            unchecked {
                i++;
            }
        }
    }
}