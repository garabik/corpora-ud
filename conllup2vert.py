#!/usr/bin/python3

# convert conllu+ to vertical

# stdin to stdout

import sys, re

def conllup2vert():
    doc_header = None
    in_doc = False
    in_p = False
    in_s = False
    mw_form = None
    for line in sys.stdin:
        l = line.strip()
        if l.startswith('# <doc'):
            assert not doc_header, 'Double doc header line '+repr(l)
            doc_header = l[2:].strip()
        elif l.startswith('# newdoc'):
            if in_s:
                print('</s>')
                in_s = False
            if in_p:
                print('</p>')
                in_p = False
            if in_doc:
                print('</doc>')
            print(doc_header)
            doc_header = None
            in_doc = True
        elif l.startswith('# newpar'):
            if in_s:
                print('</s>')
                in_s = False
            if in_p:
                print('</p>')
            print('<p>')
            in_p = True
            in_s = False
        elif l.startswith('# sent_id'):
            if in_s:
                print('</s>')
            print('<s>')
            in_s = True
        elif l.startswith('#'):
            continue
        elif not l:
            continue
        else:
            columns = l.split('\t')
            id_, form, lemma, upos, xpos, feats, head, deprel, deps, misc = columns
            nospaceafter = 'SpaceAfter=No' in misc
            if form == '|': # replace with broken bar
                form = '¦'
            if '-' in id_: # multiword token
                assert id_.count('-')==1, 'Invalid multiword token id '+repr(id_)
                mw_from, mw_to = id_.split('-')
                mw_form = form
            else:
                if mw_form:
                    form+='|'+mw_form
                mw_form = None
            if not mw_form:
                print(form, lemma, upos, xpos, feats, head, deprel, sep='\t')
                if nospaceafter:
                    print('<g/>')
    if in_s:
        print('</s>')
    if in_p:
        print('</p>')
    if in_doc:
        print('</doc>')

if __name__=='__main__':
    conllup2vert()

