#!/usr/bin/env bash
# p81 instrument 2 -- classify an extension as CODE / DATA / DOC / OTHER.
# The classes are declared HERE, in the seal commit, before any census is run, so the
# classification cannot be fitted to the census afterwards.
case "${1,,}" in
  .py|.ts|.tsx|.js|.jsx|.mjs|.cjs|.go|.rs|.java|.kt|.rb|.php|.cs|.c|.h|.cc|.cpp|.hpp|.m|.swift|.scala|.sh|.bash|.ps1|.pl|.lua|.r|.vue|.svelte|.sql|.ftl|.groovy|.ex|.exs|.dart|.jl) echo CODE ;;
  .json|.yml|.yaml|.toml|.xml|.csv|.tsv|.ini|.cfg|.properties|.env|.lock|.proto|.graphql) echo DATA ;;
  .md|.rst|.txt|.adoc|.pdf|.html|.htm) echo DOC ;;
  *) echo OTHER ;;
esac
