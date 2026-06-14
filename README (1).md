# Tourism Recommendation System 🌍

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Django](https://img.shields.io/badge/Django-092E20?style=for-the-badge&logo=django&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![scikit-learn](https://img.shields.io/badge/scikit--learn-F7931E?style=for-the-badge&logo=scikit-learn&logoColor=white)

**MCA Final Year Project** — A web-based tourism recommendation system that suggests destinations to users based on their preferences using Decision Tree Classification and Collaborative Filtering algorithms.

---

## ✨ Features

- 🔐 **Multi-role Authentication** — Admin, User, Expert, Travel Agency
- 🤖 **AI Recommendation Engine** — Decision Tree + Collaborative Filtering
- 📍 **Place Management** — Add places with photos, videos, location coordinates
- ⭐ **Rating System** — Users rate visited places
- 📦 **Booking System** — Book trips with travel agencies
- 💰 **Budget Management** — Travel agencies manage trip budgets
- 📊 **Admin Dashboard** — Full control panel for managing all entities
- 🗺️ **Expert System** — Local experts manage destination information

---

## 🤖 Recommendation Algorithm

### 1. Decision Tree Classifier
```python
from sklearn.tree import DecisionTreeClassifier

clf = DecisionTreeClassifier()
clf.fit(X, Y)
recommendation = clf.predict(user_input)
```
Categorizes destinations based on user preference features.

### 2. Collaborative Filtering (Euclidean Distance)
```python
from scipy import spatial

# Find similar users based on their ratings
distance = spatial.distance.euclidean(user_ratings, other_user_ratings)
# Recommend places rated highly by similar users
```
Finds users with similar rating patterns and recommends places they rated highly.

---

## 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| Python | Core language |
| Django | Web framework |
| MySQL | Database |
| scikit-learn | Decision Tree ML algorithm |
| scipy | Euclidean distance calculation |
| Bootstrap | Frontend styling |
| HTML/CSS/JS | Frontend templates |

---

## 📁 Project Structure

```
TurismRecomendation/
├── Recomendation/
│   ├── models.py      ← Database models
│   ├── views.py       ← Business logic
│   ├── urls.py        ← URL routing
│   ├── rec.py         ← Recommendation algorithms
│   └── migrations/    ← Database migrations
├── templates/
│   ├── Admin/         ← Admin panel templates
│   ├── User/          ← User templates
│   ├── Expert/        ← Expert templates
│   └── TA/            ← Travel Agency templates
├── static/            ← CSS, JS, images
└── manage.py          ← Django entry point
```

---

## 📊 Database Models

```
login       → Authentication (Admin/User/Expert/TA)
user        → User profiles
expert      → Local tourism experts
place       → Tourist destinations (with lat/lng)
category    → Place categories
rating      → User ratings for places
travel_agency → Tourism companies
budget      → Trip packages and pricing
booking     → Trip bookings
trip        → Confirmed trips
complaint   → User complaints system
```

---

## ⚙️ Setup Instructions

### Prerequisites
- Python 3.8+
- MySQL 8.0+
- pip

### Installation

```bash
# Clone the repository
git clone https://github.com/Afrafayas/tourism-recommendation-system.git
cd tourism-recommendation-system

# Install dependencies
pip install -r requirements.txt

# Setup MySQL database
mysql -u root -p
CREATE DATABASE recomendation;

# Configure database in settings.py
# Update DATABASES with your MySQL credentials

# Run migrations
python manage.py migrate

# Start the server
python manage.py runserver
```

Open browser → `http://localhost:8000`

---

## 📦 Requirements

```
Django==4.0
pymysql
scikit-learn
scipy
Pillow
```

---

## 👩‍💻 Author

**Afra N K**
- MCA Graduate — APJ Abdul Kalam Technological University (2023)
- GitHub: [@Afrafayas](https://github.com/Afrafayas)
- Portfolio: [afrafayas.github.io](https://afrafayas.github.io)

---

## 📄 License

This project was developed as an MCA Final Year Project (2023).
