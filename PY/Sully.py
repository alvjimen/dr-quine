from os import system

def source(i):
	return 'Sully_' + str(i) + '.py'

def write(file, code, i):
	file.write(code.format(code = code, dquotes = chr(34), i = i))

code = """from os import system

def source(i):
	return 'Sully_' + str(i) + '.py'

def write(file, code, i):
	file.write(code.format(code = code, dquotes = chr(34), i = i))

code = {dquotes}{dquotes}{dquotes}{code}{dquotes}{dquotes}{dquotes}

if __name__ == '__main__':
	i = {i}
	if not __debug__:
		i -= 1
	if i >= 0:
		try:
			with open(source(i), 'w') as file:
				write(file, code, i)
		except:
			exit(1)
		system("python3 -O " + source(i))
"""

if __name__ == '__main__':
	i = 5
	if not __debug__:
		i -= 1
	if i >= 0:
		try:
			with open(source(i), 'w') as file:
				write(file, code, i)
		except:
			exit(1)
		system("python3 -O " + source(i))
