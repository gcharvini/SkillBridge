import mysql.connector
import json
import random
import smtplib
from email.mime.text import MIMEText
from email.mime.multipart import MIMEMultipart
from werkzeug.security import generate_password_hash, check_password_hash
from flask import Flask, render_template, request, session, redirect, url_for, jsonify

app = Flask(__name__)
app.secret_key = "skillbridge_secret_key"

# ── Email config ──────────────────────────────────────────────────────────────
MAIL_SENDER   = "ysannidhireddy@gmail.com"
MAIL_PASSWORD = "mege ffaq yywl gqel"

import os

def get_db():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST", "shinkansen.proxy.rlwy.net"),
        user=os.getenv("DB_USER", "root"),
        password=os.getenv("DB_PASSWORD","DEUylqeAgGluediWyDXRjOuADWUANiuW"),
        database=os.getenv("DB_NAME", "railway"),
        port=int(os.getenv("DB_PORT", 11607))
    )


def send_otp_email(to_email, otp):
    msg = MIMEMultipart("alternative")
    msg["Subject"] = "SkillBridge — Your OTP Code"
    msg["From"]    = MAIL_SENDER
    msg["To"]      = to_email
    html = f"""
    <div style="font-family:Arial,sans-serif;background:#0e1520;padding:40px;border-radius:12px;max-width:480px;margin:auto;">
        <h2 style="color:#6e8a3d;margin-bottom:8px;">SkillBridge</h2>
        <p style="color:#8a9bb5;font-size:14px;">Your One-Time Password</p>
        <div style="background:#1a2438;border:1px solid #556b2f;border-radius:10px;padding:28px;text-align:center;margin:24px 0;">
            <span style="font-size:36px;font-weight:700;letter-spacing:12px;color:#ffffff;">{otp}</span>
        </div>
        <p style="color:#8a9bb5;font-size:13px;">This OTP is valid for <strong style="color:#fff;">10 minutes</strong>. Do not share it with anyone.</p>
    </div>
    """
    msg.attach(MIMEText(html, "html"))
    with smtplib.SMTP_SSL("smtp.gmail.com", 465) as server:
        server.login(MAIL_SENDER, MAIL_PASSWORD)
        server.sendmail(MAIL_SENDER, to_email, msg.as_string())

def generate_otp():
    return str(random.randint(100000, 999999))


# ── Helper: compute matched / missing / pct ───────────────────────────────────
def compute_match(user_skills, required_skills):
    user_set = set(s.lower() for s in user_skills)
    matched  = [s for s in required_skills if s.lower() in user_set]
    missing  = [s for s in required_skills if s.lower() not in user_set]
    pct      = int(len(matched) / len(required_skills) * 100) if required_skills else 0
    return matched, missing, pct


# ══════════════════════════════════════════════════════════════════════════════
# AUTH ROUTES  (unchanged)
# ══════════════════════════════════════════════════════════════════════════════

@app.route("/")
def login():
    return render_template("login.html")

@app.route("/signin", methods=["POST"])
def signin():
    email    = request.form.get("email", "").strip().lower()
    password = request.form.get("password", "")
    db = get_db(); cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM users WHERE email = %s", (email,))
    user = cursor.fetchone(); cursor.close(); db.close()
    if not user:
        return render_template("login.html", error="No account found with that email.", tab="signin")
    if not check_password_hash(user["password_hash"], password):
        return render_template("login.html", error="Incorrect password.", tab="signin")
    session["user_id"] = user["user_id"]
    session["name"]    = user["name"]
    session["branch"]  = user["branch"]
    session["email"]   = user["email"]
    if not user["branch"]:
        return redirect(url_for("branch_page"))
    return redirect(url_for("dashboard"))

@app.route("/signup", methods=["GET", "POST"])
def signup():
    if request.method == "GET":
        return render_template("login.html", tab="signup")
    name = request.form.get("name","").strip()
    email = request.form.get("email","").strip().lower()
    password = request.form.get("password","")
    confirm  = request.form.get("confirm_password","")
    if password != confirm:
        return render_template("login.html", error="Passwords do not match.", tab="signup")
    if len(password) < 6:
        return render_template("login.html", error="Password must be at least 6 characters.", tab="signup")
    db = get_db(); cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM users WHERE email = %s", (email,))
    existing = cursor.fetchone(); cursor.close(); db.close()
    if existing:
        return render_template("login.html", error="An account with this email already exists.", tab="signup")
    session["signup_name"]     = name
    session["signup_email"]    = email
    session["signup_password"] = generate_password_hash(password)
    otp = generate_otp()
    session["otp"] = otp; session["otp_purpose"] = "signup"
    try:
        send_otp_email(email, otp)
    except Exception as e:
        return render_template("login.html", error=f"Could not send OTP: {str(e)}", tab="signup")
    return redirect(url_for("verify_otp"))

