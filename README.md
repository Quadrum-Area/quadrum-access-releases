# Quadrum Access: release-uri

Aplicația macOS Quadrum Access: o aplicație în bara de meniu peste VPN-ul UniFi Endpoint, cu acces rapid la
aplicațiile interne Quadrum. Codul sursă e privat. Aici sunt doar versiunile publicate.

## Instalare

1. Descarcă `Quadrum-Access-X.Y.Z.zip` din [ultimul release](../../releases/latest) și deschide arhiva.
2. Mută **Quadrum Access** în folderul **Applications**.
3. Deschide aplicația. La prima deschidere macOS o blochează, pentru că nu e notarizată: mergi în
   **System Settings → Privacy & Security** și apasă **Open Anyway**, apoi **Open**.
4. Aplicația apare în bara de meniu. Dacă VPN-ul UniFi Endpoint lipsește, aplicația îți arată pașii de instalare.

Necesită macOS 15 sau mai nou (Apple Silicon sau Intel).

## Actualizări

Aplicația verifică singură actualizările (la pornire și la 6 ore). Le descarcă, verifică semnătura și apoi îți oferă
**Repornește și actualizează**. Fișierul `latest.json` din fiecare release e manifestul semnat, citit de aplicație.
