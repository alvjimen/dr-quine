"""
    This program will print its own source in a file named Grace_kid.py
"""

def write(file, code):
	file.write(code.format(code = code, dquotes = chr(34)))

def grace(code):
	if __name__ == '__main__':
		try:
			with open('Grace_kid.py', 'w') as file:
				write(file, code)
		except:
			exit(1)

code = """{dquotes}{dquotes}{dquotes}
    This program will print its own source in a file named Grace_kid.py
{dquotes}{dquotes}{dquotes}

def write(file, code):
	file.write(code.format(code = code, dquotes = chr(34)))

def grace(code):
	if __name__ == '__main__':
		try:
			with open('Grace_kid.py', 'w') as file:
				write(file, code)
		except:
			exit(1)

code = {dquotes}{dquotes}{dquotes}{code}{dquotes}{dquotes}{dquotes}

grace(code)
"""

grace(code)
