<div align="center">
  <h3>🇬🇧 English | 🇹🇷 Türkçe</h3>
  <p>You can switch between languages by clicking the links above.</p>
  <p>Yukarıdaki bağlantılara tıklayarak diller arasında geçiş yapabilirsiniz.</p>
</div>

<div align="center">
  <a href="#english">🇬🇧 English</a> | <a href="#türkçe">🇹🇷 Türkçe</a>
</div>

---

<a name="english"></a>
# Aircraft Pitch Control System with LQI & Gain Scheduling

This repository contains the simulation and control architecture for an Aircraft Pitch Control System. Developed as a capstone project during an R&D internship at the TEI Control Systems Directorate, this project focuses on robust flight control under severe disturbance conditions using **Linear Quadratic Integrator (LQI)** and **Gain Scheduling** methodologies.

## 🚀 Project Overview

The primary goal of this project is to regulate the pitch angle of an aircraft, ensuring zero steady-state error and smooth transient responses during mode transitions. The system dynamically switches between a "Normal Mode" and an "Aggressive/Combat Mode" based on the error magnitude.

## 📊 Simulation Results

The success of the Gain Scheduling approach is heavily demonstrated through simulation outputs, comparing static controllers against the dynamic Stateflow-based FSM controller.

### 1. Controller Comparison (Transient Response)
A comparison between different control strategies (Aggressive LQI, Normal LQI, and standard PID). It demonstrates how the Aggressive mode reaches the reference pitch rapidly, while the Normal mode acts smoother but slower.
![Controller Comparison Plot](Pictures/ScopePrintToFigure.png)

### 2. Final Gain Scheduling Response (Robust & Bumpless)
The ultimate output of the Gain Scheduling LQI architecture. Despite the mode transitions and external wind gust disturbances (introduced at t=5s), the system maintains a flawless, bumpless lock on the reference pitch with strictly zero steady-state error.
![Final System Response](Pictures/ScopePrintToFigurea.png)

## 🏗️ System Architecture & Block Diagrams

The project involves multiple control strategies tested on the same aircraft plant model. Below are the key architectures developed in Simulink:

### 1. Gain Scheduling Architecture (The Final Solution)
The optimal solution utilizing a dynamic controller that adapts to the error signal via Stateflow.
![Gain Scheduling Architecture](Pictures/gain_scheduling_architecture.png)

### 2. Stateflow Finite State Machine (FSM)
The supervisory logic that dictates the mode transitions. It monitors the absolute error |e| and switches between Normal and Aggressive modes using hysteresis bands to prevent chattering.
![Stateflow FSM](Pictures/stateflow_fsm.png)

### 3. Controller Internals
* **Dynamic LQI Controller:** Shows the dynamic matrix multiplication for $\overrightarrow{\mathrm{K}}_x$ and the stabilized $\mathrm{K}_i$ gain to ensure bumpless transfer.
![LQI Dynamic Gain Internals](Pictures/lqi_dynamic_gain_internals.png)
* **Static LQI Controller (Aggressive/Normal Baseline):**
![LQI Static Gain Internals](Pictures/normal_and_agressive.png)

### 4. Baseline Controllers (For Comparison)
* **PIDF Controller:**
![PIDF Controller](Pictures/PIDF.png)
* **PID Controller:**
![PID Controller](Pictures/pid_controller.png)
* **Static Normal Gain LQI:**
![Normal Gain LQI](Pictures/normal_schematic.png)
* **Static Aggressive Gain LQI:**
![Aggressive Gain LQI](Pictures/aggressive_gain_lqi_2.png)

### 5. Aircraft Plant Model & Disturbances
* **State-Space Plant Model:** The internal dynamics of the aircraft pitch response.
![Aircraft Plant State-Space](Pictures/aircraft_plant_statespace.png)
* **Disturbance Rejection Parameters:** Configured to simulate severe wind gusts affecting the aircraft plant.
![Disturbance Parameters](Pictures/disturbance_parameters.png)

## 🛠️ Problem Solving Highlights
* **Eliminating Chattering:** Implemented hysteresis bands and rate limiters on the error signal before feeding it to the Stateflow logic.
* **Bumpless Transfer & Steady-State Error:** To prevent the aircraft from losing pitch stability when returning to Normal Mode, the Integral gain ($\mathrm{K}_i$) was synchronized across both states. This ensured a "bumpless transfer" and strictly maintained a zero steady-state error.

## 👤 Author
**Ayberk Tuncel**  
Electrical and Electronics Engineering | Ege University

---

<a name="türkçe"></a>
# LQI ve Kazanç Zamanlaması (Gain Scheduling) ile Uçak Yunuslama (Pitch) Kontrol Sistemi

Bu depo, bir uçak yunuslama (pitch) açısı kontrol sisteminin simülasyonunu ve kontrol mimarisini içermektedir. TEI Kontrol Sistemleri Müdürlüğü'ndeki yaz R&D stajı kapsamında bitirme projesi olarak geliştirilen bu sistem, bozucu etkilere karşı **Lineer Kuadratik İntegratör (LQI)** ve **Kazanç Zamanlaması (Gain Scheduling)** yöntemleri kullanılarak dayanıklı bir uçuş kontrolü sağlamaya odaklanmaktadır.

