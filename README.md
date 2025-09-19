# Cafe23 Payroll Management System

A Ruby on Rails application for **Cafe23**, a coffee shop franchise that needs to manage **employees, stores, shifts, jobs, assignments, and payroll** across multiple locations.
This project is based on the **Cafe23 Narrative** and expanded requirements for **Phase 3** of development.

---

## 🚀 Features

### For Administrators
- Manage stores (add/edit locations).
- Manage employees and assignments.
- Generate payroll reports:
  - By **employee**: total hours and pay for a given date range.
  - By **store**: payroll breakdown of all employees during a period.
- Assign employees to stores and pay grades.

### For Managers
- Create and manage shifts for employees at their store.
- Record jobs worked once shifts are completed.
- Generate payroll reports for their store (date range only).

### For Employees
- View upcoming shifts (2 weeks ahead).
- Clock in/out for shifts (with actual start/end time recorded).
- View personal payroll history.

---

## 📖 Core Models & Rules

### Shifts
- Belongs to an assignment (linking employee and store).
- Validations:
  - End time must follow start time.
  - Only created for **current assignments**.
  - New shifts default to 3 hours if no end time is given.
- Status enum: `pending`, `started`, `finished`.
- Deletion allowed **only when pending**.
- Scopes:
  - `pending`, `started`, `finished`
  - `chronological`, `past`, `upcoming`
  - `by_store`, `by_employee`
  - `for_next_days(x)`, `for_past_days(x)`
  - `for_employee(emp)`, `for_store(store)`
  - `completed`, `incomplete`
- Methods:
  - `duration` → calculates hours worked (rounded to 15 min using [time_date_helpers](https://github.com/profh/time_date_helpers)).
  - `report_complete?` → true if at least one job is recorded.

### Jobs
- Have a name.
- Cannot be destroyed if already worked in any shift.
- Scopes: `active`, `inactive`, `alphabetical`.
- Methods: `make_active`, `make_inactive`.

### ShiftJobs
- Join model between Shifts and Jobs.
- Only valid for **finished** shifts and **active** jobs.
- Scope: `alphabetical` by job name.

### PayGrades & PayGradeRates
- PayGrade:
  - Unique `level` (case-insensitive).
  - Cannot be destroyed.
  - Methods: `make_active`, `make_inactive`, `current_rate`.
- PayGradeRate:
  - `rate` must be numeric > 0.
  - Restricted to active pay grades.
  - Scopes: `current`, `chronological`, `for_pay_grade`, `for_date`.

### Employees
- Required fields: name, SSN, DOB, phone, username, password.
- Secure password management:
  - Virtual attrs: `password`, `password_confirmation`.
  - Min length: 4 chars.
  - Unique case-insensitive usernames.
- Authentication methods:
  - Instance: `authenticate(password)`
  - Class: `authenticate(username, password)`
- Can only be deleted if they have never worked a shift. If so, pending shifts and current assignment are also deleted.
- Payment helpers:
  - `current_pay_grade`
  - `current_pay_rate`
  - `pay_grade_on(date)`
  - `pay_rate_on(date)`

### Assignments
- Link employees to stores and pay grades.
- Require valid foreign keys.
- Scope: `for_pay_grade(pg)`.
- `terminate` → ends assignment today and removes pending shifts.

### Stores
- Track name, address, phone.
- Cannot be destroyed.
- Must not be associated with Monty Python.

---

## 🧪 Testing
- 100% unit test coverage for all models.
- Integration tests (Cucumber) will be provided separately.
- Run test suite:
```bash
bundle exec rspec
