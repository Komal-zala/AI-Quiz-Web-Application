<?php
include "config.php";

if (isset($_POST['register'])) {
    $name = $_POST['name'];
    $email = $_POST['email'];
    $pass = password_hash($_POST['password'], PASSWORD_DEFAULT);

    mysqli_query($conn, "INSERT INTO users(name,email,password) 
    VALUES('$name','$email','$pass')");
    header("Location: login.php");
    exit;
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CodeIn · join the warmth</title>
    <!-- same friendly font -->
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
            /* different warm gradient: honeycomb → soft gold */
            background: linear-gradient(145deg, #fff3db 0%, #fee6c5 40%, #fed8aa 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1rem;
            position: relative;
            overflow-x: hidden;
        }

        /* playful quiz doodles (same concept, different hue) */
        body::before {
            content: "✨";
            font-size: 18vw;
            position: absolute;
            top: 2%;
            right: -2%;
            opacity: 0.06;
            transform: rotate(25deg);
            color: #ca9539;
            pointer-events: none;
        }

        body::after {
            content: "📋";
            font-size: 16vw;
            position: absolute;
            bottom: 0;
            left: 0;
            opacity: 0.05;
            transform: rotate(-5deg);
            color: #b37b2e;
            pointer-events: none;
        }

        .register-card {
            background: rgba(255, 252, 240, 0.88);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border-radius: 48px 24px 48px 24px;
            box-shadow: 0 30px 50px rgba(200, 130, 30, 0.25),
                        0 10px 25px rgba(240, 200, 120, 0.3),
                        inset 0 0 0 1px rgba(255, 245, 210, 0.8);
            width: 100%;
            max-width: 460px;
            padding: 2.8rem 2.2rem;
            transition: all 0.3s ease;
            border: 1px solid #ffebc0;
        }

        .register-card:hover {
            box-shadow: 0 40px 60px rgba(170, 110, 30, 0.3);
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
            color: #7b4d26; /* keep deep brown for contrast */
            letter-spacing: -0.5px;
            text-shadow: 2px 2px 0 #fef0d6;
        }

        .quiz-icon {
            font-size: 2.7rem;
            filter: drop-shadow(2px 4px 4px rgba(190, 120, 20, 0.3));
        }

        .sub-head {
            font-size: 1.1rem;
            font-weight: 500;
            color: #a86f2e; /* honey */
            margin-bottom: 2rem;
            border-left: 6px solid #f5c542;
            padding-left: 1rem;
            background: linear-gradient(to right, #fff4e0, transparent);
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
            color: #8b5a2b;
            margin-bottom: 0.4rem;
            letter-spacing: 0.3px;
        }

        .input-wrapper {
            display: flex;
            align-items: center;
            background: white;
            border-radius: 60px;
            border: 2px solid #fbddb0; /* soft honey */
            transition: all 0.2s;
            padding: 0.1rem 0.1rem 0.1rem 1.2rem;
            box-shadow: inset 0 2px 5px rgba(250, 200, 120, 0.2);
        }

        .input-wrapper:focus-within {
            border-color: #f0b345; /* brighter honey */
            box-shadow: 0 0 0 5px rgba(240, 180, 70, 0.2), inset 0 1px 6px #ffeac2;
        }

        .input-icon {
            font-size: 1.4rem;
            margin-right: 0.4rem;
            opacity: 0.7;
            color: #c4812c;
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
            color: #dbb28c;
            font-weight: 400;
            font-size: 0.95rem;
        }

        /* friendly hint specific to registration */
        .info-hint {
            display: flex;
            align-items: center;
            gap: 0.6rem;
            background: #fff2d7;
            border-radius: 50px;
            padding: 0.7rem 1.2rem;
            margin: 1.2rem 0 1.8rem;
            border: 1px dashed #efc48b;
            color: #9c672f;
            font-size: 0.9rem;
            font-weight: 500;
        }

        .info-hint span {
            font-size: 1.5rem;
        }

        .btn-register {
            background: #f5b342;
            background: linear-gradient(115deg, #f5b342, #eda524);
            border: none;
            border-radius: 60px;
            padding: 1.1rem 1.8rem;
            width: 100%;
            font-size: 1.5rem;
            font-weight: 700;
            color: #2d1f0f;
            text-shadow: 0 1px 2px #ffeecc;
            box-shadow: 0 15px 25px -8px #d49c3d, 0 4px 8px #ffdfa5 inset, 0 -2px 5px #b17623 inset;
            cursor: pointer;
            transition: 0.15s;
            letter-spacing: 0.5px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.6rem;
        }

        .btn-register:hover {
            background: #fcc356;
            background: linear-gradient(115deg, #fcc356, #f7b132);
            box-shadow: 0 20px 30px -6px #b87927, 0 2px 10px #ffdfa7 inset;
            transform: scale(1.02);
            color: #1f1308;
        }

        .btn-register:active {
            transform: scale(0.98);
            box-shadow: 0 5px 12px #b36f1f;
        }

        /* no error by default, but we keep a placeholder if needed (original code doesn't output error) */
        .info-message {
            background: #fff1cf;
            border-radius: 60px;
            padding: 0.9rem 1.5rem;
            margin-top: 1.8rem;
            text-align: center;
            font-weight: 600;
            color: #835e2b;
            border-left: 6px solid #f5b342;
            box-shadow: 0 5px 12px #f5dbb2;
            font-size: 1.05rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .emoji-decoration {
            display: flex;
            justify-content: center;
            gap: 0.8rem;
            margin-top: 1.5rem;
            font-size: 1.3rem;
            opacity: 0.6;
        }

        .footer-note {
            text-align: center;
            margin-top: 2rem;
            color: #b2803e;
            font-size: 0.9rem;
            font-weight: 500;
            opacity: 0.8;
        }

        .footer-note a {
            color: #a5681c;
            font-weight: 700;
            text-decoration: none;
            border-bottom: 2px dotted #f5cf94;
        }

        .footer-note a:hover {
            border-bottom: 2px solid #c4872e;
        }
    </style>
</head>
<body>
    <div class="register-card">
        <div class="quiz-welcome">
            <span class="quiz-icon">🍯</span> <!-- honey pot for registration -->
            <h2>Join the hive</h2>
        </div>
        <div class="sub-head">
            ⚡ CodeIn · start your quiz journey
        </div>

        <form method="post">
            <!-- full name field -->
            <div class="input-group">
                <label>🧑‍🎓 Your name</label>
                <div class="input-wrapper">
                    <span class="input-icon">📛</span>
                    <input type="text" name="name" placeholder="e.g., Alex Rivera" value="<?php echo isset($_POST['name']) ? htmlspecialchars($_POST['name']) : ''; ?>" required>
                </div>
            </div>

            <!-- email field -->
            <div class="input-group">
                <label>📧 Email address</label>
                <div class="input-wrapper">
                    <span class="input-icon">📨</span>
                    <input type="email" name="email" placeholder="hello@quizzer.com" value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>" required>
                </div>
            </div>

            <!-- password field -->
            <div class="input-group">
                <label>🔐 Password</label>
                <div class="input-wrapper">
                    <span class="input-icon">🗝️</span>
                    <input type="password" name="password" placeholder="create a strong one" required>
                </div>
            </div>

            <!-- warm encouragement hint -->
            <div class="info-hint">
                <span>✨</span> we'll never share your data · be part of the quiz community
            </div>

            <!-- register button with honey vibes -->
            <button type="submit" name="register" class="btn-register">
                <span>🍯</span> Register <span>🐝</span>
            </button>

            <!-- we can show a success/error message if needed; original code doesn't set any, 
                 but we keep a placeholder for future or for potential redirect info -->
            <!-- (empty but could be used later) -->
        </form>

        <!-- decorative emojis matching the theme -->
        <div class="emoji-decoration">
            <span>📝</span> <span>🧪</span> <span>🏅</span> <span>❓</span> <span>📊</span>
        </div>

        <div class="footer-note">
            🌼 already have an account? <a href="login.php">log in here</a> · happy quizzing
        </div>
    </div>

    <!-- no changes to core php - pure aesthetic enhancement -->
</body>
</html>