## 🚀 Proje Özeti

Sistem, anlık hata büyüklüğüne göre "Normal Mod" ve "Agresif/Savaş Modu" arasında dinamik olarak geçiş yaparak uçağın yunuslama açısını referans değerde tutar ve sıfır kalıcı hal hatası (steady-state error) sağlar.

## 📊 Simülasyon Sonuçları

Kazanç Zamanlaması yaklaşımının başarısı, statik kontrolcülerle kıyaslandığı simülasyon grafikleriyle net bir şekilde ortaya konmuştur.

### 1. Kontrolcü Kıyaslaması (Geçici Hal Yanıtı)
Agresif LQI, Normal LQI ve standart PID kontrolcülerin kıyaslaması. Agresif modun referans açıya ne kadar hızlı oturduğu, normal modun ise daha yavaş ama sarsıntısız çalıştığı görülmektedir.
![Kontrolcü Kıyaslama Grafiği](Pictures/ScopePrintToFigure.png)

### 2. Nihai Gain Scheduling Yanıtı (Pürüzsüz & Darbesiz Geçiş)
Kazanç zamanlamalı (Gain Scheduling) LQI mimarisinin nihai çıktısı. Mod değişimlerine ve dışarıdan gelen şiddetli rüzgar bozucusuna (t=5s'de uygulanan) rağmen, sistem referans yunuslama açısına sıfır kalıcı hal hatasıyla pürüzsüz ve darbesiz (bumpless) şekilde kilitlenmektedir.
![Nihai Sistem Yanıtı](Pictures/ScopePrintToFigurea.png)

## 🏗️ Sistem Mimarisi ve Blok Şemaları

Proje, aynı uçak fiziksel modeli (plant) üzerinde test edilen birden fazla kontrol stratejisini içerir. Simulink üzerinde geliştirilen temel mimariler aşağıdadır:

### 1. Kazanç Zamanlaması (Gain Scheduling) Mimarisi
Stateflow üzerinden hata sinyaline uyum sağlayan dinamik kontrolcü yapısı (Nihai Çözüm).
![Gain Scheduling Mimarisi](Pictures/gain_scheduling_architecture.png)

### 2. Stateflow Sonlu Durum Makinesi (FSM)
Mod geçişlerini yöneten karar mekanizması. Mutlak hatayı |e| izler ve "chattering" (çırpınma) problemini önlemek için histerezis bantları kullanarak modlar arası geçiş yapar.
![Stateflow FSM](Pictures/stateflow_fsm.png)

### 3. Kontrolcü İç Yapıları
* **Dinamik LQI Kontrolcüsü:** Darbesiz geçiş (bumpless transfer) sağlamak için sabitlenen $\mathrm{K}_i$ kazancını ve $\overrightarrow{\mathrm{K}}_x$ için dinamik matris çarpımını gösterir.
![LQI Dinamik Kazanç İç Yapısı](Pictures/lqi_dynamic_gain_internals.png)
* **Statik LQI Kontrolcüsü (Temel Model):**
![LQI Statik Kazanç İç Yapısı](Pictures/normal_and_agressive.png)

### 4. Kıyaslama İçin Tasarlanan Temel Kontrolcüler
* **PIDF Kontrolcüsü:**
![PIDF Kontrolcüsü](Pictures/PIDF.png)
* **PID Kontrolcüsü:**
![PID Kontrolcüsü](Pictures/pid_controller.png)
* **Statik Normal Kazançlı LQI:**
![Normal Kazanç LQI](Pictures/normal_schematic.png)
* **Statik Agresif Kazançlı LQI:**
![Agresif Kazanç LQI](Pictures/aggressive_gain_lqi_2.png)

### 5. Uçak Fiziksel Modeli (Plant) ve Bozucular
* **Durum-Uzayı (State-Space) Modeli:** Uçağın yunuslama tepkisinin iç dinamikleri.
![Uçak Plant Durum Uzayı](Pictures/aircraft_plant_statespace.png)
* **Bozucu (Disturbance) Parametreleri:** Uçağı etkileyen şiddetli rüzgar darbelerini simüle etmek için kullanılan ayarlar.
![Bozucu Parametreleri](Pictures/disturbance_parameters.png)

## 🛠️ Çözülen Temel Problemler
* **Chattering (Çırpınma) Önleme:** Hata sinyali Stateflow'a girmeden önce histerezis bantları ve sinyal sınırlayıcılar (rate limiter) kullanılarak saniyede onlarca kez gerçekleşen mod değişimleri engellenmiştir.
* **Darbesiz Geçiş (Bumpless Transfer) & Kalıcı Hal Hatası:** Mod değişimlerindeki ani kuvvet kaybını ve irtifa sarsıntılarını önlemek için İntegral kazancı ($\mathrm{K}_i$) her iki modda da eşitlenmiştir. Bu hamle kalıcı hal hatasını tamamen sıfırlamıştır.

## 👤 Geliştirici
**Ayberk Tuncel**  
Elektrik-Elektronik Mühendisliği | Ege Üniversitesi
