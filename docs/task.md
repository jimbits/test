# Task: Hybrid Auth System & Onboarding Flow

## Core Objective
Build a dual-purpose (Sign-In/Sign-Up) authentication form using Firebase Auth, shadcn/ui, and Tailwind CSS. Implement a branching post-auth logic based on user status.

## 1. Technical Stack & Styles
- **Framework:** Firebase Auth SDK, shadcn/ui, Tailwind CSS.
- **Color Palette:** Primary/Accents: `blue-600`.
- **Validation:** Zod + Superforms.
- **Routing:** - Existing User -> `/dashboard`
  - New User -> `/onboarding`

## 2. Architecture: Triple-Method Authentication
Implement these three specific flows:
1. **Federated:** Google OAuth 2.0 via `signInWithPopup`.
2. **Username/Password:** `EmailAuthProvider` with Argon2id-level security (handled by Firebase).
3. **Passwordless:** - Primary: Passkeys (WebAuthn).
   - Fallback: Email Magic Links via `sendSignInLinkToEmail`.

## 3. Component Specification: Dual-Purpose Form
- **UI Logic:** Use a single form for both Login and Registration. 
- **User Detection:** On email blur, check if user exists via `fetchSignInMethodsForEmail` (or handle gracefully during submission).
- **Styling Requirements:**
  - Card-based layout (`shadcn/card`).
  - Inputs must use `focus-visible:ring-blue-600`.
  - Buttons must use `bg-blue-600 hover:bg-blue-700`.
  - Use `shadcn/tabs` to toggle between **Password** and **Passwordless/Passkey** modes.



## 4. Workflow Logic
- **Step 1:** User authenticates via any of the 3 methods.
- **Step 2:** Check `UserCredential.additionalUserInfo.isNewUser`.
- **Step 3 (Branching):**
  - **IF `isNewUser === true`**: Redirect to `/onboarding`.
  - **IF `isNewUser === false`**: Redirect to `/dashboard`.

## 5. Security Guardrails
- Enable **PKCE** for OAuth flows.
- Implement **Account Linking** to prevent duplicate accounts across different methods.
- Apply **Rate Limiting** via Firebase Security Rules.

## Before starting the task

1. Give me a list of unresolved questions to answer.
1. Make the questions extremly consise.
1. Sacrifice grammar for the sake of concision.