<p align="center">
  <img src="assets/banner.svg" alt="LIVESTOCK: Smart Livestock Health Monitoring System" width="100%">
</p>

<p align="center"><b>Listen to your herd before it’s too late.</b></p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/Domain-IoT%20%7C%20AgriTech-2E7D32?style=for-the-badge" alt="IoT and AgriTech">
  <img src="https://img.shields.io/badge/Status-Prototype-F59E0B?style=for-the-badge" alt="Prototype">
</p>

<p align="center">🏆 <b>Presented at IIT Madras</b> during the NAFs Uzhavu Hackathon</p>

<p align="center">
  <a href="#-about-the-project">About</a> •
  <a href="#-how-livestock-works">How It Works</a> •
  <a href="#-system-architecture">Architecture</a> •
  <a href="#-key-features">Features</a> •
  <a href="#-technology-stack">Tech Stack</a> •
  <a href="#-recognition--presentation--iit-madras">Recognition</a> •
  <a href="#-future-enhancements">Roadmap</a>
</p>

---

## 📖 About the Project

**LIVESTOCK** is a smart health monitoring system for **goats and cows** that brings hardware and software together:

- 🪖 A **wearable, helmet-like device** that collects health information from the animal.
- 📱 A **prototype mobile app**, built with Flutter and Dart, that shows each animal’s health information and raises alarms for severe conditions.

It is designed for farmers and livestock business owners.

> [!IMPORTANT]
> LIVESTOCK is a **prototype**. It is a monitoring aid, not a medical or veterinary diagnostic tool. Please consult a qualified veterinarian about any health concern.

## ❗ The Problem We Address

| Challenge | Impact on the farmer |
|---|---|
| Checking animals one by one | Takes time and effort, especially with larger herds |
| Health changes are easy to miss | Problems may be noticed late |
| No single view of animal health | Hard to decide which animal needs attention first |

## 💡 Our Smart Solution

| 🩺 Sense | 📡 Send | 📊 See | 🚨 Act |
|:---:|:---:|:---:|:---:|
| The wearable collects health data | Data goes to the mobile app | The farmer views each animal’s information | Alarms flag animals needing urgent attention |

## ⚙️ How LIVESTOCK Works

1. **Wear:** the device is fitted on a goat or cow.
2. **Collect:** its monitoring components gather health parameters.
3. **Transmit:** the collected data is sent to the application.
4. **Display:** the app presents the information for each animal.
5. **Alert:** a severe health condition triggers an alarm notification.
6. **Respond:** the farmer checks the animal and takes appropriate action.

## 🏗 System Architecture

```mermaid
flowchart TB
    A["🐐 Goat / 🐄 Cow"]
    subgraph HW["🪖 Hardware layer"]
        B["Wearable helmet device"]
        C["Health monitoring sensors"]
        D["Health data collection"]
        B --> C --> D
    end
    E(["📡 Data transmission"])
    subgraph SW["📱 Flutter mobile application"]
        F["Health information display"]
        G{"Severe health condition?"}
        H["🚨 Alarm notification"]
        F --> G
        G -- Yes --> H
    end
    I["👨‍🌾 Farmer"]
    A --> B
    D --> E --> F
    F -- "Views information" --> I
    H -- "Alerts" --> I
    I -. "Attends to animal" .-> A
```

The **hardware** stays with the animal and gathers data. The **software** turns that data into something the farmer can read and act on. Data transmission is the bridge between them.

> The diagram shows the logical flow. It does not specify where severe conditions are evaluated (device, app or elsewhere).

## 🔄 Application Workflow

```mermaid
flowchart TD
    S(["Start"]) --> A["Wearable collects health data"]
    A --> B["Data is transmitted to the app"]
    B --> C["Flutter app receives and displays it"]
    C --> D["Health condition is monitored"]
    D --> E{"Severe condition detected?"}
    E -- No --> A
    E -- Yes --> F["🚨 Alert is generated"]
    F --> G["Farmer receives notification"]
    G --> H["Farmer takes appropriate action"]
    H --> A
```

## 🌾 How It Helps Farmers