@app.route("/verify_otp", methods=["GET", "POST"])
def verify_otp():
    purpose = session.get("otp_purpose", "signup")
    email   = session.get("signup_email") or session.get("forgot_email", "")
    if request.method == "GET":
        return render_template("verify_otp.html", email=email, purpose=purpose)
    entered_otp = request.form.get("otp","").strip()
    if entered_otp != session.get("otp"):
        return render_template("verify_otp.html", email=email, purpose=purpose, error="Incorrect OTP. Please try again.")
    if purpose == "signup":
        db = get_db(); cursor = db.cursor()
        cursor.execute("INSERT INTO users (name, email, password_hash, branch) VALUES (%s,%s,%s,%s)",
                       (session["signup_name"], session["signup_email"], session["signup_password"], None))
        db.commit(); user_id = cursor.lastrowid; cursor.close(); db.close()
        session["user_id"] = user_id
        session["name"]    = session.pop("signup_name")
        session["email"]   = session.pop("signup_email")
        session["branch"]  = None
        session.pop("signup_password", None); session.pop("otp", None); session.pop("otp_purpose", None)
        return redirect(url_for("branch_page"))
    elif purpose == "forgot":
        session.pop("otp", None); session.pop("otp_purpose", None)
        return redirect(url_for("reset_password"))

@app.route("/forgot_password", methods=["GET","POST"])
def forgot_password():
    if request.method == "GET":
        return render_template("forgot_password.html")
    email = request.form.get("email","").strip().lower()
    db = get_db(); cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM users WHERE email = %s", (email,))
    user = cursor.fetchone(); cursor.close(); db.close()
    if not user:
        return render_template("forgot_password.html", error="No account found with that email.")
    otp = generate_otp()
    session["otp"] = otp; session["otp_purpose"] = "forgot"; session["forgot_email"] = email
    try:
        send_otp_email(email, otp)
    except Exception as e:
        return render_template("forgot_password.html", error=f"Could not send OTP: {str(e)}")
    return redirect(url_for("verify_otp"))

@app.route("/reset_password", methods=["GET","POST"])
def reset_password():
    if request.method == "GET":
        return render_template("reset_password.html")
    password = request.form.get("password","")
    confirm  = request.form.get("confirm_password","")
    email    = session.get("forgot_email","")
    if password != confirm:
        return render_template("reset_password.html", error="Passwords do not match.")
    if len(password) < 6:
        return render_template("reset_password.html", error="Password must be at least 6 characters.")
    db = get_db(); cursor = db.cursor()
    cursor.execute("UPDATE users SET password_hash=%s WHERE email=%s", (generate_password_hash(password), email))
    db.commit(); cursor.close(); db.close()
    session.pop("forgot_email", None)
    return render_template("login.html", success="Password reset successfully! Please sign in.", tab="signin")


# ══════════════════════════════════════════════════════════════════════════════
# APP ROUTES
# ══════════════════════════════════════════════════════════════════════════════

@app.route("/branch", methods=["GET","POST"])
def branch_page():
    if "user_id" not in session:
        return redirect(url_for("login"))
    if request.method == "GET":
        return render_template("branch.html", name=session.get("name"))
    selected_branch = request.form.get("branch")
    user_id = session.get("user_id")
    if user_id and selected_branch:
        db = get_db(); cursor = db.cursor()
        cursor.execute("UPDATE users SET branch=%s WHERE user_id=%s", (selected_branch, user_id))
        db.commit(); cursor.close(); db.close()
    session["branch"] = selected_branch
    return redirect(url_for("dashboard"))

@app.route("/dashboard")
def dashboard():
    if "user_id" not in session:
        return redirect(url_for("login"))
    return render_template("dashboard.html", name=session.get("name"), branch=session.get("branch"))

@app.route("/logout")
def logout():
    session.clear()
    return redirect(url_for("login"))

@app.route("/explore_roles")
def explore_roles():
    if "user_id" not in session:
        return redirect(url_for("login"))
    try:
        db = get_db(); cursor = db.cursor(dictionary=True)
        cursor.execute("SELECT * FROM role")
        roles = cursor.fetchall()
        roles_data = []
        for role in roles:
            cursor.execute("""
                SELECT skill.skill_name FROM skill
                JOIN role_skill ON skill.skill_id = role_skill.skill_id
                WHERE role_skill.role_id = %s
            """, (role['role_id'],))
            skills = [s['skill_name'] for s in cursor.fetchall()]
            roles_data.append({"role": role['role_name'], "skills": skills})
        cursor.close(); db.close()
        return render_template("explore_roles.html", roles=roles_data)
    except Exception as e:
        return f"ERROR: {str(e)}"


