-- Seed StudentVerse
DELETE FROM discussion_likes;
DELETE FROM discussion_replies;
DELETE FROM discussions;
DELETE FROM quiz_attempts;
DELETE FROM quizzes;
DELETE FROM achievements;
DELETE FROM exams;
DELETE FROM timetable_entries;
DELETE FROM assignments;
DELETE FROM materials;
DELETE FROM enrollments;
DELETE FROM courses;
DELETE FROM users;

-- Users (password: password123 hashed with bcrypt $2b$10$... for demo = 'password123')
INSERT INTO users (name, email, password_hash, avatar_color, grade, college, streak, study_hours, xp, level, weekly_goal) VALUES
('Karan Bhange', 'karan@studentverse.app', '$2b$10$Zs1Q5b5J6vW8vKzQ3QZQ3uQZQ3QZQ3QZQ3QZQ3QZQ3QZQ3QZQ3QZQO', 'from-blue-500 to-violet-600', 'B.Tech • Computer Science', 'StudentVerse University', 24, 186.5, 4850, 12, 25),
('Aarav Sharma', 'aarav@studentverse.app', '$2b$10$Zs1Q5b5J6vW8vKzQ3QZQ3uQZQ3QZQ3QZQ3QZQ3QZQ3QZQ3QZQ3QZQO', 'from-cyan-500 to-blue-600', 'B.Tech • AI & ML', 'StudentVerse University', 18, 142.0, 3210, 9, 20),
('Diya Patel', 'diya@studentverse.app', '$2b$10$Zs1Q5b5J6vW8vKzQ3QZQ3uQZQ3QZQ3QZQ3QZQ3QZQ3QZQ3QZQ3QZQO', 'from-fuchsia-500 to-pink-600', 'B.Des • UI/UX', 'StudentVerse University', 31, 204.0, 5620, 14, 22),
('Demo Student', 'demo@studentverse.app', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31W', 'from-emerald-500 to-teal-600', 'B.Tech • Computer Science', 'StudentVerse University', 12, 96.5, 2450, 8, 20);

INSERT INTO courses (title, category, instructor, instructor_role, duration, level, rating, students_count, lessons_count, description, skills, gradient, icon, price, featured) VALUES
('Complete Web Development Bootcamp', 'Web Development', 'Karan Bhange', 'Full-Stack Developer & Founder', '42 hours', 'Beginner', 4.9, 12480, 186, 'Master modern web development from HTML fundamentals to full-stack Next.js applications. Build 12 real projects including e-commerce, SaaS dashboards and AI apps.', 'HTML, CSS, JavaScript, React, Next.js, PostgreSQL', 'from-blue-500 via-indigo-500 to-violet-600', 'Code2', 'Free', true),
('UI/UX Design Masterclass', 'UI/UX Design', 'Diya Patel', 'Senior Product Designer', '28 hours', 'Beginner', 4.8, 8620, 124, 'Learn design thinking, Figma mastery, prototyping, design systems and user research. Build a portfolio of 6 case studies that get you hired.', 'Figma, Design Systems, Prototyping, User Research', 'from-fuchsia-500 via-purple-500 to-indigo-600', 'Palette', 'Free', true),
('Data Structures & Algorithms', 'Programming', 'Prof. Rahul Verma', 'Ex-Google Engineer', '56 hours', 'Intermediate', 4.9, 15230, 210, 'Crack coding interviews with 300+ problems. Arrays, trees, graphs, DP — explained visually with Python, Java and C++ solutions.', 'Python, Java, C++, Problem Solving', 'from-emerald-500 via-teal-500 to-cyan-600', 'Brain', 'Free', true),
('Computer Science Fundamentals', 'Computer Science', 'Dr. Ananya Iyer', 'PhD, Computer Science', '36 hours', 'Beginner', 4.7, 9840, 148, 'Operating systems, networks, DBMS and computer architecture — the complete CS core explained simply with animations and quizzes.', 'OS, DBMS, Networks, Architecture', 'from-cyan-500 via-sky-500 to-blue-600', 'Cpu', 'Free', false),
('Engineering Mathematics', 'Mathematics', 'Prof. Suresh Nair', 'Mathematics Mentor', '32 hours', 'Intermediate', 4.6, 7410, 132, 'Calculus, linear algebra, probability and discrete maths made intuitive. 500+ practice problems with step-by-step video solutions.', 'Calculus, Linear Algebra, Probability', 'from-amber-500 via-orange-500 to-rose-500', 'Sigma', 'Free', false),
('Communication Skills & Soft Skills', 'Communication Skills', 'Meera Krishnan', 'Communication Coach', '18 hours', 'All Levels', 4.8, 11260, 86, 'Public speaking, group discussions, interviews and email writing. Transform your confidence with practical exercises and AI feedback.', 'Public Speaking, Interviews, Writing', 'from-rose-500 via-pink-500 to-fuchsia-600', 'Mic', 'Free', false),
('Machine Learning A-Z', 'Programming', 'Aarav Sharma', 'ML Engineer', '48 hours', 'Advanced', 4.9, 6890, 176, 'From linear regression to transformers. Build and deploy ML models with Python, PyTorch and real datasets.', 'Python, PyTorch, Scikit-learn', 'from-violet-500 via-purple-500 to-fuchsia-600', 'Bot', 'Pro', true),
('Mobile App Development with React Native', 'Web Development', 'Karan Bhange', 'Full-Stack Developer & Founder', '30 hours', 'Intermediate', 4.7, 5340, 118, 'Build cross-platform mobile apps with React Native. Publish 3 apps to the Play Store with backend integration.', 'React Native, Expo, Firebase', 'from-sky-500 via-cyan-500 to-emerald-500', 'Smartphone', 'Pro', false);

INSERT INTO materials (title, subject, type, description, pages, size, downloads, rating, author, gradient) VALUES
('Data Structures Complete Notes', 'Computer Science', 'PDF Notes', 'Comprehensive 120-page notes covering arrays to graphs with diagrams and code snippets.', 120, '8.2 MB', 8420, 4.9, 'Karan Bhange', 'from-blue-500 to-indigo-600'),
('DBMS Previous Year Papers (2019-2025)', 'Computer Science', 'Question Papers', '7 years of solved DBMS papers with marking schemes and important topics highlighted.', 86, '5.1 MB', 6230, 4.8, 'StudentVerse Team', 'from-violet-500 to-purple-600'),
('Calculus Formula Handbook', 'Mathematics', 'PDF Notes', 'All formulas for limits, differentiation, integration with solved examples.', 48, '3.4 MB', 9120, 4.9, 'Prof. Suresh Nair', 'from-amber-500 to-orange-600'),
('Operating Systems Important Questions', 'Computer Science', 'Important Questions', '150 most-asked OS questions with answers. Covers processes, scheduling, memory and deadlocks.', 64, '2.8 MB', 5410, 4.7, 'Dr. Ananya Iyer', 'from-cyan-500 to-blue-600'),
('JavaScript Interview Handbook', 'Web Development', 'PDF Notes', '200 interview questions on JS, React and Next.js with detailed explanations.', 142, '9.6 MB', 11240, 5.0, 'Karan Bhange', 'from-emerald-500 to-teal-600'),
('Computer Networks Complete Guide', 'Computer Science', 'PDF Notes', 'OSI model, TCP/IP, routing and security explained with real-world analogies.', 98, '6.2 MB', 4870, 4.6, 'Dr. Ananya Iyer', 'from-sky-500 to-indigo-600'),
('UI Design Principles Cheatsheet', 'UI/UX Design', 'Cheatsheet', 'Typography, color theory, spacing and layout rules on 12 beautiful pages.', 12, '1.2 MB', 7650, 4.8, 'Diya Patel', 'from-fuchsia-500 to-pink-600'),
('Linear Algebra Solved Papers', 'Mathematics', 'Question Papers', 'Previous 5 years papers with step-by-step solutions and shortcut tricks.', 74, '4.5 MB', 3980, 4.7, 'Prof. Suresh Nair', 'from-rose-500 to-red-600'),
('Python Programming Lab Manual', 'Programming', 'Lab Manual', '40 lab programs with output, viva questions and explanations.', 110, '7.3 MB', 6890, 4.8, 'Prof. Rahul Verma', 'from-teal-500 to-emerald-600'),
('Group Discussion Topics 2026', 'Communication Skills', 'Important Questions', '100 trending GD topics with points for and against plus evaluation criteria.', 36, '1.8 MB', 5120, 4.6, 'Meera Krishnan', 'from-orange-500 to-amber-600'),
('Machine Learning Math Primer', 'Programming', 'PDF Notes', 'Statistics, probability and linear algebra foundations for ML.', 88, '5.9 MB', 4320, 4.7, 'Aarav Sharma', 'from-purple-500 to-fuchsia-600'),
('English Grammar & Writing Guide', 'Communication Skills', 'PDF Notes', 'Grammar rules, essay writing and email templates for placements.', 56, '3.1 MB', 6840, 4.8, 'Meera Krishnan', 'from-pink-500 to-rose-600');

INSERT INTO assignments (title, subject, description, due_date, priority, status, progress) VALUES
('Binary Search Tree Implementation', 'Data Structures', 'Implement BST with insert, delete, search and all traversals in C++. Include time complexity analysis.', NOW() + INTERVAL '2 days', 'high', 'pending', 65),
('Figma Landing Page Redesign', 'UI/UX Design', 'Redesign the StudentVerse landing hero section. Submit Figma link + 500-word design rationale.', NOW() + INTERVAL '4 days', 'medium', 'pending', 30),
('DBMS Normalization Assignment', 'Database Systems', 'Normalize the given e-commerce schema to 3NF. Draw ER diagrams and write SQL DDL.', NOW() + INTERVAL '6 days', 'high', 'pending', 10),
('Calculus Problem Set 8', 'Mathematics', 'Solve problems 1-25 from chapter 8: Applications of integrals. Show all steps.', NOW() + INTERVAL '1 day', 'urgent', 'pending', 80),
('React Todo App with API', 'Web Development', 'Build a todo app with Next.js + PostgreSQL. Deploy on Vercel and submit the repo link.', NOW() - INTERVAL '2 days', 'medium', 'completed', 100),
('OS Lab: Process Scheduling', 'Operating Systems', 'Implement FCFS, SJF and Round Robin schedulers in C. Compare average waiting times.', NOW() - INTERVAL '5 days', 'high', 'completed', 100),
('Technical Essay: AI in Education', 'Communication Skills', '1200-word essay on how AI is transforming education. Follow APA format.', NOW() + INTERVAL '9 days', 'low', 'pending', 0),
('ML Mini Project: House Price Prediction', 'Machine Learning', 'Train a regression model on the housing dataset. Submit notebook + 2-page report.', NOW() + INTERVAL '12 days', 'medium', 'pending', 15);

INSERT INTO timetable_entries (day, start_time, end_time, subject, room, instructor, type, gradient) VALUES
('Monday', '09:00', '10:30', 'Data Structures & Algorithms', 'Room 301', 'Prof. Rahul Verma', 'Lecture', 'from-blue-500 to-indigo-600'),
('Monday', '11:00', '12:30', 'Database Management Systems', 'Room 204', 'Dr. Ananya Iyer', 'Lecture', 'from-violet-500 to-purple-600'),
('Monday', '14:00', '16:00', 'Web Dev Lab', 'Lab 4', 'Karan Bhange', 'Lab', 'from-emerald-500 to-teal-600'),
('Tuesday', '09:00', '10:30', 'Engineering Mathematics', 'Room 105', 'Prof. Suresh Nair', 'Lecture', 'from-amber-500 to-orange-600'),
('Tuesday', '11:00', '12:30', 'Operating Systems', 'Room 301', 'Dr. Ananya Iyer', 'Lecture', 'from-cyan-500 to-blue-600'),
('Tuesday', '14:00', '15:30', 'Communication Skills', 'Seminar Hall', 'Meera Krishnan', 'Workshop', 'from-rose-500 to-pink-600'),
('Wednesday', '09:00', '10:30', 'Computer Networks', 'Room 204', 'Dr. Ananya Iyer', 'Lecture', 'from-sky-500 to-indigo-600'),
('Wednesday', '11:00', '13:00', 'UI/UX Studio', 'Design Lab', 'Diya Patel', 'Lab', 'from-fuchsia-500 to-purple-600'),
('Wednesday', '14:00', '15:30', 'Machine Learning', 'Room 302', 'Aarav Sharma', 'Lecture', 'from-purple-500 to-fuchsia-600'),
('Thursday', '09:00', '10:30', 'Data Structures & Algorithms', 'Room 301', 'Prof. Rahul Verma', 'Tutorial', 'from-blue-500 to-indigo-600'),
('Thursday', '11:00', '12:30', 'DBMS Lab', 'Lab 2', 'Dr. Ananya Iyer', 'Lab', 'from-violet-500 to-purple-600'),
('Thursday', '14:00', '15:30', 'Mathematics Tutorial', 'Room 105', 'Prof. Suresh Nair', 'Tutorial', 'from-amber-500 to-orange-600'),
('Friday', '09:00', '10:30', 'Operating Systems', 'Room 301', 'Dr. Ananya Iyer', 'Lecture', 'from-cyan-500 to-blue-600'),
('Friday', '11:00', '12:30', 'Web Development', 'Room 302', 'Karan Bhange', 'Lecture', 'from-emerald-500 to-teal-600'),
('Friday', '14:00', '16:00', 'Mini Project & Mentorship', 'Innovation Lab', 'Karan Bhange', 'Project', 'from-indigo-500 to-violet-600');

INSERT INTO exams (title, subject, date, syllabus, total_marks, duration, venue) VALUES
('Mid-Semester: Data Structures', 'Data Structures', NOW() + INTERVAL '14 days', 'Arrays, Linked Lists, Stacks, Queues, Trees, BST, Heaps', 70, '3 hours', 'Main Hall A'),
('Mid-Semester: DBMS', 'Database Systems', NOW() + INTERVAL '16 days', 'ER Model, Normalization, SQL, Transactions, Indexing', 70, '3 hours', 'Main Hall A'),
('Mid-Semester: Mathematics III', 'Mathematics', NOW() + INTERVAL '18 days', 'Linear Algebra, Probability, Differential Equations', 70, '3 hours', 'Main Hall B'),
('Mid-Semester: Operating Systems', 'Operating Systems', NOW() + INTERVAL '21 days', 'Processes, Scheduling, Synchronization, Memory Management', 70, '3 hours', 'Main Hall B'),
('Final: Web Development Project Demo', 'Web Development', NOW() + INTERVAL '30 days', 'Full-stack project demonstration + viva', 100, '1 hour', 'Innovation Lab');

INSERT INTO discussions (author_name, author_grade, avatar_color, title, content, tag, likes_count, replies_count, solved) VALUES
('Aarav Sharma', 'B.Tech AI & ML', 'from-cyan-500 to-blue-600', 'How to approach Dynamic Programming for interviews?', 'I keep getting stuck on DP problems — I can solve recursion but memoization confuses me. What roadmap did you follow? Any specific problem list that helped you?', 'Programming', 48, 12, true),
('Diya Patel', 'B.Des UI/UX', 'from-fuchsia-500 to-pink-600', 'My Figma portfolio got 3 interview calls — here is what worked', 'Sharing the exact structure I used: 3 case studies, problem-first storytelling, metrics everywhere. Happy to review anyone portfolio this weekend!', 'UI/UX Design', 96, 24, false),
('Rohan Mehta', 'B.Tech CSE • 2nd Year', 'from-emerald-500 to-teal-600', 'DBMS Normalization still confusing — 2NF vs 3NF?', 'Can someone explain with a real example? I understand 1NF but partial vs transitive dependency keeps mixing in my head.', 'Computer Science', 32, 9, true),
('Sneha Kulkarni', 'B.Tech CSE • 3rd Year', 'from-amber-500 to-orange-600', 'Best resources for OS exam in 2 weeks?', 'Mid-sems are close. Which chapters are highest weightage? I have the StudentVerse OS notes — anything else I should revise?', 'Exam Prep', 27, 8, false),
('Karan Bhange', 'Founder • StudentVerse', 'from-blue-500 to-violet-600', 'Welcome to the StudentVerse Community — read this first', 'Ask questions, share resources, help others. Be kind, mark solutions as solved, and tag subjects correctly. Top contributors get Pro free every month!', 'Announcement', 214, 45, false),
('Ishaan Rao', 'B.Tech ECE • 1st Year', 'from-rose-500 to-pink-600', 'Is Web Dev still worth learning in the AI era?', 'Everyone says AI will replace developers. Should I still invest 6 months in the web dev bootcamp? Looking for honest advice.', 'Career', 61, 18, false);

INSERT INTO achievements (title, description, icon, gradient, unlocked, progress, target, rarity) VALUES
('7-Day Streak', 'Study 7 days in a row', 'Flame', 'from-orange-500 to-red-500', true, 7, 7, 'Common'),
('Early Bird', 'Complete 5 morning study sessions', 'Sunrise', 'from-amber-400 to-yellow-500', true, 5, 5, 'Common'),
('Quiz Master', 'Score 90%+ in 10 quizzes', 'Target', 'from-blue-500 to-cyan-500', true, 10, 10, 'Rare'),
('Bookworm', 'Download 25 study materials', 'BookOpen', 'from-emerald-500 to-teal-500', true, 25, 25, 'Common'),
('Assignment Ace', 'Submit 20 assignments on time', 'CheckCircle', 'from-violet-500 to-purple-600', false, 14, 20, 'Rare'),
('Marathon Learner', 'Study 200 hours total', 'Clock', 'from-indigo-500 to-blue-600', false, 148, 200, 'Epic'),
('Community Helper', 'Help 50 students in discussions', 'Heart', 'from-pink-500 to-rose-500', false, 32, 50, 'Rare'),
('Full-Stack Hero', 'Complete the Web Dev Bootcamp', 'Trophy', 'from-yellow-400 to-amber-600', false, 68, 100, 'Legendary');

INSERT INTO quizzes (title, subject, questions_count, duration, difficulty, attempts, avg_score, gradient) VALUES
('DSA Sprint: Arrays & Strings', 'Programming', 20, '30 min', 'Medium', 8432, 76.4, 'from-blue-500 to-indigo-600'),
('DBMS Mock Test 1', 'Computer Science', 30, '45 min', 'Hard', 5210, 68.2, 'from-violet-500 to-purple-600'),
('Calculus Practice Set', 'Mathematics', 25, '40 min', 'Medium', 6890, 72.8, 'from-amber-500 to-orange-600'),
('OS Fundamentals Quiz', 'Computer Science', 15, '20 min', 'Easy', 9120, 82.5, 'from-cyan-500 to-blue-600'),
('JavaScript Mastery Test', 'Web Development', 30, '45 min', 'Hard', 7740, 70.1, 'from-emerald-500 to-teal-600'),
('UI Design Principles', 'UI/UX Design', 20, '25 min', 'Easy', 4380, 85.3, 'from-fuchsia-500 to-pink-600');

INSERT INTO quiz_attempts (user_email, quiz_title, subject, score, total, timeSpent) VALUES
('demo@studentverse.app', 'OS Fundamentals Quiz', 'Computer Science', 13, 15, '16 min'),
('demo@studentverse.app', 'DSA Sprint: Arrays & Strings', 'Programming', 17, 20, '28 min'),
('demo@studentverse.app', 'Calculus Practice Set', 'Mathematics', 19, 25, '35 min'),
('demo@studentverse.app', 'JavaScript Mastery Test', 'Web Development', 24, 30, '41 min'),
('demo@studentverse.app', 'DBMS Mock Test 1', 'Computer Science', 21, 30, '44 min');
