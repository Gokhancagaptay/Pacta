import {getApps, initializeApp} from "firebase-admin/app";
import {Auth, getAuth} from "firebase-admin/auth";
import {getFirestore} from "firebase-admin/firestore";
import {Messaging, getMessaging} from "firebase-admin/messaging";
import {setGlobalOptions} from "firebase-functions/v2";

// firebase-admin modüler API (14 ve sonrası ad alanlı admin.* yazımını
// kaldırdı).
if (getApps().length === 0) {
  initializeApp();
}

// Maliyet güvencesi: bir fonksiyon aynı anda en fazla 10 örnekle çalışır.
// Hata ya da kötüye kullanımda harcamanın üst sınırını düşürür.
setGlobalOptions({maxInstances: 10});

export const db = getFirestore();

/**
 * @return {Auth} Firebase Authentication yönetimi.
 */
export function auth(): Auth {
  return getAuth();
}

/**
 * @return {Messaging} Firebase Cloud Messaging.
 */
export function messaging(): Messaging {
  return getMessaging();
}
// Fonksiyonlar veritabanıyla (nam5, ABD) aynı bölgede: her okuma/yazma
// okyanus aşırı gidip gelmez.
export const REGION = "us-central1";
