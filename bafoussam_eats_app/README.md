# Bafoussam Eats

Application mobile Flutter pour un restaurant/livraison a Bafoussam.

## Lancer sur le navigateur et le telephone

Depuis le dossier `bafoussam_eats_app`, lance :

```powershell
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080
```

Ensuite ouvre cette adresse :

```text
http://192.168.118.41:8080
```

Pour ouvrir l'application sur ton telephone, le telephone et l'ordinateur doivent etre connectes au meme reseau Wi-Fi. Si la page ne s'ouvre pas, autorise le port `8080` dans le pare-feu Windows.

## OTP et Firebase

Le projet utilise actuellement un service OTP local pour visualiser le parcours sans backend. Entre n'importe quel numero, puis un code a 6 chiffres pour acceder au menu.

Pour activer Firebase reel plus tard :

1. Ajoute `android/app/google-services.json`.
2. Execute `flutterfire configure` pour generer `lib/firebase_options.dart`.
3. Remplace le service OTP local par une implementation Firebase Auth.
