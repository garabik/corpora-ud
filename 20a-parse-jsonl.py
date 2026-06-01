#!/usr/bin/env python3

# read jsonl from stdin

import sys, json, re

import bs4

from pprint import pprint

def mini_tokenizer(txt):
    "very stupid tokenizer"
    return txt.split()

def parse_jsonl():
    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        try:
            obj = json.loads(line)
            del obj['text']
        except json.JSONDecodeError as e:
            print(f"Error parsing JSON: {e}", file=sys.stderr)
        if 'xml' not in obj:
            continue
        crawl_id = obj['crawl_id']
        hplt_de = obj['de']
        id_ = 'hplt-'+obj['id']
        html_lang = obj.get('html_lang', [])
        html_lang = ','.join(html_lang)
        mimetype = obj['c']
        timestamp = obj['ts']
        date = timestamp.split('T')[0]
        year = date.split('-')[0]
        url = obj['u']
        assert '"' not in url
        assert '"' not in id_
        assert '"' not in crawl_id
        assert '"' not in hplt_de
        #assert '"' not in html_lang
        html_lang = html_lang.replace('"', '')
        assert '"' not in mimetype
        assert '"' not in timestamp
        header = f'<doc crawl_id="{crawl_id}" hplt_de="{hplt_de}" id="{id_}" html_lang="{html_lang}" mimetype="{mimetype}" timestamp="{timestamp}" date="{date}" year="{year}" url="{url}">'
        xml_text = obj['xml']
        # find all <p> tags in the xml_text
        soup = bs4.BeautifulSoup(xml_text, 'xml')
        p_tags = soup.find_all('p')
        print(header)
        for p in p_tags:
            p_text = p.get_text().strip()
            if not p_text:
                continue
            tokens = mini_tokenizer(p_text)
            print('<p>')
            for tok in tokens:
                print(tok)
            print('</p>')
        print('</doc>')


if __name__ == "__main__":
    parse_jsonl()

