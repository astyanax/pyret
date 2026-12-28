# Installation

Unlike many other languages, Pyret does not require you to install the language globally.
Instead, the developers of Pyret have made their compiler available as an [npm package][pyret-npm].
You will install Pyret using `npm` for each exercise:
there will be more details on the [Testing][tests] page.

You need to install Node.js, a JavaScript runtime environment.
On the [Node.js download][download] page, make sure you select `npm` as the package manager.

~~~~exercism/note
Currently, the pyret-npm package is only compatible with Linux and MacOS.
Windows users will need to install pyret-npm using either WSL or a virtual machine.
~~~~

If you prefer not to install anything, you can solve exercises in [Pyret's online IDE][code-pyret] instead.
The exercises use `use context starter2024`, so change the IDE's default `use context` line to match it (see [Testing][tests]).

[code-pyret]: https://code.pyret.org/
[pyret-npm]: https://www.npmjs.com/package/pyret-npm
[tests]: ./tests
[download]: https://nodejs.org/en/download