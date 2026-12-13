Feature: The reports of the site have nothing to say about Cucumber
  As a site administrator
  I want the status report and the log free of the errors of the distribution
  So that a real problem is not hidden among them

  Background:
    Given I am a logged in user with the "Webmaster" user

  # The status report says "Unsupported release" for any project of the site
  # that drupal.org no longer supports, a contributed module included. Only the
  # row of Cucumber in the available updates report is about the profile.
  Scenario: The profile carries no version of its own
    When I navigate to "/admin/reports/status"
    Then I should not see "11.0.x-dev"
     And I should not see "HTTPS must be enabled for Composer downloads"
    When I navigate to "/admin/reports/updates"
    Then I should not see "11.0.x-dev"
     And the element "tr:has(.project-update__status--not-supported):has(a[href$='/project/cucumber'])" should not be displayed

  Scenario: No module of the past administration theme is installed
    When I navigate to "/admin/appearance"
    Then the default theme should be "UIkit Admin"
     And I should not see "Gin" in the ".system-themes-list-installed" element
     And the "gin_login" module should not be installed
     And the "gin_toolbar" module should not be installed

  Scenario: Anonymous Redirect is installed
    Then the "anonymous_redirect" module should be installed
