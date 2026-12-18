# Shop Project

Django shop application using MySQL and Django 5.2.

## Requirements

- Python 3.11
- MySQL Server
- Git (to clone or share the project)

## Run on Windows

Clone the repository, then run these commands in PowerShell from the project folder:

```powershell
py -3.11 -m venv venv
.\venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
```

Create the database in MySQL if it does not already exist:

```sql
CREATE DATABASE shop_db CHARACTER SET utf8mb4;
```

Set the environment variables in the same PowerShell window before running Django. Generate a fresh development secret key and enter your own MySQL password:

```powershell
$env:DJANGO_SECRET_KEY = (python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())")
$env:DJANGO_DEBUG = "True"
$env:DJANGO_ALLOWED_HOSTS = "127.0.0.1,localhost"
$env:DB_NAME = "shop_db"
$env:DB_USER = "root"
$env:DB_PASSWORD = "your-local-mysql-password"
$env:DB_HOST = "127.0.0.1"
$env:DB_PORT = "3306"
```

`DJANGO_SECRET_KEY` is required. `DJANGO_DEBUG` defaults to `False`; the database name, user, host, and port default to `shop_db`, `root`, `127.0.0.1`, and `3306`. The database password defaults to an empty string. Do not commit real secrets or credentials.

Apply migrations and start the development server:

```powershell
python manage.py migrate
python manage.py runserver
```

Open <http://127.0.0.1:8000/> in your browser. To create an admin account, run `python manage.py createsuperuser`.

The checked-in `media/` directory contains project images and is intentionally not ignored. Do not add private user uploads or production data to Git.

## Current feature scope

- Products with variants use each active `ProductVariant`'s stock quantity.
- Products without variants use an `Inventory` record when one exists. Existing products without an inventory record are treated as legacy, untracked stock so they remain available; no stock quantities are invented or migrated. Create an inventory record in Django admin to start tracking a non-variant product.
- Checkout validates recipient name, Vietnamese phone number, address, and payment method. COD and manual bank transfer are available; MoMo/VNPay payment gateways are not integrated.
- Shipping is 30,000 VND for orders below 500,000 VND and free for orders from 500,000 VND.
- Coupons are validated and applied during checkout (including minimum order, usage limits, and product/category restrictions).
- Inventory records are for non-variant products; manage variant quantities in the product/variant admin.

## Push to GitHub

Create an empty repository on GitHub, then run these commands from the project folder (replace the URL with your repository URL):

```powershell
git init
git add .
git status
git commit -m "Initial project"
git branch -M main
git remote add origin https://github.com/<account>/<repository>.git
git push -u origin main
```

Check `git status` before committing. The virtual environment is excluded by `.gitignore`; each developer installs dependencies from `requirements.txt`.

## Important security note

Set `DJANGO_DEBUG=False` and configure a strong `DJANGO_SECRET_KEY`, `DJANGO_ALLOWED_HOSTS`, and database credentials through environment variables before deployment. If a real password or secret was previously committed or shared, rotate it at its source; moving it to an environment variable does not invalidate the old value. Back up the database and `media/` directory before making schema or data changes.
