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

## 6. Optional: "Continue with Google"
The Google button appears in the sign-in window automatically once Google is switched on in Supabase. Until then only email and password show.

1. Go to https://console.cloud.google.com and create a project (or pick one).
2. **APIs & Services → OAuth consent screen**: choose **External**, fill in the app name (`My Journal`) and your email, then save. (Under Audience, click **Publish app** so anyone can sign in, not only test users.)
3. **APIs & Services → Credentials → Create credentials → OAuth client ID**:
   - Application type: **Web application**
   - **Authorized JavaScript origins:** `https://Aisha29301.github.io`
   - **Authorized redirect URIs:** `https://qhidiprpchboccwoxkxf.supabase.co/auth/v1/callback`
   - Click **Create** and copy the **Client ID** and **Client secret**.
4. In Supabase: **Authentication → Sign In / Providers → Google**. Switch it on, paste the Client ID and Client secret, and **Save**.
5. Refresh the website. **Continue with Google** now shows in the sign-in window.

Keep the Client secret only inside Supabase. Never put it in `index.html`.
