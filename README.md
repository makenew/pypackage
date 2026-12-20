# Python Package Skeleton

[![PyPI](https://img.shields.io/pypi/v/makenew-pypackage.svg)](https://pypi.org/project/makenew-pypackage/)
[![GitHub Actions](https://github.com/makenew/pypackage/actions/workflows/check.yml/badge.svg)](https://github.com/makenew/pypackage/actions/workflows/check.yml)

Package skeleton for a Python module.

## Description

<!-- makenew:start -->

Bootstrap a new [Python] package in less than a minute.

### Features

- Publishing to [PyPI].
- Extremely fast Python package and project management with [uv][feature-uv].
- Run development tasks with [just][feature-just].
- Extremely fast Python linting and code formatting with [Ruff].
- [pytest] helps you write better programs.
- Fully automated version management and package publishing with [semantic-release][feature-semantic-release].
- Continuous checks and tests with [GitHub Actions].
- [Keep a CHANGELOG].
- Consistent coding with [EditorConfig].
- Badges from [Shields.io].
- Start coding instantly with [GitHub Codespaces].

[EditorConfig]: https://editorconfig.org/
[GitHub Actions]: https://github.com/features/actions
[GitHub Codespaces]: https://github.com/features/codespaces
[Keep a CHANGELOG]: https://keepachangelog.com/
[PyPI]: https://pypi.org/
[Python]: https://www.python.org/
[Ruff]: https://github.com/astral-sh/ruff
[Shields.io]: https://shields.io/
[feature-just]: https://just.systems/
[feature-semantic-release]: https://semantic-release.gitbook.io/semantic-release/
[feature-uv]: https://docs.astral.sh/uv/
[pytest]: https://docs.pytest.org/

### Bootstrapping a New Project

1. Create an empty (**non-initialized**) repository on GitHub.
2. Clone the main branch of this repository with
   ```
   $ git clone --single-branch https://github.com/makenew/pypackage.git new-pypackage
   $ cd new-pypackage
   ```
   Optionally, reset to the latest [release] with
   ```
   $ git reset --hard <version-tag>
   ```
3. Run
   ```
   $ ./makenew.sh
   ```
   This will replace the boilerplate, delete itself,
   remove the git remote, remove upstream tags,
   and stage changes for commit.
4. Set up [PyPI Trusted Publishing](#pypi-trusted-publishing) and the GitHub repository secrets.
5. Review, commit, and push the changes to GitHub with
   ```
   $ git diff --cached
   $ git commit -m "Replace makenew boilerplate"
   $ git remote add origin git@github.com:<user>/<new-pypackage>.git
   $ git push -u origin main
   ```
6. Ensure the GitHub action passes,
   then publish the initial version of the package with
   ```
   $ uv sync
   $ uv version --bump patch
   $ just version
   ```

[release]: https://github.com/makenew/pypackage/releases

### Updating

If you want to pull in future updates from this skeleton,
you can fetch and merge in changes from this repository.

Add this as a new remote with

```
$ git remote rename origin upstream
```

and then configure your `origin` branch as normal.

Otherwise, add this as a new remote with

```
$ git remote add upstream git@github.com:makenew/pypackage.git
```

You can then fetch and merge changes with

```
$ git fetch --no-tags upstream
$ git merge upstream/main
```

#### Changelog

Note that `CHANGELOG.md` is just a template for this skeleton.
The actual changes for this project are documented in the commit history
and summarized under [Releases].

[Releases]: https://github.com/makenew/pypackage/releases

<!-- makenew:end -->

## Installation

This package is registered on the [Python Package Index (PyPI)]
as [makenew-pypackage].

Install it with

```
$ uv add makenew-pypackage
```

[Python Package Index (PyPI)]: https://pypi.org/
[makenew-pypackage]: https://pypi.org/project/makenew-pypackage/

## Development and Testing

### Quickstart

```
$ git clone https://github.com/makenew/pypackage.git
$ cd pypackage
$ uv sync
```

Run each command below in a separate terminal window:

```
$ just watch
```

Primary development tasks are defined in the `justfile`.

### Source Code

The [source code] is hosted on GitHub.
Clone the project with

```
$ git clone https://github.com/makenew/pypackage.git
```

[source code]: https://github.com/makenew/pypackage

### Requirements

You will need [Python 3], [uv], and [just].

Install the development dependencies with

```
$ uv sync
```

[Python 3]: https://www.python.org/
[just]: https://just.systems/
[uv]: https://docs.astral.sh/uv/

### Tests

Lint code with

```
$ just lint
```

Run tests with

```
$ just test
```

Run tests on changes with

```
$ just watch
```

### Publishing

New versions are created with [uv version].

[uv version]: https://docs.astral.sh/uv/reference/cli/#uv-version

#### Automatic

New versions are released automatically with [semantic-release]
as long as commits follow the [Angular Commit Message Conventions].

[Angular Commit Message Conventions]: https://semantic-release.gitbook.io/semantic-release/#commit-message-format
[semantic-release]: https://semantic-release.gitbook.io/

#### Manual

Publish a new version by triggering a [version workflow_dispatch on GitHub Actions].
Set the `version` input to an explicit version or to `major`, `minor`, or `patch`.

This may be done on the web or using the [GitHub CLI] with

```
$ gh workflow run version.yml --raw-field version=<version>
```

[GitHub CLI]: https://cli.github.com/
[version workflow_dispatch on GitHub Actions]: https://github.com/makenew/pypackage/actions?query=workflow%3Aversion

## GitHub Actions

GitHub Actions dependencies are pinned in the [Actions lockfile].

[Actions lockfile]: https://docs.github.com/en/actions/how-tos/secure-your-work/lock-workflow-dependencies

### PyPI Trusted Publishing

Add a [trusted publisher] on PyPI using your GitHub owner and repository, the
`publish.yml` workflow, and the `pypi` environment. For a new package,
add a pending publisher before the first release.

[trusted publisher]: https://docs.pypi.org/trusted-publishers/

### Secrets for Optional GitHub Actions

The version, format, generate, and semantic-release GitHub actions
require a user with write access to the repository.
Set these additional secrets to enable the action:

- `GH_TOKEN`: A personal access token for the user.
- `GIT_USER_NAME`: The name to set for Git commits.
- `GIT_USER_EMAIL`: The email to set for Git commits.
- `GPG_PRIVATE_KEY`: The [GPG private key].
- `GPG_PASSPHRASE`: The GPG key passphrase.

[GPG private key]: https://github.com/marketplace/actions/import-gpg#prerequisites

## Contributing

Please submit and comment on bug reports and feature requests.

To submit a patch:

1. Fork it (<https://github.com/makenew/pypackage/fork>).
2. Create your feature branch (`git checkout -b my-new-feature`).
3. Make changes.
4. Commit your changes (`git commit -am 'Add some feature'`).
5. Push to the branch (`git push origin my-new-feature`).
6. Create a new Pull Request.

## License

This Python package is licensed under the MIT license.

## Warranty

This software is provided by the copyright holders and contributors "as is" and
any express or implied warranties, including, but not limited to, the implied
warranties of merchantability and fitness for a particular purpose are
disclaimed. In no event shall the copyright holder or contributors be liable for
any direct, indirect, incidental, special, exemplary, or consequential damages
(including, but not limited to, procurement of substitute goods or services;
loss of use, data, or profits; or business interruption) however caused and on
any theory of liability, whether in contract, strict liability, or tort
(including negligence or otherwise) arising in any way out of the use of this
software, even if advised of the possibility of such damage.
