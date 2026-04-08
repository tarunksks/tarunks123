"""
Time Converter - Convert minutes to human readable format
Example: 130 minutes -> "2 hrs 10 minutes"
         110 minutes -> "1 hr 50 minutes"
"""

def convert_minutes_to_readable(minutes):
    """
    Convert minutes to human readable format (hours and minutes)
    
    Args:
        minutes (int): Number of minutes to convert
    
    Returns:
        str: Human readable time format
    """
    if minutes < 0:
        return "Invalid input: minutes cannot be negative"
    
    hours = minutes // 60
    remaining_minutes = minutes % 60
    
    # Build the result string
    result = ""
    
    if hours > 0:
        result += f"{hours} hr"
        if hours > 1:
            result += "s"
    
    if remaining_minutes > 0:
        if result:  # Add space if hours were added
            result += " "
        result += f"{remaining_minutes} minute"
        if remaining_minutes > 1:
            result += "s"
    
    # Handle edge case: 0 minutes
    if not result:
        result = "0 minutes"
    
    return result


def main():
    """Main function to demonstrate time conversion"""
    # Test cases
    test_cases = [
        0,      # Edge case: 0 minutes
        1,      # Edge case: 1 minute
        60,     # Exactly 1 hour
        61,     # 1 hour 1 minute
        110,    # 1 hour 50 minutes
        130,    # 2 hours 10 minutes
        125,    # 2 hours 5 minutes
        1440,   # 24 hours
        1441,   # 24 hours 1 minute
    ]
    
    print("=" * 50)
    print("TIME CONVERTER - Minutes to Readable Format")
    print("=" * 50)
    
    for minutes in test_cases:
        readable = convert_minutes_to_readable(minutes)
        print(f"{minutes:4d} minutes -> {readable}")
    
    print("\n" + "=" * 50)
    print("Interactive Mode")
    print("=" * 50)
    
    # Interactive input
    while True:
        try:
            user_input = input("\nEnter number of minutes (or 'quit' to exit): ").strip()
            
            if user_input.lower() in ['quit', 'q', 'exit']:
                print("Thank you for using Time Converter!")
                break
            
            minutes = int(user_input)
            readable = convert_minutes_to_readable(minutes)
            print(f"Result: {readable}")
        
        except ValueError:
            print("Invalid input! Please enter a valid integer.")


if __name__ == "__main__":
    main()
