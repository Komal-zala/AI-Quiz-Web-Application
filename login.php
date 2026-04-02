<?php
// Include your existing configuration (must start session and set up $conn)
include "config.php";

// Process login – DO NOT MODIFY THIS LOGIC
$error = '';
if (isset($_POST['login'])) {
    $email = $_POST['email'];
    $password = $_POST['password'];

    // ADMIN LOGIN
    if ($email == "admin" && $password == "123") {
        $_SESSION['admin'] = true;
        header("Location: admin/dashboard.php");
        exit;
    }

    // USER LOGIN
    $q = mysqli_query($conn, "SELECT * FROM users WHERE email='$email'");
    $user = mysqli_fetch_assoc($q);

    if ($user && password_verify($password, $user['password'])) {
        $_SESSION['user'] = $user;
        header("Location: user/dashboard.php");
        exit;
    } else {
        $error = "Invalid Login!";
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CodeIn Quiz · warm login</title>
    <!-- Google Font for a friendly, modern look -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Quicksand', sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(145deg, #fbe9d2 0%, #f8d5b0 50%, #f5c6a0 100%);
            /* warm peachy gradient */
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1rem;
            position: relative;
            overflow-x: hidden;
        }

        /* soft doodle-like background elements (quiz themed) */
        body::before {
            content: "❓";
            font-size: 16vw;
            position: absolute;
            top: 5%;
            left: -2%;
            opacity: 0.07;
            transform: rotate(15deg);
            color: #b45f3a;
            pointer-events: none;
        }

        body::after {
            content: "💡";
            font-size: 14vw;
            position: absolute;
            bottom: 2%;
            right: 0;
            opacity: 0.06;
            transform: rotate(-10deg);
            color: #aa4e2c;
            pointer-events: none;
        }

        .login-card {
            background: rgba(255, 250, 240, 0.85);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            border-radius: 48px 24px 48px 24px;
            box-shadow: 0 30px 50px rgba(180, 90, 40, 0.25),
                        0 10px 25px rgba(240, 160, 100, 0.3),
                        inset 0 0 0 1px rgba(255, 245, 225, 0.7);
            width: 100%;
            max-width: 460px;
            padding: 2.8rem 2.2rem;
            transition: all 0.3s ease;
            border: 1px solid #ffe7cf;
        }

        .login-card:hover {
            box-shadow: 0 40px 60px rgba(160, 80, 30, 0.3);
            transform: translateY(-4px);
        }

        .quiz-welcome {
            display: flex;
            align-items: center;
            gap: 0.6rem;
            margin-bottom: 2rem;
        }

        .quiz-welcome h2 {
            font-size: 2.3rem;
            font-weight: 700;
            color: #7b3f1f;
            letter-spacing: -0.5px;
            text-shadow: 2px 2px 0 #fde9d0;
        }

        .quiz-icon {
            font-size: 2.7rem;
            filter: drop-shadow(2px 4px 4px rgba(190, 110, 50, 0.3));
        }

        .sub-head {
            font-size: 1.1rem;
            font-weight: 500;
            color: #aa623b;
            margin-bottom: 2rem;
            border-left: 6px solid #f7b379;
            padding-left: 1rem;
            background: linear-gradient(to right, #fff1e0, transparent);
            border-radius: 0 20px 20px 0;
        }

        .input-group {
            margin-bottom: 1.8rem;
            position: relative;
        }

        .input-group label {
            display: block;
            font-weight: 600;
            font-size: 1rem;
            color: #8b4e27;
            margin-bottom: 0.4rem;
            letter-spacing: 0.3px;
        }

        .input-wrapper {
            display: flex;
            align-items: center;
            background: white;
            border-radius: 60px;
            border: 2px solid #fad2b0;
            transition: all 0.2s;
            padding: 0.1rem 0.1rem 0.1rem 1.2rem;
            box-shadow: inset 0 2px 5px rgba(250, 180, 120, 0.2);
        }

        .input-wrapper:focus-within {
            border-color: #e09660;
            box-shadow: 0 0 0 5px rgba(240, 150, 70, 0.2), inset 0 1px 6px #ffe1c6;
        }

        .input-icon {
            font-size: 1.4rem;
            margin-right: 0.4rem;
            opacity: 0.7;
            color: #b56f3a;
        }

        .input-wrapper input {
            width: 100%;
            padding: 1rem 1.2rem 1rem 0.2rem;
            border: none;
            background: transparent;
            font-size: 1.1rem;
            font-weight: 500;
            color: #3f2c1c;
            outline: none;
        }

        .input-wrapper input::placeholder {
            color: #dbb594;
            font-weight: 400;
            font-size: 0.95rem;
        }

        /* admin hint with warmth */
        .info-hint {
            display: flex;
            align-items: center;
            gap: 0.6rem;
            background: #fbead4;
            border-radius: 50px;
            padding: 0.7rem 1.2rem;
            margin: 1.2rem 0 1.8rem;
            border: 1px dashed #e2b68b;
            color: #88583a;
            font-size: 0.9rem;
            font-weight: 500;
        }

        .info-hint span {
            font-size: 1.5rem;
        }

        .btn-login {
            background: #f09d5b;
            background: linear-gradient(115deg, #f09d5b, #ed8b4a);
            border: none;
            border-radius: 60px;
            padding: 1.1rem 1.8rem;
            width: 100%;
            font-size: 1.5rem;
            font-weight: 700;
            color: #fef7e9;
            text-shadow: 1px 2px 2px #a15323;
            box-shadow: 0 15px 25px -8px #d47c41, 0 4px 8px #f3b78b inset, 0 -2px 5px #b15d28 inset;
            cursor: pointer;
            transition: 0.15s;
            letter-spacing: 0.5px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.6rem;
        }

        .btn-login:hover {
            background: #fcac6c;
            background: linear-gradient(115deg, #fcac6c, #f39654);
            box-shadow: 0 20px 30px -6px #c66e33, 0 2px 10px #fad6b3 inset;
            transform: scale(1.02);
            color: white;
        }

        .btn-login:active {
            transform: scale(0.98);
            box-shadow: 0 5px 12px #b1622c;
        }

        .error-message {
            background: #ffe1cf;
            border-radius: 60px;
            padding: 0.9rem 1.5rem;
            margin-top: 1.8rem;
            text-align: center;
            font-weight: 600;
            color: #ba3f1c;
            border-left: 6px solid #d34f27;
            box-shadow: 0 5px 12px #f5c2a2;
            font-size: 1.05rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        /* extra quiz sparkle */
        .emoji-decoration {
            display: flex;
            justify-content: center;
            gap: 0.8rem;
            margin-top: 1.5rem;
            font-size: 1.3rem;
            opacity: 0.6;
        }

        /* small friendly footer */
        .footer-note {
            text-align: center;
            margin-top: 2rem;
            color: #ad6d43;
            font-size: 0.9rem;
            font-weight: 500;
            opacity: 0.8;
        }

        .footer-note a {
            color: #9d542b;
            font-weight: 700;
            text-decoration: none;
            border-bottom: 2px dotted #fbc19c;
        }

        .footer-note a:hover {
            border-bottom: 2px solid #ac5f2e;
        }
    </style>
</head>
<body>
    <div class="login-card">
        <div class="quiz-welcome">
            <span class="quiz-icon">🧩</span>
            <h2>Quiz Login</h2>
        </div>
        <div class="sub-head">
            ⚡ CodeIn · warm up your brain
        </div>

        <form method="post">
            <!-- Email / Admin field -->
            <div class="input-group">
                <label>👤 Email or "admin"</label>
                <div class="input-wrapper">
                    <span class="input-icon">📧</span>
                    <input type="text" name="email" placeholder="your@email.com / admin" value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>">
                </div>
            </div>

            <!-- Password field -->
            <div class="input-group">
                <label>🔐 Password</label>
                <div class="input-wrapper">
                    <span class="input-icon">🔑</span>
                    <input type="password" name="password" placeholder="••••••••">
                </div>
            </div>

           

            <!-- Login button with quiz emoji -->
            <button type="submit" name="login" class="btn-login">
                <span>🎯</span> Login & start quiz <span>✨</span>
            </button>

            <!-- Display error message if any (preserved from PHP) -->
            <?php if (!empty($error)): ?>
                <div class="error-message">
                    <span>⚠️</span> <?php echo $error; ?>
                </div>
            <?php endif; ?>
        </form>

        <!-- subtle decorative emojis, just for aesthetic -->
        <div class="emoji-decoration">
            <span>📚</span> <span>🧠</span> <span>🏆</span> <span>❓</span> <span>💭</span>
        </div>

        <div class="footer-note">
            ✨ new here? <a href="register.php">create account</a> · or ask your quiz master
        </div>
    </div>

    <!-- optional: very light extra warmth (no functionality changes) -->
</body>
</html>