#!/usr/bin/env python

# called from 10-download_lang.sh

# keep downloading from the map file until the size of downloaded files exceeds the expected size

# $1 - mapfile
# $2 - directory where to put the downloaded files

import os, sys, glob, subprocess

def get_downloaded_size(dr):
    # size of all *.zstd files in dir, no recursion
    total_size = 0
    for f in glob.glob(os.path.join(dr, '*.zst')):
        total_size += os.path.getsize(f)
    return total_size


def is_alread_downloaded(url, dr):
    # check if the file corresponding to the url is already downloaded
    filename = os.path.basename(url)
    filepath = os.path.join(dr, filename)
    return os.path.exists(filepath)

def main():
    THR_SIZE = 9 * 1024 * 1024 * 1024 # 9GB
    mapfile = sys.argv[1]
    urls = open(mapfile).read().strip().split('\n')
    urls = [x.strip() for x in urls if x.strip() != '']
    while get_downloaded_size(sys.argv[2]) < THR_SIZE:
        if not urls:
            raise Exception('No more urls to download...')
        url = urls[0]
        print('Downloading', url)
        # invoke wget to download, with retry
        if not is_alread_downloaded(url, sys.argv[2]):
            st = subprocess.run(['wget', '-c', url, '-P', sys.argv[2]], check=True)
            if st.returncode != 0:
                raise Exception('Failed to download', url)
        del urls[0]

if __name__ == '__main__':
    main()

