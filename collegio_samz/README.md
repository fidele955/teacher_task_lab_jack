# Collegio SAMZ

Flutter student management app with a PHP/MySQL REST API.

## Run with XAMPP

1. Copy the `collegio_samz` project folder into XAMPP's `htdocs` directory. The API should then be reachable at:
   `http://localhost/collegio_samz/backend/api`. In this workspace, the project is nested at
   `htdocs/collegio_santo_amz/collegio_samz`, so the API URL is
   `http://localhost/collegio_santo_amz/collegio_samz/backend/api`.
2. In XAMPP, start **Apache** and **MySQL**.
3. Open phpMyAdmin, import `backend/database/collegio_samz.sql`, and confirm the `collegio_samz_db` database was created.
4. If your MySQL credentials differ from the XAMPP defaults, update `backend/config/database.php`.
5. Run the Flutter app:

   ```powershell
   flutter pub get
   flutter run
   ```

The app uses the API by default. Android emulators use `10.0.2.2` to reach the development computer; web, Windows, and iOS simulators use `localhost`. To override the API address:

```powershell
flutter run --dart-define=API_BASE_URL=http://YOUR_SERVER/collegio_samz/backend/api
```

For a physical phone, replace `YOUR_SERVER` with the computer's LAN IP address and connect both devices to the same network. Allow Apache through the computer's firewall if needed. Do not expose the development server publicly; configure HTTPS and authentication before production use.

If the project folder is named differently under `htdocs`, adjust the base URL or pass the correct `API_BASE_URL`.

## Notes

- The sign-in screen is currently a UI demonstration and does not authenticate against the administrators table.
- The database credentials and server URL are local development defaults. Change them for your environment.
