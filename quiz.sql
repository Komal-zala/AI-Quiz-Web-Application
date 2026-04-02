-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 23, 2026 at 04:53 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `quiz`
--

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `id` int(11) NOT NULL,
  `name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `name`) VALUES
(6, 'PHP'),
(7, 'c++'),
(8, 'Python'),
(9, 'Java'),
(10, 'AI Basics'),
(11, 'c');

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` int(11) NOT NULL,
  `language_id` int(11) DEFAULT NULL,
  `difficulty` enum('easy','medium','hard') DEFAULT NULL,
  `question` text DEFAULT NULL,
  `option1` varchar(255) DEFAULT NULL,
  `option2` varchar(255) DEFAULT NULL,
  `option3` varchar(255) DEFAULT NULL,
  `option4` varchar(255) DEFAULT NULL,
  `correct_option` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `language_id`, `difficulty`, `question`, `option1`, `option2`, `option3`, `option4`, `correct_option`) VALUES
(21, 6, 'easy', 'PHP stands for?', 'Personal Home Page', 'Private Home Page', 'Pre Hypertext Page', 'Programming Home Page', 1),
(22, 6, 'easy', 'Which symbol is used to start a variable in PHP?', '$', '#', '@', '%', 1),
(23, 6, 'easy', 'Which tag is used to write PHP code?', '<?php ?>', '<php>', '<script>', '<? ?>', 1),
(24, 6, 'easy', 'Which function is used to output text in PHP?', 'echo', 'print_text', 'display', 'write', 1),
(25, 6, 'easy', 'PHP is a ______ language.', 'Server-side', 'Client-side', 'Markup', 'Database', 1),
(26, 6, 'easy', 'Which operator is used for assignment in PHP?', '=', '==', '===', '!=', 1),
(27, 6, 'easy', 'Which file extension is used for PHP files?', '.php', '.html', '.css', '.js', 1),
(28, 6, 'easy', 'Which superglobal is used to collect form data?', '$_POST', '$_FORM', '$_DATA', '$_INPUT', 1),
(29, 6, 'easy', 'Which function checks data type?', 'gettype()', 'datatype()', 'typeof()', 'checktype()', 1),
(30, 6, 'easy', 'PHP code is executed on?', 'Server', 'Browser', 'Client', 'User system', 1),
(31, 6, 'medium', 'Which method sends data securely?', 'POST', 'GET', 'REQUEST', 'SEND', 1),
(32, 6, 'medium', 'Which function is used to connect MySQL using MySQLi?', 'mysqli_connect()', 'mysql_connect()', 'db_connect()', 'connect_db()', 1),
(33, 6, 'medium', 'Which keyword is used to include a file?', 'include', 'require', 'import', 'load', 1),
(34, 6, 'medium', 'Which function is used to start a session?', 'session_start()', 'start_session()', 'begin_session()', 'session_begin()', 1),
(35, 6, 'medium', 'Which operator is used to compare values and data type?', '===', '==', '=', '!=', 1),
(36, 6, 'medium', 'Which array stores form data?', '$_POST', '$_SESSION', '$_COOKIE', '$_FILES', 1),
(37, 6, 'medium', 'Which function encrypts passwords?', 'password_hash()', 'md5()', 'sha1()', 'encrypt()', 1),
(38, 6, 'medium', 'Which statement is used to stop script execution?', 'exit', 'stop', 'end', 'close', 1),
(39, 6, 'medium', 'Which function fetches data from MySQL result?', 'mysqli_fetch_assoc()', 'mysqli_query()', 'mysqli_num_rows()', 'mysqli_fetch()', 1),
(40, 6, 'medium', 'Which loop runs at least once?', 'do-while', 'while', 'for', 'foreach', 1),
(41, 6, 'hard', 'Which PHP feature supports multiple inheritance?', 'Interfaces', 'Classes', 'Traits', 'Objects', 1),
(42, 6, 'hard', 'Which function prevents SQL Injection?', 'Prepared Statements', 'mysqli_query()', 'addslashes()', 'htmlspecialchars()', 1),
(43, 6, 'hard', 'Which magic method runs when object is created?', '__construct()', '__destruct()', '__create()', '__init()', 1),
(44, 6, 'hard', 'Which function converts JSON to array?', 'json_decode()', 'json_encode()', 'decode_json()', 'array_json()', 1),
(45, 6, 'hard', 'Which PHP version introduced null coalescing operator?', 'PHP 7', 'PHP 5', 'PHP 8', 'PHP 6', 1),
(46, 6, 'hard', 'Which operator suppresses errors?', '@', '!', '#', '$', 1),
(47, 6, 'hard', 'Which session storage is server-side?', '$_SESSION', '$_COOKIE', '$_POST', '$_GET', 1),
(48, 6, 'hard', 'Which function sends raw HTTP headers?', 'header()', 'setHeader()', 'http_send()', 'send()', 1),
(49, 6, 'hard', 'Which keyword is used for late static binding?', 'static', 'self', 'parent', 'this', 1),
(50, 6, 'hard', 'Which PHP function handles file upload?', 'move_uploaded_file()', 'upload_file()', 'file_upload()', 'send_file()', 1),
(51, 7, 'easy', 'C++ is an ___ language?', 'Compiled', 'Interpreted', 'Scripting', 'Markup', 1),
(52, 7, 'easy', 'C++ file extension?', '.cpp', '.c', '.java', '.py', 1),
(53, 7, 'easy', 'Which operator is used for assignment?', '=', '==', '!=', '===', 1),
(54, 7, 'easy', 'C++ supports ___ programming?', 'Object-Oriented', 'Functional', 'Both', 'None', 3),
(55, 7, 'easy', 'Which header is needed for cout?', '<iostream>', '<stdio.h>', '<conio.h>', '<stdlib.h>', 1),
(56, 7, 'easy', 'Which namespace is commonly used?', 'std', 'system', 'global', 'none', 1),
(57, 7, 'easy', 'Which symbol starts single-line comment?', '//', '/*', '<!--', '#', 1),
(58, 7, 'easy', 'C++ main function return type?', 'int', 'void', 'float', 'char', 1),
(59, 7, 'easy', 'Which keyword defines a constant?', 'const', 'let', 'final', 'constant', 1),
(60, 7, 'easy', 'Which operator is used for multiplication?', '*', 'x', '%', '/', 1),
(61, 7, 'medium', 'Which keyword creates inheritance?', 'public', 'private', 'protected', 'inherit', 1),
(62, 7, 'medium', 'Which function is used to free memory?', 'delete', 'free', 'remove', 'destroy', 1),
(63, 7, 'medium', 'Which operator checks equality?', '==', '=', '!=', '===', 1),
(64, 7, 'medium', 'C++ array index starts from?', '0', '1', '-1', 'Any', 1),
(65, 7, 'medium', 'Which loop is guaranteed to run at least once?', 'do-while', 'while', 'for', 'foreach', 1),
(66, 7, 'medium', 'Which keyword defines template?', 'template', 'generic', 'type', 'class', 1),
(67, 7, 'medium', 'Which exception handling keyword?', 'try', 'catch', 'throw', 'All', 4),
(68, 7, 'medium', 'Which header is used for file streams?', '<fstream>', '<fstream.h>', '<file>', '<io>', 1),
(69, 7, 'medium', 'Which keyword prevents class inheritance?', 'final', 'sealed', 'abstract', 'static', 1),
(70, 7, 'medium', 'Which operator increments by 1?', '++', '--', '+=', '-=', 1),
(71, 7, 'hard', 'Pointer stores ___?', 'Address', 'Value', 'Type', 'Reference', 1),
(72, 7, 'hard', 'Which operator accesses object members via pointer?', '->', '.', '::', '*', 1),
(73, 7, 'hard', 'Virtual function enables ___?', 'Polymorphism', 'Inheritance', 'Abstraction', 'Encapsulation', 1),
(74, 7, 'hard', 'Which keyword prevents overriding?', 'final', 'virtual', 'override', 'sealed', 1),
(75, 7, 'hard', 'Which operator allocates memory dynamically?', 'new', 'malloc', 'alloc', 'create', 1),
(76, 7, 'hard', 'Which function deletes dynamically allocated memory?', 'delete', 'free', 'remove', 'destroy', 1),
(77, 7, 'hard', 'Which feature allows compile-time binding?', 'Static Polymorphism', 'Dynamic Polymorphism', 'Virtual Function', 'Interface', 1),
(78, 7, 'hard', 'Which keyword defines a pure virtual function?', '=0', 'abstract', 'virtual', 'pure', 1),
(79, 7, 'hard', 'C++ supports multiple inheritance?', 'Yes', 'No', 'Only via Interface', 'Only via abstract class', 1),
(80, 7, 'hard', 'Which operator dereferences pointer?', '*', '&', '->', '.', 1),
(81, 8, 'easy', 'Python is an ___ language?', 'High-level', 'Low-level', 'Assembly', 'Machine', 1),
(82, 8, 'easy', 'Which symbol is used for comments in Python?', '#', '//', '/*', '--', 1),
(83, 8, 'easy', 'Python files have extension?', '.py', '.java', '.cpp', '.js', 1),
(84, 8, 'easy', 'Python is ___ typed language', 'Dynamically', 'Statically', 'Strongly', 'Weakly', 1),
(85, 8, 'easy', 'Which function prints output in Python?', 'print()', 'echo()', 'printf()', 'write()', 1),
(86, 8, 'easy', 'Which operator is used for assignment?', '=', '==', '!=', '===', 1),
(87, 8, 'easy', 'Python is interpreted or compiled?', 'Interpreted', 'Compiled', 'Both', 'None', 1),
(88, 8, 'easy', 'Which keyword defines a function in Python?', 'def', 'func', 'function', 'define', 1),
(89, 8, 'easy', 'Python supports ___ programming?', 'Object-Oriented', 'Functional', 'Both', 'None', 3),
(90, 8, 'easy', 'Python list is defined using?', '[]', '{}', '()', '<>', 1),
(91, 8, 'medium', 'Which keyword is used for inheritance?', 'class', 'super', 'inherit', 'extends', 2),
(92, 8, 'medium', 'Which method initializes object in Python?', '__init__', '__start__', '__create__', '__main__', 1),
(93, 8, 'medium', 'Which function gets user input?', 'input()', 'read()', 'scanf()', 'cin', 1),
(94, 8, 'medium', 'Which keyword handles exceptions?', 'try', 'catch', 'except', 'handle', 3),
(95, 8, 'medium', 'Which module is used for random numbers?', 'random', 'math', 'os', 'sys', 1),
(96, 8, 'medium', 'Python dictionary uses ___ structure?', 'Key-Value', 'List', 'Tuple', 'Set', 1),
(97, 8, 'medium', 'Python supports ___ loop?', 'for', 'while', 'both', 'none', 3),
(98, 8, 'medium', 'Which operator checks equality?', '==', '=', '!=', '===', 1),
(99, 8, 'medium', 'Which statement terminates loop?', 'break', 'continue', 'pass', 'exit', 1),
(100, 8, 'medium', 'Which keyword imports modules?', 'import', 'include', 'require', 'using', 1),
(101, 8, 'hard', 'Python supports multiple inheritance?', 'Yes', 'No', 'Only via Interface', 'Only via abstract class', 1),
(102, 8, 'hard', 'Which function converts string to integer?', 'int()', 'str()', 'float()', 'integer()', 1),
(103, 8, 'hard', 'Which operator is used for exponentiation?', '**', '^', 'pow', 'exp', 1),
(104, 8, 'hard', 'Python supports generator using?', 'yield', 'return', 'next', 'generate', 1),
(105, 8, 'hard', 'Which function reads file line by line?', 'readline()', 'read()', 'readlines()', 'open()', 1),
(106, 8, 'hard', 'Which keyword makes a variable global?', 'global', 'extern', 'public', 'static', 1),
(107, 8, 'hard', 'Which method removes whitespaces?', 'strip()', 'trim()', 'remove()', 'delete()', 1),
(108, 8, 'hard', 'Python lambda function is defined using?', 'lambda', 'def', 'func', 'function', 1),
(109, 8, 'hard', 'Which built-in function sorts a list?', 'sorted()', 'sort()', 'order()', 'arrange()', 1),
(110, 8, 'hard', 'Which module is used for regular expressions?', 're', 'regex', 'pattern', 'expression', 1),
(111, 9, 'easy', 'Java is ___ typed language?', 'Statically', 'Dynamically', 'Both', 'None', 1),
(112, 9, 'easy', 'Java file extension?', '.java', '.class', '.js', '.py', 1),
(113, 9, 'easy', 'Java supports ___ programming?', 'OOP', 'Functional', 'Both', 'None', 3),
(114, 9, 'easy', 'Which method is entry point?', 'main', 'start', 'init', 'run', 1),
(115, 9, 'easy', 'Which keyword inherits a class?', 'extends', 'implements', 'inherits', 'super', 1),
(116, 9, 'easy', 'Which keyword creates constant?', 'final', 'const', 'let', 'static', 1),
(117, 9, 'easy', 'Which operator checks equality?', '==', '!=', '=', '===', 1),
(118, 9, 'easy', 'Which access modifier allows package access?', 'default', 'public', 'private', 'protected', 1),
(119, 9, 'easy', 'Which function prints output?', 'System.out.println()', 'printf()', 'echo()', 'print()', 1),
(120, 9, 'easy', 'Which operator is used for multiplication?', '*', 'x', '%', '/', 1),
(121, 9, 'medium', 'Which keyword defines abstract class?', 'abstract', 'interface', 'class', 'final', 1),
(122, 9, 'medium', 'Which interface implements multiple inheritance?', 'Yes', 'No', 'Only via abstract', 'Only via class', 1),
(123, 9, 'medium', 'Java supports exception handling using?', 'try-catch', 'try-except', 'handle', 'throw', 1),
(124, 9, 'medium', 'Which loop is guaranteed to run at least once?', 'do-while', 'while', 'for', 'foreach', 1),
(125, 9, 'medium', 'Which keyword is used for constants?', 'final', 'const', 'let', 'immutable', 1),
(126, 9, 'medium', 'Which operator increments value by 1?', '++', '--', '+=', '-=', 1),
(127, 9, 'medium', 'Which keyword implements interface?', 'implements', 'extends', 'interface', 'inherit', 1),
(128, 9, 'medium', 'Which class is parent of all classes?', 'Object', 'Parent', 'Base', 'Super', 1),
(129, 9, 'medium', 'Which access modifier allows subclass access?', 'protected', 'public', 'private', 'default', 1),
(130, 9, 'medium', 'Which function converts String to int?', 'Integer.parseInt()', 'int()', 'strtoint()', 'parseInt()', 1),
(131, 9, 'hard', 'Java supports multiple inheritance via?', 'Interface', 'Class', 'Abstract', 'None', 1),
(132, 9, 'hard', 'Which keyword prevents overriding?', 'final', 'static', 'private', 'protected', 1),
(133, 9, 'hard', 'Which method is called by JVM first?', 'main', 'init', 'start', 'run', 1),
(134, 9, 'hard', 'Which keyword is used to handle exceptions?', 'try-catch', 'throw', 'finally', 'all', 1),
(135, 9, 'hard', 'Which operator compares objects equality?', 'equals()', '==', '!=', '===', 1),
(136, 9, 'hard', 'Which class cannot be inherited?', 'final class', 'abstract class', 'interface', 'regular class', 1),
(137, 9, 'hard', 'Which keyword defines abstract method?', 'abstract', 'interface', 'override', 'final', 1),
(138, 9, 'hard', 'Which method removes trailing whitespaces?', 'trim()', 'strip()', 'remove()', 'clean()', 1),
(139, 9, 'hard', 'Which method converts int to String?', 'String.valueOf()', 'toString()', 'int.toString()', 'parse()', 1),
(140, 9, 'hard', 'Which keyword accesses parent class method?', 'super', 'parent', 'base', 'this', 1),
(141, 10, 'easy', 'AI stands for?', 'Artificial Intelligence', 'Automatic Input', 'Artificial Interaction', 'Applied Intelligence', 1),
(142, 10, 'easy', 'Machine Learning is subset of AI?', 'Yes', 'No', 'Depends', 'None', 1),
(143, 10, 'easy', 'Neural Network is used for?', 'Pattern recognition', 'Data storage', 'Web design', 'Database', 1),
(144, 10, 'easy', 'Which is a type of ML?', 'Supervised', 'Unsupervised', 'Both', 'None', 3),
(145, 10, 'easy', 'Python is commonly used in AI?', 'Yes', 'No', 'Maybe', 'Rarely', 1),
(146, 10, 'easy', 'AI can simulate human ___?', 'Intelligence', 'Hands', 'Eyes', 'Hearing', 1),
(147, 10, 'easy', 'Which algorithm is used in AI?', 'Decision Tree', 'Bubble Sort', 'Linked List', 'Stack', 1),
(148, 10, 'easy', 'Deep Learning uses ___?', 'Neural Networks', 'Arrays', 'Pointers', 'Variables', 1),
(149, 10, 'easy', 'Which library is used in Python for AI?', 'TensorFlow', 'React', 'Django', 'Flask', 1),
(150, 10, 'easy', 'AI applications include?', 'Chatbots', 'Emails', 'OS', 'Text Editor', 1),
(151, 10, 'medium', 'Which AI technique is used for classification?', 'Supervised Learning', 'Reinforcement Learning', 'Unsupervised Learning', 'All', 1),
(152, 10, 'medium', 'Which algorithm is used for clustering?', 'K-Means', 'Decision Tree', 'Linear Regression', 'Naive Bayes', 1),
(153, 10, 'medium', 'Which ML model predicts continuous value?', 'Regression', 'Classification', 'Clustering', 'Reinforcement', 1),
(154, 10, 'medium', 'Which ML model predicts categories?', 'Classification', 'Regression', 'Clustering', 'All', 1),
(155, 10, 'medium', 'Which AI type mimics human brain?', 'Neural Network', 'Decision Tree', 'SVM', 'Naive Bayes', 1),
(156, 10, 'medium', 'Which algorithm minimizes error?', 'Gradient Descent', 'Genetic Algorithm', 'Random Forest', 'KNN', 1),
(157, 10, 'medium', 'Which library is used for ML in Python?', 'scikit-learn', 'Django', 'Flask', 'React', 1),
(158, 10, 'medium', 'Which AI type is rule-based?', 'Expert System', 'Neural Network', 'RL', 'GAN', 1),
(159, 10, 'medium', 'Which algorithm is used for dimensionality reduction?', 'PCA', 'Decision Tree', 'SVM', 'K-Means', 1),
(160, 10, 'medium', 'Which AI technique learns from rewards?', 'Reinforcement Learning', 'Supervised Learning', 'Unsupervised', 'All', 1),
(161, 10, 'hard', 'Which deep learning network uses convolution?', 'CNN', 'RNN', 'GAN', 'MLP', 1),
(162, 10, 'hard', 'Which deep learning network uses recurrence?', 'RNN', 'CNN', 'GAN', 'MLP', 1),
(163, 10, 'hard', 'Which AI model generates new data?', 'GAN', 'CNN', 'RNN', 'SVM', 1),
(164, 10, 'hard', 'Which algorithm reduces overfitting?', 'Regularization', 'Gradient Descent', 'Decision Tree', 'Naive Bayes', 1),
(165, 10, 'hard', 'Which loss function is used for classification?', 'Cross-Entropy', 'MSE', 'MAE', 'Log Loss', 1),
(166, 10, 'hard', 'Which optimization algorithm updates weights?', 'Backpropagation', 'Forward Propagation', 'Gradient Descent', 'All', 3),
(167, 10, 'hard', 'Which activation function is non-linear?', 'ReLU', 'Linear', 'Identity', 'None', 1),
(168, 10, 'hard', 'Which AI model is unsupervised deep network?', 'Autoencoder', 'CNN', 'RNN', 'MLP', 1),
(169, 10, 'hard', 'Which ML algorithm is used for recommendation?', 'Collaborative Filtering', 'Decision Tree', 'KNN', 'SVM', 1),
(170, 10, 'hard', 'Which AI method reduces dimensionality?', 'PCA', 'LDA', 't-SNE', 'All', 4);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `score` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `score`) VALUES
(1, 'Komal', 'komalzala002@gmail.com', '$2y$10$NLHkaZvHEHyZlML8XvtVGOdws5C1dgf5LbTefhNQAQUpxAM9ZQo4i', 0),
(2, 'Clinicplus', 'premzala11111@gmail.com', '$2y$10$vYvSKH1XE19H2Iy0jgwTcOlHNoVLiDL39LgzdL75U0gR/Xkhtqa62', 0),
(3, 'dev', 'dev12@gmail.com', '$2y$10$V817TxDGVbbTmNH/.SjQhOmeNLJpNOHFkY4sKMQI8UlMKZ7QMLpPK', 0),
(4, 'dev', 'dev@gmail.com', '$2y$10$db0X/sFXFbBkoWOltiQRseomPOWwg8u15l4/Eylcp33436Z4dimJq', 0),
(6, 'Komal', 'premzala5611111@gmail.com', '$2y$10$zlUZ2rR3zCfKQTnEup8eIudy5n5or0k.9ViMjizdy.3MlQikdW7Ei', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `language_id` (`language_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=171;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_ibfk_1` FOREIGN KEY (`language_id`) REFERENCES `languages` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
