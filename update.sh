#!/bin/sh
# Adds packages to this apt repository, and signs it with the only secret key
# in the gpg keyring.
# Usage: update.sh PACKAGE.deb...
set -eu

list=dists/stable/main/binary-amd64
for deb; do
    name="$(dpkg-deb -f "$deb" Package)_$(dpkg-deb -f "$deb" Version)_$(dpkg-deb -f "$deb" Architecture).deb"
    install -Dm644 "$deb" "$(dirname "$0")/pool/$name"
done
cd "$(dirname "$0")"
mkdir -p "$list/by-hash/SHA256" "$list/by-hash/SHA512"

apt-ftparchive packages pool > "$list/Packages"
gzip -9nkf "$list/Packages"
# GitHub caches files for some minutes. Finding the lists by their hash keeps
# apt from mixing an old list with a new Release file.
for file in "$list/Packages" "$list/Packages.gz"; do
    cp "$file" "$list/by-hash/SHA256/$(sha256sum "$file" | cut -d' ' -f1)"
    cp "$file" "$list/by-hash/SHA512/$(sha512sum "$file" | cut -d' ' -f1)"
done

rm -f dists/stable/Release dists/stable/InRelease dists/stable/Release.gpg
release=$(mktemp)
trap 'rm -f "$release"' EXIT
apt-ftparchive \
    -o APT::FTPArchive::Release::Origin=dqfc \
    -o APT::FTPArchive::Release::Label=dqfc \
    -o APT::FTPArchive::Release::Suite=stable \
    -o APT::FTPArchive::Release::Codename=stable \
    -o APT::FTPArchive::Release::Architectures=amd64 \
    -o APT::FTPArchive::Release::Components=main \
    -o APT::FTPArchive::Release::Acquire-By-Hash=yes \
    release dists/stable > "$release"
install -m644 "$release" dists/stable/Release
gpg --batch --yes --armor --detach-sign -o dists/stable/Release.gpg dists/stable/Release
gpg --batch --yes --clearsign -o dists/stable/InRelease dists/stable/Release
gpg --batch --yes --export > dqfc.gpg
