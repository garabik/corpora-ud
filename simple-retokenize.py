#!/usr/bin/env python3

import sys

def main():
    buf = []
    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        if line.startswith('<') and line.endswith('>'):
            if buf:
                print(' '.join(buf))
                buf = []
            print(line)
        else:
            buf.append(line)
    if buf:
        print(' '.join(buf))

if __name__ == '__main__':
    main()
