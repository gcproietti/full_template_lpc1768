# 1 "Source/functions.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 404 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "Source/functions.c" 2
# 1 "Source\\functions.h" 1








extern volatile int buttons_flag;

extern unsigned short AD_current;

// Function to extract bits between indices `start` and `end` (inclusive)
// Parameters:
// value - The 32-bit value from which the bits will be extracted
// start - The starting index of the bit range to extract (0 to 31)
// end - The ending index of the bit range to extract (0 to 31)
// Returns:
// The extracted bits as an unsigned short (16 bits)
unsigned short extract_bits(unsigned int value, int start, int end);

// Function to represent a 32-bit value on the LEDs, 8 bits at a time
// Parameters:
// res - The 32-bit value to be displayed on the LEDs
// position - The position of the byte to display (0 to 3)
// - 0: least significant byte (LSB), 1: next byte, etc.
// No return value; output is sent directly to LEDs
void represent_on_leds(unsigned int res, int position);

int CheckAndClearButton(int btn_index, int press_type);
# 2 "Source/functions.c" 2

// Function to extract bits between the indices `start` and `end` (inclusive)
unsigned short extract_bits(unsigned int value, int start, int end) {
    // Ensure the `start` index is greater than or equal to `end`,
    // and both are within valid bounds (0 to 31)
    if (start < end || start >= 32 || end < 0) {
        return 0; // Return 0 for invalid input
    }

    // Calculate the number of bits to extract
    int num_bits = start - end + 1;

    // Create a mask to isolate the desired bits
    unsigned int mask = ((1U << num_bits) - 1) << end;

    // Isolate the bits using the mask and shift them to the rightmost position
    unsigned short result = (value & mask) >> end;

    return result; // Return the extracted bits as an unsigned short
}







void represent_on_leds(unsigned int res, int position) {
    // Validate the position (must be between 0 and 3)
    if (position < 0 || position > 3) {
        // Invalid position; do nothing
        return;
    }

    // Extract 8 bits (1 byte) corresponding to the given position
    unsigned char aus = (res >> (8 * position)) & 0xFF;

    // Output the extracted byte to the LEDs
    LED_Out(aus);
}
# 52 "Source/functions.c"
int CheckAndClearButton(int btn_index, int press_type) {
    int shift = btn_index * 4;

    if ((buttons_flag >> shift) & press_type) {
        // if the button is pressed the flag is erased first!
        buttons_flag &= ~(press_type << shift);
        return 1;
    }
    return 0;
}
