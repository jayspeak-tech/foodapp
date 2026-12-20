# Project Blueprint

## Overview

The application is a Flutter food app with onboarding, signup, home, food details,
category browsing, and bottom navigation screens.

## Implemented Features

- Material 3 application theme.
- Signup screen as the initial route.
- Onboarding, signup, home, detail, food detail, category, and bottom navigation
  pages.

## Current Change

- Repair the signup flow in `lib/pages/auth/signup.dart`.
- Wire the sign-up button to `_signUp`.
- Use `Supabase.instance.client.auth.signUp`.
- Validate input before signup and guard context use after async work.
