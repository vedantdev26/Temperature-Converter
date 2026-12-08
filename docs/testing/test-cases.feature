Feature: Temperature Converter — enhancements regression (COD-2, COD-10..COD-16)

  # NOTE: These scenarios are written as a manual + automation-ready runbook.
  # Execution status: NOT RUN.

  Background:
    Given the Temperature Converter app is opened

  # COD-2 — TC-ENH-001
  Scenario Outline: Validate numeric input and show friendly inline errors
    When I enter "<input>" into the temperature input
    And I attempt to convert
    Then I should see an inline validation message "<message>"
    And the result should not show an invalid number

    Examples:
      | input     | message                                     |
      |           | Please enter a temperature value            |
      | abc       | Please enter a valid number                 |
      | 12..3     | Please enter a valid number                 |
      | 1e309     | Please enter a reasonable temperature value |
      | -         | Please enter a valid number                 |

  Scenario: Accept valid numbers with leading/trailing spaces
    When I enter "  32  " into the temperature input
    And I select From unit "Fahrenheit"
    And I select To unit "Celsius"
    And I convert
    Then I should see the result "0" in Celsius

  # COD-10 — TC-ENH-002
  Scenario: Convert using explicit From and To unit selectors
    When I enter "100" into the temperature input
    And I select From unit "Celsius"
    And I select To unit "Fahrenheit"
    And I convert
    Then I should see the result "212" in Fahrenheit

  Scenario: Result formatting includes unit suffix
    When I enter "0" into the temperature input
    And I select From unit "Celsius"
    And I select To unit "Kelvin"
    And I convert
    Then the result should include the unit "K"

  # COD-11 — TC-ENH-003
  Scenario Outline: Enforce absolute zero constraints
    When I enter "<value>" into the temperature input
    And I select From unit "<from>"
    And I select To unit "Kelvin"
    And I convert
    Then I should see an absolute-zero validation message

    Examples:
      | value     | from       |
      | -274      | Celsius    |
      | -460      | Fahrenheit |
      | -1        | Kelvin     |

  Scenario: Convert boundary at absolute zero (Celsius to Kelvin)
    When I enter "-273.15" into the temperature input
    And I select From unit "Celsius"
    And I select To unit "Kelvin"
    And I convert
    Then I should see the result "0" in Kelvin

  # COD-12 — TC-ENH-004
  Scenario: Inputs have accessible labels
    Then the temperature input should have an associated label
    And the From unit control should have an accessible name
    And the To unit control should have an accessible name

  Scenario: Result announcements use aria-live
    When I enter "10" into the temperature input
    And I select From unit "Celsius"
    And I select To unit "Fahrenheit"
    And I convert
    Then the result region should announce updates via aria-live

  # COD-13 — TC-ENH-005
  Scenario: Swap units swaps From and To
    Given I select From unit "Celsius"
    And I select To unit "Fahrenheit"
    When I click Swap
    Then From unit should be "Fahrenheit"
    And To unit should be "Celsius"

  Scenario: Reset clears inputs and result
    Given I enter "123" into the temperature input
    And I convert
    When I click Reset
    Then the temperature input should be empty
    And the result should be empty or placeholder

  # COD-14 — TC-ENH-006
  Scenario: Conversion functions are testable independently
    # Manual/Dev-facing acceptance check:
    # Verify conversion logic extracted to pure functions and covered by unit tests.
    Then the repository should contain unit tests for conversion functions

  # COD-15 — TC-ENH-007
  Scenario: CI runs lint/format/test
    # Manual/DevOps-facing acceptance check:
    Then the repository should have a CI workflow that runs lint/format/test

  # COD-16 — TC-ENH-008
  Scenario: README documents usage and formulas
    Then the README should include usage instructions
    And the README should include conversion formulas
