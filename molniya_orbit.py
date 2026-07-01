import numpy as np
import matplotlib.pyplot as plt
from matplotlib.patches import Circle
from mpl_toolkits.mplot3d import Axes3D

class MolniyaOrbit:
    """
    کلاس برای شبیه‌سازی مدار ماهواره‌ای بیضی‌گون (گل شکل)
    
    پارامترهای مولنیا:
    - Semi-major axis (a): ~26,600 km
    - Eccentricity (e): ~0.74
    - Inclination (i): ~63.4°
    - Argument of perigee (ω): 270°
    """
    
    def __init__(self, a, e, i, omega, Omega, nu_0=0):
        """
        پارامترهای مدار
        
        a: محور نیمه‌بزرگ (km)
        e: خروج از مرکز (0-1)
        i: میل مداری (درجه)
        omega: argument of perigee (درجه)
        Omega: longitude of ascending node (درجه)
        nu_0: true anomaly اولیه (درجه)
        """
        self.a = a
        self.e = e
        self.i = np.radians(i)
        self.omega = np.radians(omega)
        self.Omega = np.radians(Omega)
        self.nu_0 = np.radians(nu_0)
        
        # ثابت‌های فیزیکی
        self.GM = 398600.4418  # مقدار ثابت زمین (km³/s²)
        self.R_earth = 6371  # شعاع زمین (km)
        
    def get_radius(self, nu):
        """محاسبه فاصله ماهواره از مرکز زمین"""
        return self.a * (1 - self.e**2) / (1 + self.e * np.cos(nu))
    
    def generate_orbit(self, num_points=1000):
        """تولید نقاط مدار"""
        # کد شبیه‌سازی...
        pass

# برنامه اصلی
if __name__ == "__main__":
    a = float(input("محور نیمه‌بزرگ (km) [26600]: ") or "26600")
    e = float(input("خروج از مرکز (0-1) [0.74]: ") or "0.74")
    i = float(input("میل مداری (degrees) [63.4]: ") or "63.4")
    
    orbit = MolniyaOrbit(a, e, i, 270, 0)
