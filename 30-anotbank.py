#!/usr/bin/env python3

# loop through text with <doc> and <p>, annotate each doc

import sys, re
from udpipe2_client import perform_request


def loop_doc(inp):
    # loop through inp, yielding each doc as a list of lines
    # first and last line of doc are <doc ...> and </doc>, included in the output
    doc = []
    for line in inp:
        line = line.strip()
        if re.match(r"<doc\b", line):
            doc = [line]
        elif line == "</doc>":
            doc.append(line)
            yield doc
            doc = []
        else:
            doc.append(line)

def doc2udinput(doc):
    # convert doc (list of lines) to input suitable for udpipe (paragraphs separated by \n\n)
    # ignore first and last line of doc (the <doc> and </doc> lines)
    paragraphs = []
    for line in doc[1:-1]:
        if line=='<p>':
            pass
        elif line=='</p>':
            paragraphs.append('')
        else:
            paragraphs.append(line)
    txt = '\n'.join(paragraphs)
    return txt


def udannotate(txt, model='cs'):
    data = {
        "input": '',
        "output": 'conllu',
        "data": txt,
        'model': model,
        'tokenizer': '',
        'parser': '',
        'tagger': '',
    }
    service = 'http://localhost:8001'

    response = perform_request(service, "process", data)
    if "model" not in response or "result" not in response:
        raise ValueError("Cannot parse the UDPipe 'process' REST request response.")

    #print("UDPipe generated an output using the model '{}'.".format(response["model"]), file=sys.stderr)
    #print("Please respect the model licence (CC BY-NC-SA unless stated otherwise).", file=sys.stderr)

    return response["result"]

def main(lang, max_len=None):
    # max_len is approximate maximum length in tokens to annotate
    cur_len = 0
    for doc in loop_doc(sys.stdin):
        #print(doc)
        header = doc[0]
        udinput = doc2udinput(doc)
        annotated = udannotate(udinput, model=lang)
        print('#',header)
        len_annotated = len([x for x in annotated.splitlines() if x.strip() and not x.startswith('#')])
        cur_len += len_annotated
        print(annotated)
        if max_len and cur_len>=max_len:
            break

if __name__ == "__main__":
    if len(sys.argv)==3:
        max_len = int(sys.argv[2])
    elif len(sys.argv) == 2:
        max_len = None
    else:
        raise ValueError("Bad parameters")
    lang=sys.argv[1]
    main(lang, max_len)

