"""
    This program will print its own source
"""

def display(code):
	print(code.format(code = code, dquotes = chr(34)))

if __name__ == '__main__':
	"""
         Another comment
    """
	code = """{dquotes}{dquotes}{dquotes}
    This program will print its own source
{dquotes}{dquotes}{dquotes}

def display(code):
	print(code.format(code = code, dquotes = chr(34)))

if __name__ == '__main__':
	{dquotes}{dquotes}{dquotes}
         Another comment
    {dquotes}{dquotes}{dquotes}
	code = {dquotes}{dquotes}{dquotes}{code}{dquotes}{dquotes}{dquotes}
	display(code)"""
	display(code)
