# Advent of Code 2026


## Whats going on

Using a SSG built with pkl to push the code examples to a documentation site. 

## Install pkl

https://pkl-lang.org/main/current/pkl-cli/index.html#installation

```
brew install pkl
```

## Prepping the editor
https://pkl-lang.org/main/current/tools.html

for example:
https://pkl-lang.org/vscode/current/installation.html

Download the latest version of the .vsix file from https://github.com/apple/pkl-vscode/releases/latest/

```
code --install-extension myextension.vsix
```

## Pkl Code Gen 

running on the index creates both individual code and listing code.

```
cd $THIS_PACKAGE_ROOT_DIRECTORY
pkl run package://pkg.pkl-lang.org/pkl-swift/pkl.swift@0.10.0#/gen.pkl pkl/aoc_config/*.pkl -o Sources/aocBaseLib/PklGenerated/
```