```mermaid
flowchart LR
    A["🚶 Traditional<br/>manual checking"] --> B["🪖 Smart wearable<br/>monitoring"]
    B --> C["📱 Health information<br/>on mobile"]
    C --> D["🚨 Severe condition<br/>alerts"]
    D --> E["🏃 Faster farmer<br/>response"]
    E --> F["✅ Easier livestock<br/>management"]
    classDef old fill:#fde2e2,stroke:#c0392b,color:#1f1f1f
    classDef smart fill:#e0f2fe,stroke:#0369a1,color:#1f1f1f
    classDef good fill:#dcfce7,stroke:#15803d,color:#1f1f1f
    class A old
    class B,C,D smart
    class E,F good
```

## ✨ Key Features

| Feature | Description |
|---|---|
| 🐄 Individual monitoring | View health conditions for each goat or cow |
| 📋 Health information | Access the data collected by the wearable |
| 🚨 Severe condition alarms | Get notified when an animal is in a severe condition |
| 🎯 Attention identification | See which animals may need immediate care |
| 🔗 Hardware-software integration | Connects an on-animal device with a mobile app |

## 🔧 Hardware Overview

The hardware is a **helmet-like wearable** designed for goats and cows.

| Monitored parameter | Why it matters |
|---|---|
| 🌡 Body temperature | Fever or a sharp drop can signal serious illness that needs quick attention |
| 💓 Blood pressure | Abnormal values can point to circulatory stress, shock or dehydration |
| 🩸 Blood sugar | Unusual levels can indicate metabolic disorders that may weaken the animal |
| ❤️ Heart rate *(proposed)* | A very fast or slow heartbeat can be a sign of pain, stress or illness |
| 🌬 Respiration rate *(proposed)* | Laboured or rapid breathing may indicate heat stress or respiratory trouble |
| 🏃 Activity level *(proposed)* | Unusual stillness or restlessness is often an early sign that something is wrong |

<!-- Add a photo of the device here: ![Wearable device](assets/device.jpg) -->

## 💻 Software Technologies

The prototype app uses **Flutter** for the cross-platform mobile interface and **Dart** for application development.

<!-- Add real app screenshots here, e.g. assets/dashboard.png and assets/alert.png -->

## 🧰 Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Mobile application framework |
| Dart | Application programming language |

## 🏆 Recognition & Presentation – IIT Madras

> ### 🎓 Presented at IIT Madras
> **NAFs Uzhavu Hackathon**: LIVESTOCK was showcased in front of scientists.

| Highlight | Details |
|---|---|
| 📍 Venue | IIT Madras |
| 🧑‍💻 Event | NAFs Uzhavu Hackathon |
| 🔬 Audience | Scientists |
| 🐄 Showcased | Smart livestock health monitoring concept |
| 🌱 Focus | Combining technology and agriculture to address real-world livestock management challenges |

<!-- Add event photos, then remove these comment markers:
<p align="center">
  <img src="assets/iitm-presentation.jpg" alt="Presenting LIVESTOCK at IIT Madras" width="48%">
  <img src="assets/iitm-team.jpg" alt="At the NAFs Uzhavu Hackathon" width="48%">
</p>
-->

## 🌍 Benefits and Real-World Applications

**Benefits**
- More convenient health monitoring
- Potential health issues can be noticed earlier
- Quicker response to severe conditions
- Less manual effort across multiple animals

**Possible applications**
- Small and family-run goat or cattle farms
- Dairy and livestock businesses
- Agricultural research and smart-farming demonstrations

## 🚀 Future Enhancements

> These are **proposed** ideas, not existing features.

- [ ] ☁️ Cloud-based health data storage
- [ ] 📈 Historical health reports
- [ ] 🐐 A single dashboard for many animals
- [ ] 🧠 Improved health analytics
- [ ] ➕ Additional monitoring parameters

## 📌 Project Status

🟡 **Prototype.** The concept combines a wearable monitoring device with a Flutter application. It has room for further testing and development before real-world deployment.

## 🏁 Conclusion

LIVESTOCK shows how wearable hardware and mobile software can work together to make animal care simpler. By bringing health information and severe-condition alarms to the farmer’s phone, it aims to support quicker decisions and easier herd management.

---

<p align="center">🐄 <b>LIVESTOCK</b>: smarter monitoring, quicker care 🐐</p>
