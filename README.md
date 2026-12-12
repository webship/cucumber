# Cucumber

A Drupal installation profile for managing automated functional
acceptance testing: features written as Gherkin scripts, organised in
directories, with dashboards for each team role.


## Table of contents

- Features
- Requirements
- Installation
- Usage
- Testing


## Features

- A "Feature" media type that stores a Gherkin script, edited with the
  Ace editor ([Gherkin Script](https://www.drupal.org/project/gherkin)).
- A features page, a feature directory and default and admin
  dashboards ([Cucumber Core](https://www.drupal.org/project/cucumber_core)).
- Optional user roles, each with its own dashboard
  ([Cucumber User Roles](https://www.drupal.org/project/cucumber_user_roles)).
- Products, components and projects recipes
  ([Cucumber Recipes](https://www.drupal.org/project/cucumber_recipes)),
  and optional demo content
  ([Cucumber Demos](https://www.drupal.org/project/cucumber_demos)).


## Requirements

Drupal core `^11.4 || ^12`. Drupal 11.4 on PHP 8.5 is the tested default:
the pipeline builds and tests on them (`DRUPAL_CORE` and `_TARGET_PHP` in
`.gitlab-ci.yml`); Drupal 12 and the newest PHP run as optional jobs.
Node.js 24 or later for the tooling and the webship-js suite (`package.json`),
as for the tooling of Drupal core.
Every library comes from a Composer package, so no asset-packagist,
npm-asset or bower-asset repository is needed.

Cucumber depends on two contributed projects that have not reached a
stable release yet:

- [Display Builder](https://www.drupal.org/project/display_builder) —
  newest release `1.0.0-beta10` (**beta**), pulled in by Webassets.
- [Config Update](https://www.drupal.org/project/config_update) —
  newest release `2.0.0-alpha4` (**alpha**), pulled in by Webconfig.

[Media Directories](https://www.drupal.org/project/media_directories) and
its `_ui` / `_editor` components are stable since `3.0.0`; Cucumber Core
asks for `^3.0@rc`, which `3.0.0` meets.

Composer only honours stability flags such as `@beta`, `@rc` and
`@alpha` in the **root** `composer.json`, so a flag written inside a
dependency is ignored. That is why the project root has to relax the
stability itself. `drupal/cucumber_project` already does it; if you
add Cucumber to a `composer.json` of your own, it needs:

```json
{
    "minimum-stability": "beta",
    "prefer-stable": true,
    "require": {
        "drupal/config_update": "^2.0@alpha"
    }
}
```

`prefer-stable` keeps every other package on its stable release: a full
Cucumber install locks 8 non-stable packages out of 196, the Display Builder
and Config Update ones.


## Installation

### With the project template (recommended)

Start from the
[Cucumber Project](https://www.drupal.org/project/cucumber_project) template.
It requires this distribution and relaxes the stability flags for you, so there
is nothing else to configure. Composer, PHP, Drush and the database all run
inside [DDEV](https://ddev.readthedocs.io/en/stable/users/install/ddev-installation/):

```shell
mkdir my-site && cd my-site
ddev config --project-type=drupal --docroot=web
ddev start
ddev composer create-project drupal/cucumber_project:~12.0
ddev restart
ddev drush site:install cucumber --account-name=webmaster --account-pass=<password> --site-name="<site name>" -y
ddev launch
```

`ddev restart` picks up the `.ddev/config.yaml` the template ships, which
replaces the one `ddev config` wrote: the
[Cucumber Project](https://www.drupal.org/project/cucumber_project) README
gives its PHP, Node.js and MariaDB versions. The site is at
`https://<directory>.ddev.site`.

### On an existing DDEV project

Add the distribution to a Drupal project of your own, then install its profile:

```shell
ddev composer require webship/cucumber:~12.0
ddev drush site:install cucumber --account-name=webmaster --account-pass=<password> --site-name="<site name>" -y
```

The root `composer.json` has to relax the stability first, as described under
Requirements — otherwise Composer refuses the non-stable dependencies.

The installer asks which user roles, recipes and demo to add. The
defaults install the Admin role and all three recipes, with no demo.
To answer in a browser instead, run `ddev launch` and follow the installer.

### Without DDEV

The same two paths work with a Composer, PHP and database stack of your own:

```shell
composer create-project drupal/cucumber_project:~12.0 my-site --no-interaction
cd my-site
bin/drush site:install cucumber --account-name=webmaster --account-pass=<password> --site-name="<site name>" -y
```

Drush lives at `bin/drush`, not `vendor/bin/drush`: the profile sets the
Composer `bin-dir` to `bin/`.


## Usage

The site asks everybody to sign in: a visitor who is not signed in is
sent to `/user/login`, and lands on a dashboard after signing in.

Log in and create a "Feature" media item at `media/add/feature`: paste
or upload a Gherkin script and file it in a feature directory. The
front page is the default dashboard; features are listed at `features`.
A feature goes through the automated testing workflow: To Do, In
Progress, Implemented and Published, with Draft as the way back.

The Admin role and the optional user roles write features and take the
steps of the workflow that fit their work. The theme of the site, front
and back, is [UIkit Admin](https://www.drupal.org/project/uikit_admin):
its navigation shows every signed-in person the Features, Products,
Components and Projects links the role may follow, and a Log out link.


## Testing

A [webship-js](https://www.npmjs.com/package/webship-js) suite (Playwright
and Cucumber-js) lives in `tests/`. See `tests/README.md`.

### Testing users

`scripts/add-testing-users.sh` adds the users of `scripts/cucumber.users.yml`
to a Cucumber site, one for each user role of the site: Authenticated user (no
role), Developer, Tester, Analyst, Coordinator, Designer, Product Owner and
Administrator (the Admin role). The optional roles are the ones the installer
adds when they are chosen in its User Roles step. No password is kept in the
repository: each user takes the password in its environment variable,
`CUCUMBER_<USER>_PASS` (`CUCUMBER_TESTER_PASS`, `CUCUMBER_PRODUCT_OWNER_PASS`,
...), or a random one made for the run and printed once at the end, the way CI
makes the passwords of its test accounts.
Run it from the `scripts` folder of the profile, inside DDEV:

```shell
ddev exec 'cd web/profiles/contrib/cucumber/scripts && CUCUMBER_TESTER_PASS="<password>" bash add-testing-users.sh'
```

`bash add-testing-users.sh --help` lists every variable.

## Sponsor

This project is free and open source. If it helps your team, please [sponsor Webship](https://webship.co/sponsor). Sponsorship keeps the Webship projects working with every new Drupal release.