# ══════════════════════════════════════════════════════════════════════════════
# MAPPING  —  role cards first, details on click, "Add to Profile" button
# ══════════════════════════════════════════════════════════════════════════════

@app.route("/mapping", methods=["GET","POST"])
def mapping():
    if "user_id" not in session:
        return redirect(url_for("login"))

    name    = session.get("name","")
    branch  = session.get("branch","")
    user_id = session.get("user_id")

    db = get_db(); cursor = db.cursor(dictionary=True)
    cursor.execute("""
        SELECT skill.skill_name FROM skill
        JOIN branch_skill ON skill.skill_id = branch_skill.skill_id
        WHERE branch_skill.branch = %s
    """, (branch,))
    skills_for_branch = list(dict.fromkeys(s['skill_name'] for s in cursor.fetchall()))

    if request.method == "GET":
        cursor.close(); db.close()
        return render_template("mapping.html",
                               name=name, branch=branch,
                               branch_skills=skills_for_branch,
                               selected_skills=skills_for_branch,
                               recommendations=[])

    # POST — recalculate
    selected_skills = list(dict.fromkeys(request.form.getlist("skills")))
    extra = request.form.get("extra_skill","").strip()
    if extra and extra not in selected_skills:
        selected_skills.append(extra)

    # Which roles has this user already saved?
    cursor.execute("SELECT role_id FROM user_roles WHERE user_id=%s", (user_id,))
    saved_role_ids = {r['role_id'] for r in cursor.fetchall()}

    cursor.execute("SELECT role_id, role_name, job_description FROM role")
    roles = cursor.fetchall()

    recommendations = []
    for role in roles:
        cursor.execute("""
            SELECT skill.skill_id, skill.skill_name FROM skill
            JOIN role_skill ON skill.skill_id = role_skill.skill_id
            WHERE role_skill.role_id = %s
        """, (role['role_id'],))
        req = cursor.fetchall()
        required_skills = [s['skill_name'] for s in req]

        matched, missing, pct = compute_match(selected_skills, required_skills)
        if pct > 0:
            recommendations.append({
                "role_id":  role['role_id'],
                "role":     role['role_name'],
                "jd":       role.get('job_description') or "Job description coming soon.",
                "match":    pct,
                "matched":  matched,
                "missing":  missing,
                "is_saved": role['role_id'] in saved_role_ids,
            })

    cursor.close(); db.close()
    recommendations.sort(key=lambda x: x["match"], reverse=True)

    return render_template("mapping.html",
                           name=name, branch=branch,
                           branch_skills=skills_for_branch,
                           selected_skills=selected_skills,
                           recommendations=recommendations)


# ══════════════════════════════════════════════════════════════════════════════
# ADD / REMOVE ROLE
# ══════════════════════════════════════════════════════════════════════════════

@app.route("/add_role", methods=["POST"])
def add_role():
    if "user_id" not in session:
        return jsonify({"ok": False}), 401

    user_id = session["user_id"]
    role_id = request.form.get("role_id", type=int)
    try:
        selected_skills = json.loads(request.form.get("selected_skills", "[]"))
    except Exception:
        selected_skills = []

    db = get_db(); cursor = db.cursor(dictionary=True)

    cursor.execute("INSERT IGNORE INTO user_roles (user_id, role_id) VALUES (%s,%s)", (user_id, role_id))

    # Fetch required skills for role
    cursor.execute("""
        SELECT skill.skill_id, skill.skill_name FROM skill
        JOIN role_skill ON skill.skill_id = role_skill.skill_id
        WHERE role_skill.role_id = %s
    """, (role_id,))
    required = cursor.fetchall()
    req_map  = {s['skill_name'].lower(): s['skill_id'] for s in required}

    sel_lower = [s.lower() for s in selected_skills]
    for name_l, sid in req_map.items():
        if name_l in sel_lower:
            cursor.execute("INSERT IGNORE INTO user_role_skills (user_id, role_id, skill_id) VALUES (%s,%s,%s)",
                           (user_id, role_id, sid))

    db.commit(); cursor.close(); db.close()
    return jsonify({"ok": True})


@app.route("/remove_role", methods=["POST"])
def remove_role():
    if "user_id" not in session:
        return jsonify({"ok": False}), 401

    user_id = session["user_id"]
    role_id = request.form.get("role_id", type=int)

    db = get_db(); cursor = db.cursor()
    cursor.execute("DELETE FROM user_roles WHERE user_id=%s AND role_id=%s", (user_id, role_id))
    cursor.execute("DELETE FROM user_role_skills WHERE user_id=%s AND role_id=%s", (user_id, role_id))
    db.commit(); cursor.close(); db.close()
    return jsonify({"ok": True})


