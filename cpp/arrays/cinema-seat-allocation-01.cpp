/**
 * Cinema Seat Allocation - 01
 * =============================================================================
 *
 * Refer:
 *
 * https://leetcode.com/problems/cinema-seat-allocation/
 */

#include "tests.h"

/* =============================================================================
 * Algorithms implementation
 * =============================================================================
 */

#define _cinema_seat_allocation_desc "Cinema Seat Allocation"

// Bit masks for groups of 4 consecutive seats (0-indexed seats 0..9).
// Left  : seats 2,3,4,5 -> bits 1,2,3,4
// Middle: seats 4,5,6,7 -> bits 3,4,5,6
// Right : seats 6,7,8,9 -> bits 5,6,7,8
static constexpr int kLeftMask = 0b0000011110;   // 0x1E
static constexpr int kMiddleMask = 0b0001111000; // 0x78
static constexpr int kRightMask = 0b0111100000;  // 0x1E0

/* TC : O(m) where m = reservedSeats.size()
// SC : O(min(n, m))
 */
int maxNumberOfFamilies(int n, const vi2_t &reservedSeats) {
  umi_t rowMask;
  rowMask.reserve(reservedSeats.size());
  for (const auto &r : reservedSeats) {
    int row = r[0] - 1;
    int seat = r[1] - 1;
    rowMask[row] |= (1 << seat);
  }

  // Rows with no reservations fit 2 families each (left + right groups).
  int total = 2 * (n - (int)rowMask.size());

  for (const auto &kv : rowMask) {
    int mask = kv.second;
    bool left = (mask & kLeftMask) == 0;
    bool middle = (mask & kMiddleMask) == 0;
    bool right = (mask & kRightMask) == 0;

    if (left && right)
      total += 2;
    else if (left || middle || right)
      total += 1;
  }
  return total;
}

/* =============================================================================
 * Test code
 * =============================================================================
 */
#define _cinema_seat_allocation_check(n, rs, e)                                \
  {                                                                            \
    int a = maxNumberOfFamilies(n, rs);                                        \
    CHECK_EQ(e, a);                                                            \
    SHOW_OUTPUT(n, a)                                                          \
  }

TEST(cinemaSeatAllocation, _cinema_seat_allocation_desc) {
  vi2_t i;
  int n, e;

  n = 3;
  i = {{1, 2}, {1, 3}, {1, 8}, {2, 6}, {3, 1}, {3, 10}};
  e = 4;
  _cinema_seat_allocation_check(n, i, e);

  n = 2;
  i = {{2, 1}, {1, 8}, {2, 6}};
  e = 2;
  _cinema_seat_allocation_check(n, i, e);

  n = 4;
  i = {{4, 3}, {1, 4}, {4, 6}, {1, 7}};
  e = 4;
  _cinema_seat_allocation_check(n, i, e);
}

INIT_TEST_MAIN();
