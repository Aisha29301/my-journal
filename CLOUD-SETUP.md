# Turn on private online sync (one-time, about 10 minutes)

Without this, the journal works exactly as before (folder + browser storage). With it, each person signs in and their
pages sync to **their own private account**. The database rules in `supabase-setup.sql` make it impossible for one
account to read another's pages or photos.

## 1. Create a free Supabase project
1. Go to https://supabase.com and sign in (GitHub login is fine). Click **New project**.
2. Name it `my-journal`, choose a database password (save it somewhere safe), pick the nearest region, **Create**.

## 2. Create the private tables and photo storage
1. In the project, open **SQL Editor → New query**.
2. Paste everything from `supabase-setup.sql` and click **Run**. It should say "Success".

## 3. Tell Supabase your website address
1. Open **Authentication → URL Configuration**.
2. **Site URL**: `https://Aisha29301.github.io/my-journal/`
3. Under **Redirect URLs** add the same address, then **Save**.
4. Leave **Authentication → Providers → Email → Confirm email** switched **on**.

## 4. Copy two values into the app
1. Open **Project Settings → API**.
2. Copy **Project URL** and the **anon / public** key. (Never use the `service_role` key anywhere.)
3. In `index.html`, find this line and paste the values between the quotes:

   `const CLOUD_URL='',CLOUD_KEY='';`

   The anon key is meant to be public. Privacy comes from the rules in step 2.

## 5. Upload and use
Upload `index.html` to GitHub (Add file → Upload files → Commit changes). Open the site, go to **Import & backup →
Account & sync**, click **Create account**, confirm the email, then **Sign in**. Existing pages on that device upload
automatically; other devices get them after signing in.