# ══════════════════════════════════════════════════════════════════════════════
# PROFILE  — now includes saved roles with per-role skill recalculation
# ══════════════════════════════════════════════════════════════════════════════

@app.route("/profile")
def profile():
    if "user_id" not in session:
        return redirect(url_for("login"))

    user_id = session["user_id"]
    db = get_db(); cursor = db.cursor(dictionary=True)

    cursor.execute("SELECT * FROM users WHERE user_id=%s", (user_id,))
    user    = cursor.fetchone()
    created = user["created_at"].strftime("%d %B %Y") if user["created_at"] else "—"

    # Saved roles
    cursor.execute("""
        SELECT r.role_id, r.role_name, r.job_description
        FROM user_roles ur JOIN role r ON r.role_id = ur.role_id
        WHERE ur.user_id = %s ORDER BY ur.added_at DESC
    """, (user_id,))
    saved_raw = cursor.fetchall()

    saved_roles = []
    for sr in saved_raw:
        rid = sr['role_id']
        cursor.execute("""
            SELECT skill.skill_id, skill.skill_name FROM skill
            JOIN role_skill ON skill.skill_id = role_skill.skill_id
            WHERE role_skill.role_id = %s ORDER BY skill.skill_name
        """, (rid,))
        required = cursor.fetchall()

        cursor.execute("""
            SELECT urs.skill_id FROM user_role_skills urs
            WHERE urs.user_id=%s AND urs.role_id=%s
        """, (user_id, rid))
        user_skill_ids = {r['skill_id'] for r in cursor.fetchall()}

        user_skill_names = [s['skill_name'] for s in required if s['skill_id'] in user_skill_ids]
        req_names        = [s['skill_name'] for s in required]
        matched, missing, pct = compute_match(user_skill_names, req_names)

        saved_roles.append({
            "role_id":        rid,
            "role":           sr['role_name'],
            "jd":             sr.get('job_description') or "Job description coming soon.",
            "match":          pct,
            "matched":        matched,
            "missing":        missing,
            "all_skills":     required,           # [{skill_id, skill_name}, ...]
            "user_skill_ids": user_skill_ids,
        })

    cursor.close(); db.close()

    return render_template("profile.html",
                           name=user["name"], email=user["email"],
                           branch=user["branch"] or "—",
                           created_at=created,
                           saved_roles=saved_roles)


@app.route("/profile/role/<int:role_id>/update_skills", methods=["POST"])
def update_role_skills(role_id):
    if "user_id" not in session:
        return redirect(url_for("login"))

    user_id     = session["user_id"]
    checked_ids = set(int(x) for x in request.form.getlist("skill_ids"))

    db = get_db(); cursor = db.cursor(dictionary=True)

    cursor.execute("SELECT skill_id FROM role_skill WHERE role_id=%s", (role_id,))
    valid_ids = {r['skill_id'] for r in cursor.fetchall()}

    cursor.execute("DELETE FROM user_role_skills WHERE user_id=%s AND role_id=%s", (user_id, role_id))
    for sid in checked_ids:
        if sid in valid_ids:
            cursor.execute("INSERT IGNORE INTO user_role_skills (user_id, role_id, skill_id) VALUES (%s,%s,%s)",
                           (user_id, role_id, sid))

    db.commit(); cursor.close(); db.close()
    return redirect(url_for("profile") + f"#role-{role_id}")


@app.route("/profile/change_password", methods=["POST"])
def change_password():
    if "user_id" not in session:
        return redirect(url_for("login"))

    current  = request.form.get("current_password","")
    new_pass = request.form.get("new_password","")
    confirm  = request.form.get("confirm_password","")

    db = get_db(); cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM users WHERE user_id=%s", (session["user_id"],))
    user    = cursor.fetchone()
    created = user["created_at"].strftime("%d %B %Y") if user["created_at"] else "—"

    def err(msg):
        cursor.close(); db.close()
        return render_template("profile.html", name=user["name"], email=user["email"],
                               branch=user["branch"] or "—", created_at=created,
                               saved_roles=[], error=msg, error_section="password")

    if not check_password_hash(user["password_hash"], current):
        return err("Current password is incorrect.")
    if new_pass != confirm:
        return err("New passwords do not match.")
    if len(new_pass) < 6:
        return err("Password must be at least 6 characters.")

    c2 = db.cursor()
    c2.execute("UPDATE users SET password_hash=%s WHERE user_id=%s",
               (generate_password_hash(new_pass), session["user_id"]))
    db.commit(); cursor.close(); c2.close(); db.close()
    return redirect(url_for("profile"))


@app.route("/trends")
def trends():
    if "user_id" not in session:
        return redirect(url_for("login"))
    return render_template("trends.html")

@app.route("/about")
def about():
    if "user_id" not in session:
        return redirect(url_for("login"))
    return render_template("about.html")


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)