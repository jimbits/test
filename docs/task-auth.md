# Authentication Flow Plan

This document outlines the plan for the authentication flow of the application.

## Authentication Methods

### 1. Username/Password

-   **UI:** A simple form with email and password fields.
-   **Logic:**
    -   On form submission, call the appropriate Firebase Authentication method (`createUserWithEmailAndPassword` for new users, `signInWithEmailAndPassword` for existing users).
    -   Use `fetchSignInMethodsForEmail` to check if a user already exists with the given email address to determine whether to sign them in or sign them up.

### 2. OAuth Providers (Google, GitHub, etc.)

-   **UI:** Buttons for each provider.
-   **Logic:**
    -   When a provider button is clicked, call `signInWithPopup` with the corresponding provider object.
    -   Firebase handles the OAuth flow.

### 3. Passkeys (WebAuthn) - Future Implementation

-   **Setup:**
    -   Enable the Identity Platform API in the Firebase project.
    -   Configure the OAuth consent screen in the Google Cloud Console.
    -   No specific client-side keys are needed, as Firebase handles the WebAuthn API interactions.
-   **MVP:** For the MVP, we will focus on username/password and provider authentication.

### 4. Email Link / OTP - Future Implementation

-   **Logic:** Use `sendSignInLinkToEmail` for passwordless email link authentication. For OTP, a third-party service like Twilio would be required.

## Suggested User Flow

1.  **Initial State:** The user is presented with a login/signup form.
2.  **User Input:** The user can choose to:
    -   Enter their email and password.
    -   Click on an OAuth provider button.
3.  **Authentication:** The application authenticates the user with Firebase using the chosen method.
4.  **Redirection:**
    -   **New User:** If the user is new, they are redirected to the `/onboarding` page.
    -   **Existing User:** If the user already exists, they are redirected to the `/dashboard`.

## Account Linking

To prevent duplicate accounts, we will enable account linking in the Firebase project settings. This will automatically link accounts that use the same email address, regardless of the authentication method.
