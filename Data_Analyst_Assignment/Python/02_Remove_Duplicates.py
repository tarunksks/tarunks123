def remove_duplicates(text):
    result = ""

    for char in text:
        if char not in result:
            result = result + char

    print(result)


# Test
remove_duplicates("programming")
remove_duplicates("hello")
