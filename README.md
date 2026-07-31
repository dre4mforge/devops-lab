# 🚀 Local DevOps Internship Dashboard & Portal

> 🎈 **Açıklama:** Bu proje tamamen **eğlence, öğrenme ve staj günlüklerimi düzenli tutma** amacıyla geliştirilmiştir! Staj defterimi Word dosyalarında tutmak yerine; *"Neden kendi yerel Kubernetes kümem üzerinde çalışan interaktif bir portal yapmıyorum ki?"* fikriyle ortaya çıkmıştır. 😄

![Docker](https://img.shields.io/badge/Docker-Alpine-2496ED?style=flat-square&logo=docker&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-K3s-326CE5?style=flat-square&logo=kubernetes&logoColor=white)
![Nginx](https://img.shields.io/badge/Nginx-009639?style=flat-square&logo=nginx&logoColor=white)
![Prometheus](https://img.shields.io/badge/Prometheus-E6522C?style=flat-square&logo=prometheus&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-F46800?style=flat-square&logo=grafana&logoColor=white)

---

## 📌 Proje Amacı ve Hikayesi

Staj boyunca gün gün yapılan işleri, alınan notları ve komutları Word dosyası yerine yerel bir web portalında depolamak istedim. Portalı geliştirmekle kalmayıp, stajda öğrendiğim **konteynerleştirme, K8s orkestrasyonu ve izleme (monitoring)** pratiklerini doğrudan bu portal üzerinde uyguladım.



---

## 🛠️ Neler Kullandık? (Tech & Stack)

### **Ön Yüz & Portal Özellikleri:**
* **HTML5 / CSS3 (Neo-brutalism Tasarım):** Özel temalandırma, canlı İstanbul saati, Ümraniye anlık hava durumu widget'ı[cite: 2].
* **JS Kitaplıkları:** Zengin metin editörü (Quill.js), bildirimler (SweetAlert2), dinamik arka plan canvas animasyonları[cite: 2].
* **Veri Yönetimi:** Staj raporları için yerel JSON yedekleme / geri yükleme desteği ve PDF CV görüntüleyici[cite: 2].

### **DevOps & Altyapı:**
* **Containerization:** `nginx:alpine` tabanlı hafif Docker imajı (`staj-portal:v2`)[cite: 1, 5].
* **Kubernetes (K3s):**
  * `staj-portal-deployment` (2 Replicas, Liveness/Readiness Probes)[cite: 5]
  * `staj-portal-service` (ClusterIP)[cite: 5]
  * PersistentVolumeClaim (`staj-db-pvc`)[cite: 5]
* **Ingress Routing:** `portal.local`, `grafana.local`, `prometheus.local` domain yönlendirmeleri[cite: 3].
* **Gözlemlenebilirlik (Monitoring Stack):**
  * Dedicated `monitoring` namespace yapılandırması[cite: 3, 4].
  * Metrics izleme için `kube-state-metrics` deployment & ClusterRole[cite: 4].
  * `prometheus-deployment` ve `grafana` entegrasyonu[cite: 4].

---
