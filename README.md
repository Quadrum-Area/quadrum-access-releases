# Quadrum Access: release-uri

Aplicația macOS Quadrum Access: o aplicație în bara de meniu peste VPN-ul UniFi Endpoint, cu acces rapid la
aplicațiile interne Quadrum. Codul sursă e privat. Aici sunt doar versiunile publicate.

## Instalare

Deschide Terminal și rulează:

```
curl -fsSL https://raw.githubusercontent.com/Quadrum-Area/quadrum-access-releases/main/install.sh | bash
```

Scriptul (`install.sh`) descarcă ultima versiune, verifică arhiva față de `latest.json` și semnătura de cod, pune
**Quadrum Access** în **Applications** și îl deschide. Instalat așa, macOS nu mai cere „Open Anyway”.

Din browser: descarcă `Quadrum-Access-X.Y.Z.zip` din [ultimul release](../../releases/latest) și mută aplicația în
**Applications**. Aplicația nu e încă notarizată, deci la prima deschidere trebuie să mergi în
**System Settings → Privacy & Security** și să apeși **Open Anyway**, apoi **Open**.

Aplicația apare în bara de meniu. Dacă VPN-ul UniFi Endpoint lipsește, aplicația îți arată pașii de instalare.

Necesită macOS 15 sau mai nou (Apple Silicon sau Intel).

## Actualizări

Aplicația verifică singură actualizările (la pornire și la 6 ore). Le descarcă, verifică semnătura și apoi îți oferă
**Repornește și actualizează**. Fișierul `latest.json` din fiecare release e manifestul semnat, citit de aplicație.