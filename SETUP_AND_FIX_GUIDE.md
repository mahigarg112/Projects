# BabyLearnswing - Login & Registration Setup Guide

## 🔧 Issues Fixed

### ✅ Issue 1: Double Password Hashing Bug
**Problem**: Password was being hashed twice, causing login to fail
- RegisterFrame was hashing the password before passing to UserDAO
- UserDAO was hashing it again
- Result: Stored hash ≠ login verification hash

**Fixed**: Removed explicit hash in RegisterFrame.java - UserDAO now handles hashing alone

### ✅ Issue 2: Database Schema Missing 'admin' Role  
**Problem**: Database role ENUM only supported `('parent','child')` but code referenced 'admin'
**Fixed**: Updated schema_swing.sql to include 'admin' role: `ENUM('parent','child','admin')`

### ✅ Issue 3: No Admin Registration Feature
**Problem**: No way to create the first admin account
**Fixed**: Added "Create First Admin Account" button in admin login dialog

---

## 📋 Setup Instructions

### Step 1: Reset Database
You **MUST** recreate the database with the updated schema that includes the 'admin' role.

1. Open **MySQL Workbench**
2. Run the updated schema file:
   ```sql
   -- Copy all contents from: database/schema_swing.sql
   -- Paste and execute in MySQL Workbench
   ```
   Or run via terminal:
   ```bash
   mysql -u root -p < database\schema_swing.sql
   ```

### Step 2: Start the Application

Run your application (via RUN.bat or IDE)

---

## 🚀 User Flows

### **Flow A: Admin Setup (First Time)**

1. Click **"👑 Admin Portal Login"** button on login screen
2. You'll see the admin login dialog with TWO options:
   - **"Login as Admin"** - For existing admin accounts
   - **"Create First Admin Account"** - For initial setup

3. To create first admin:
   - Enter desired username (e.g., "admin")
   - Enter password
   - Click **"Create First Admin Account"**
   - You'll see: ✓ Admin account created! Login now.
   - Now login with these credentials

### **Flow B: Parent Registration & Login**

1. On login screen, click **"✨ New Here? Create Account"**
2. Fill in:
   - **Username** (unique)
   - **Email Address**
   - **Password**
3. Click **"Create Account Now ✨"**
4. Back at login screen, enter username & password
5. Should successfully login to WelcomeSliderPanel

### **Flow C: Admin Login (After Setup)**

1. Click **"👑 Admin Portal Login"**
2. Enter admin username & password
3. Click **"Login as Admin"** or press Enter
4. Should see AdminFrame dashboard

---

## 🧪 Testing Checklist

- [ ] Database recreated with 'admin' role support
- [ ] App starts without errors
- [ ] First admin account can be created via dialog
- [ ] Admin can login to AdminFrame
- [ ] Parent account can be registered
- [ ] Parent can login (no "invalid" error)
- [ ] Child profiles work after parent login
- [ ] All games accessible

---

## 📝 Key Changes Made

| File | Change |
|------|--------|
| `RegisterFrame.java` | Removed `PasswordUtil.hash()` call - let UserDAO handle it |
| `UserDAO.java` | Added `registerAdmin()` method for admin account creation |
| `LoginFrame.java` | Enhanced admin dialog with registration option |
| `schema_swing.sql` | Updated role ENUM to include 'admin' |

---

## ⚠️ Troubleshooting

**Problem**: "Invalid username or password" keeps appearing
- **Solution**: Ensure database was recreated (Step 1) with updated schema
- All old accounts will be gone - create new accounts

**Problem**: Admin portal button doesn't work
- **Solution**: Rebuild project in IDE (Maven/Gradle clean build)

**Problem**: Can't create parent account
- **Solution**: Verify email field is not null (update schema to allow NULL)

---

## 💡 How It Works Now

```
Parent Registration:
  - User fills form (username, email, password)
  - RegisterFrame calls: userDAO.register(u, plainPassword, e)
  - UserDAO hashes once and inserts as role='parent'
  ✓ Password is hashed ONCE

Parent Login:
  - User enters credentials
  - LoginFrame calls: userDAO.login(u, plainPassword)
  - UserDAO hashes plainPassword and compares to stored hash
  ✓ Passwords match → Login successful

Admin Registration:
  - User clicks "Create First Admin Account"
  - LoginFrame calls: userDAO.registerAdmin(u, plainPassword)
  - UserDAO hashes once and inserts as role='admin'
  ✓ Admin account created

Admin Login:
  - Admin enters credentials
  - Same login() method, checks if role='admin'
  ✓ Admin directed to AdminFrame
```
