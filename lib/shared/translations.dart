// import 'package:ariadesta/services/language_service.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// class AppTranslations {
//   static const Map<String, Map<String, String>> _data = {
//     'en': {
//       // Navbar & Drawer
//       'nav_about': 'About',
//       'nav_latest': 'Latest',
//       'nav_experience': 'Experience',
//       'nav_project': 'Project',
//       'nav_contact': 'Contact',
//       'download_cv': 'Download CV',
//       'loading': 'Loading...',

//       // Section titles
//       'section_about': 'About Me',
//       'section_skills': 'Skills',
//       'section_experience': 'Experience',
//       'section_project': 'Project',
//       'section_latest_app': 'My Latest App',
//       'section_contact': 'Contact Us',
//       'skills_subtitle':
//           'The skills, tools and technologies I am really good at:',

//       // Hero
//       'hero_title_small': "HI, I'm \nAria Desta 👋",
//       'hero_title_large': "HI, I'm Aria Desta 👋",
//       'hero_description':
//           "I'm a Full stack developer specializing in Flutter and Laravel. Creating exceptional digital experiences with fast, accessible, and visually stunning apps. Let's build something amazing together.",

//       // About
//       'about_me_text':
//           "As a recent graduate with a focus on Flutter mobile development, I have been exploring the world of programming since 2019. I view coding as a creative form of art 🎨, enabling me to build innovative digital solutions.\n\nIn 2022, I began my professional journey as a Flutter developer 🚀, gaining valuable experience through an internship at RS Citra Husada Jember and later working at PT Andalan Solusi Cemerlang.\n\nI am fascinated by Flutter's power to create stunning cross-platform applications from a single codebase 💡. This versatile framework allows developers to build apps for Android, iOS, web, Windows, macOS, Linux, and even embedded devices 🌍. To complement my frontend skills, I am also proficient in backend development using Laravel, a robust framework for building efficient and secure web applications 🔒.\n\nMy primary goal is to deliver an exceptional user experience through intuitive and responsive design ✨. However, I don't stop here; I am always eager to learn new technologies 📚, adapt to industry trends, and foster effective communication 🤝. I am committed to creating innovative solutions that have a positive impact 💪.\n\nTo share knowledge and inspire others, I have started documenting my projects on Instagram 📸. While still in the early stages, I believe in continuous improvement and learning 🔄.\n\nI am excited to collaborate on new projects and create something amazing together! 🚀💻🎉",

//       // Latest App
//       'latest_date': 'Oct 2024 ~ Present',
//       'tech_used': 'Technology used :',
//       'tech_frontend': 'Frontend',
//       'tech_backend': 'Backend',
//       'tech_api': 'API Documentation',
//       'tech_database': 'Database',
//       'tech_payment': 'Payment Gateway',
//       'tech_video': 'Video Demo Apps',
//       'cuan_desc':
//           "Cuan is a digital wallet application 💳 that offers various financial services, including electronic payments 💸, money transfers 🔄, mobile top-ups 📱, bill payments 🧾, and QRIS transactions for offline needs 🛒. Designed to simplify financial activities, Cuan ensures secure transactions 🔒 through advanced encryption technology.",
//       'cuan_tech_desc':
//           "This project was built using Flutter! 🌟 With a simple interface and smooth animations, it offers a seamless and interactive user experience. 💫 Built using the BLoC pattern for efficient data handling and responsiveness 🛠️, along with API integration to enhance functionality. Authentication is powered by JWT for secure access and data protection 🔐, and Midtrans integration ensures a secure transaction process. 💳🔒",

//       // Latest Project
//       'section_latest_project': 'My Latest Project',
//       'nusatic_date': 'Jan 2025 ~ Present',
//       'nusatic_desc':
//           "Nusatic App 📱 is the official application of the Nusatic Nusapet event by PT Akuatik Flona Nusantara Kreasi, designed to expand the reach and ensure the continuity of the event experience for all visitors and participants.\n\nThis app serves as a digital solution that allows the Nusatic event—which takes place only three days a year—to remain accessible and engaging at any time. 🗓️ With Nusatic App, users can perform various essential activities such as 🎟️ purchasing and redeeming event tickets digitally, ℹ️ accessing complete event schedules and participant information, and browsing 🛒 a marketplace of featured products sold by official event sellers.\n\nUnlike general marketplaces, every product available on Nusatic App is offered by ✅ trusted sellers who have officially joined the Nusatic event. This ensures product authenticity 🔍 and quality, providing buyers with greater security 🔒 and confidence.\n\nWith the support of modern technology, Nusatic App not only extends the event's presence into the digital realm 🌐 but also brings convenience 🤝, comfort 📲, and seamless year-round interaction between organizers, sellers, and visitors — all in one integrated platform. 💡",
//       'nusatic_tech_desc':
//           "This project is built using Flutter for the Apps and Laravel for the Panels! 🌟 With a clean interface and smooth animations, the app delivers an intuitive and interactive user experience. 💫 It uses GETX for efficient and responsive data management 🛠️, and API integration to enhance overall functionality. Authentication is handled via JWT for secure access and data protection 🔐, along with Xendit integration.",

//       // Contact
//       'contact_subtitle': "Let's talk about your project",
//       'email_hint': 'Your Mail',
//       'subject_hint': 'How I Can Help You',
//       'message_hint': 'Message',
//       'send_btn': 'Send Message',
//       'success_title': 'Message Sent Successfully!',
//       'success_desc':
//           "Thank you for contacting us. We'll get back to you soon.",
//       'send_another': 'Send Another Message',

//       // Footer
//       'footer_rights': 'All rights reserved.',
//       'footer_crafted': 'Crafted with 🔥 and Flutter',

//       // Language toggle
//       'lang_en': 'EN',
//       'lang_id': 'ID',

//       // --- Skill Model ---
//       'skill_flutter_desc': 'Cross-platform UI framework for building natively compiled apps from a single codebase',
//       'skill_dart_desc': 'Client-optimized programming language for fast apps on any platform',
//       'skill_firebase_desc': 'Backend-as-a-Service platform providing authentication, database, hosting, and more',
//       'skill_laravel_desc': 'PHP web framework with elegant syntax for building robust web applications',
//       'skill_php_desc': 'Server-side scripting language for dynamic web development',
//       'skill_python_desc': 'Versatile programming language for web, data science, and automation',
//       'skill_sqlite_desc': 'Lightweight embedded relational database engine',
//       'skill_mysql_desc': 'Popular open-source relational database management system',
//       'skill_git_desc': 'Distributed version control system for tracking code changes',
//       'skill_github_desc': 'Code hosting platform with collaboration and CI/CD tools',
//       'skill_gitlab_desc': 'DevOps platform for source code management and CI/CD pipelines',
//       'skill_figma_desc': 'Cloud-based UI/UX design tool for collaborative interface design',
//       'skill_android_studio_desc': 'Official IDE for Android development based on IntelliJ',
//       'skill_vscode_desc': 'Lightweight code editor with extensive extension ecosystem',
//       'skill_postman_desc': 'API development platform for testing and documenting APIs',

//       // --- Experience Model ---
//       'exp_0_jobs': 'Flutter Mobile Developer',
//       'exp_0_p_0':
//           'Managed and developed multiple mobile application projects, successfully launching three apps on the Play Store.',
//       'exp_0_p_1':
//           'Led the development of a website using Flutter, integrating cross-platform functionality for enhanced performance.',
//       'exp_0_p_2':
//           'Engineered backend integrations with Firebase and microservices built with Node.js, deployed seamlessly on AWS.',
//       'exp_0_p_3':
//           'Demonstrated collaboration skills within a cross-functional team environment, ensuring timely project delivery.',
//       'exp_1_jobs': 'Flutter Mobile Developer',
//       'exp_1_p_0':
//           'Designed and implemented MEDKIT two apps, a mobile e-commerce application aimed at simplifying medical appointments and consultations.',
//       'exp_1_p_1':
//           'Developed features for customers to book appointments, consult with doctors, and order hospital services online.',
//       'exp_1_p_2':
//           'Built an admin panel to manage products, services, and user accounts.',
//       'exp_1_p_3':
//           'Used Flutter for mobile development and Firebase for database management.',
//       'exp_1_p_4':
//           'Provided detailed project documentation and a video demonstration for stakeholders.',

//       // --- Project Model ---
//       'proj_0_p_0':
//           'Absensiku is an application that is suitable for companies in managing employee attendance. This application is designed in such a way as to make it easier to check all employee activities with several features including.',
//       'proj_0_p_1':
//           'For employees : Checking attendance with valid location',
//       'proj_0_p_2':
//           'Skills : Flutter, GetX , RestAPI, Firebase , Bloc',
//       'proj_1_p_0':
//           'Propertiku is an application made to make it easier to apply for mortgages. You can apply for a mortgage purchase by entering your personal data and files requested for submission through this application, then you can monitor the application process until you know the application has been accepted or rejected without having to contact the bank manually.',
//       'proj_1_p_1':
//           'Skills : Flutter, GetX , RestAPI, Firebase , Bloc',
//       'proj_2_p_0':
//           'Propertiku Bank is a version of the Propertiku application for banks that aims to make it easier to check, evaluate and process mortgage applications. With this application, the Bank can more easily receive and revise data, provide assessments in the selection process, and send proposals to users',
//       'proj_2_p_1':
//           'Skills : Flutter, GetX , RestAPI, Firebase , Bloc',
//       'proj_3_p_0':
//           'MEDKIT is a mobile-based application designed to facilitate the buying and selling of products and services offered by our partners. This process operates on an E-Commerce concept, allowing customers to browse and place orders for products or services through the available features within the app.',
//       'proj_3_p_1':
//           'The system aims to save time and costs in reaching individuals, attract more new customers, simplify consultations with doctors, make it easier to find treatment options, and streamline the process of booking appointments or registering for medical services.',
//       'proj_3_p_2':
//           'Skills : Flutter, GetX , RestAPI, Firebase',
//       'proj_4_p_0':
//           'MEDKIT ADMIN is a platform designed to efficiently manage products, services, and other operational features, providing seamless administration for partners and ensuring smooth integration with the MEDKIT mobile application.',
//       'proj_4_p_1':
//           'Skills : Flutter, GetX , RestAPI, Firebase',
//     },
//     'id': {
//       // Navbar & Drawer
//       'nav_about': 'Tentang',
//       'nav_latest': 'Terbaru',
//       'nav_experience': 'Pengalaman',
//       'nav_project': 'Proyek',
//       'nav_contact': 'Kontak',
//       'download_cv': 'Unduh CV',
//       'loading': 'Memuat...',

//       // Section titles
//       'section_about': 'Tentang Saya',
//       'section_skills': 'Keahlian',
//       'section_experience': 'Pengalaman',
//       'section_project': 'Proyek',
//       'section_latest_app': 'Aplikasi Terbaru Saya',
//       'section_contact': 'Hubungi Kami',
//       'skills_subtitle':
//           'Keahlian, alat, dan teknologi yang saya kuasai:',

//       // Hero
//       'hero_title_small': "HALO, Saya \nAria Desta 👋",
//       'hero_title_large': "HALO, Saya Aria Desta 👋",
//       'hero_description':
//           "Saya seorang Full stack developer yang berspesialisasi dalam Flutter dan Laravel. Menciptakan pengalaman digital yang luar biasa dengan aplikasi yang cepat, mudah diakses, dan memukau secara visual. Mari kita bangun sesuatu yang menakjubkan bersama.",

//       // About
//       'about_me_text':
//           "Sebagai lulusan baru yang berfokus pada pengembangan mobile Flutter, saya telah menjelajahi dunia pemrograman sejak 2019. Saya memandang coding sebagai bentuk seni kreatif 🎨, yang memungkinkan saya membangun solusi digital inovatif.\n\nPada tahun 2022, saya memulai perjalanan profesional sebagai Flutter developer 🚀, mendapatkan pengalaman berharga melalui magang di RS Citra Husada Jember dan kemudian bekerja di PT Andalan Solusi Cemerlang.\n\nSaya terpesona oleh kekuatan Flutter dalam menciptakan aplikasi lintas platform yang menakjubkan dari satu basis kode 💡. Kerangka kerja serbaguna ini memungkinkan pengembang untuk membangun aplikasi untuk Android, iOS, web, Windows, macOS, Linux, dan bahkan perangkat tertanam 🌍. Untuk melengkapi keterampilan frontend saya, saya juga mahir dalam pengembangan backend menggunakan Laravel, sebuah framework yang tangguh untuk membangun aplikasi web yang efisien dan aman 🔒.\n\nTujuan utama saya adalah memberikan pengalaman pengguna yang luar biasa melalui desain yang intuitif dan responsif ✨. Namun, saya tidak berhenti di sini; saya selalu bersemangat untuk mempelajari teknologi baru 📚, beradaptasi dengan tren industri, dan membina komunikasi yang efektif 🤝. Saya berkomitmen untuk menciptakan solusi inovatif yang memberikan dampak positif 💪.\n\nUntuk berbagi pengetahuan dan menginspirasi orang lain, saya mulai mendokumentasikan proyek saya di Instagram 📸. Meskipun masih dalam tahap awal, saya percaya pada perbaikan dan pembelajaran berkelanjutan 🔄.\n\nSaya sangat bersemangat untuk berkolaborasi dalam proyek baru dan menciptakan sesuatu yang menakjubkan bersama! 🚀💻🎉",

//       // Latest App
//       'latest_date': 'Okt 2024 ~ Sekarang',
//       'tech_used': 'Teknologi yang digunakan :',
//       'tech_frontend': 'Frontend',
//       'tech_backend': 'Backend',
//       'tech_api': 'Dokumentasi API',
//       'tech_database': 'Database',
//       'tech_payment': 'Payment Gateway',
//       'tech_video': 'Video Demo Aplikasi',
//       'cuan_desc':
//           "Cuan adalah aplikasi dompet digital 💳 yang menawarkan berbagai layanan keuangan, termasuk pembayaran elektronik 💸, transfer uang 🔄, isi ulang pulsa 📱, pembayaran tagihan 🧾, dan transaksi QRIS untuk kebutuhan offline 🛒. Dirancang untuk menyederhanakan aktivitas keuangan, Cuan memastikan transaksi yang aman 🔒 melalui teknologi enkripsi canggih.",
//       'cuan_tech_desc':
//           "Proyek ini dibangun menggunakan Flutter! 🌟 Dengan antarmuka sederhana dan animasi yang halus, ia menawarkan pengalaman pengguna yang mulus dan interaktif. 💫 Dibangun menggunakan pola BLoC untuk penanganan data yang efisien dan responsivitas 🛠️, serta integrasi API untuk meningkatkan fungsionalitas. Autentikasi didukung oleh JWT untuk akses aman dan perlindungan data 🔐, dan integrasi Midtrans memastikan proses transaksi yang aman. 💳🔒",

//       // Latest Project
//       'section_latest_project': 'Proyek Terbaru Saya',
//       'nusatic_date': 'Jan 2025 ~ Sekarang',
//       'nusatic_desc':
//           "Nusatic App 📱 merupakan aplikasi resmi dari event Nusatic Nusapet dari PT Akuatik Flona Nusantara Kreasi, dirancang untuk memperluas jangkauan serta keberlanjutan pengalaman event bagi seluruh pengunjung maupun peserta.\n\nAplikasi ini hadir sebagai solusi digital agar event Nusatic, yang hanya berlangsung selama 3 hari dalam setahun, dapat tetap diakses dan dinikmati kapan saja. 🗓️ Melalui Nusatic App, pengguna dapat melakukan berbagai aktivitas penting seperti 🎟️ pembelian dan penukaran tiket secara digital, ℹ️ mengakses informasi lengkap seputar agenda dan peserta event, serta menjelajahi 🛒 marketplace yang menjual produk-produk unggulan dari seller resmi yang berpartisipasi langsung dalam event Nusatic.\n\nBerbeda dengan marketplace umum lainnya, setiap produk yang tersedia di Nusatic App didukung oleh ✅ seller terpercaya yang telah bergabung di event Nusatic. Hal ini memastikan keaslian 🔍 (originalitas) dan kualitas produk, memberikan rasa aman 🔒 dan keyakinan lebih bagi para pembeli.\n\nDengan dukungan teknologi ini, Nusatic App tidak hanya memperpanjang usia event ke ranah digital 🌐, tetapi juga menghadirkan kemudahan 🤝, kenyamanan 📲, dan kesinambungan interaksi antara penyelenggara, seller, dan pengunjung sepanjang tahun dalam satu platform terintegrasi. 💡",
//       'nusatic_tech_desc':
//           "Proyek ini dibangun menggunakan Flutter untuk Apps dan Laravel untuk Panels ! 🌟 Dengan antarmuka yang sederhana dan animasi yang halus, aplikasi ini menawarkan pengalaman pengguna yang mulus dan interaktif. 💫 Menggunakan GETX untuk pengelolaan data yang efisien dan responsif 🛠️, serta integrasi API untuk meningkatkan fungsionalitas. Autentikasi menggunakan JWT untuk akses yang aman dan perlindungan data 🔐, serta integrasi Xendit untuk proses transaksi yang aman. 💳🔒",

//       // Contact
//       'contact_subtitle': 'Mari bicarakan proyek Anda',
//       'email_hint': 'Email Anda',
//       'subject_hint': 'Bagaimana Saya Bisa Membantu',
//       'message_hint': 'Pesan',
//       'send_btn': 'Kirim Pesan',
//       'success_title': 'Pesan Berhasil Dikirim!',
//       'success_desc':
//           'Terima kasih telah menghubungi kami. Kami akan segera menghubungi Anda.',
//       'send_another': 'Kirim Pesan Lain',

//       // Footer
//       'footer_rights': 'Hak cipta dilindungi.',
//       'footer_crafted': 'Dibuat dengan 🔥 dan Flutter',

//       // Language toggle
//       'lang_en': 'EN',
//       'lang_id': 'ID',

//       // --- Skill Model ---
//       'skill_flutter_desc': 'Framework UI lintas platform untuk membangun aplikasi yang dikompilasi secara native dari satu basis kode',
//       'skill_dart_desc': 'Bahasa pemrograman yang dioptimalkan untuk aplikasi cepat di berbagai platform',
//       'skill_firebase_desc': 'Platform Backend-as-a-Service yang menyediakan autentikasi, database, hosting, dan lainnya',
//       'skill_laravel_desc': 'Framework web PHP dengan sintaksis elegan untuk membangun aplikasi web yang tangguh',
//       'skill_php_desc': 'Bahasa skrip sisi server untuk pengembangan web dinamis',
//       'skill_python_desc': 'Bahasa pemrograman serbaguna untuk web, sains data, dan otomasi',
//       'skill_sqlite_desc': 'Mesin basis data relasional ringan yang tertanam',
//       'skill_mysql_desc': 'Sistem manajemen basis data relasional open-source populer',
//       'skill_git_desc': 'Sistem kontrol versi terdistribusi untuk melacak perubahan kode',
//       'skill_github_desc': 'Platform hosting kode dengan alat kolaborasi dan CI/CD',
//       'skill_gitlab_desc': 'Platform DevOps untuk manajemen kode sumber dan pipeline CI/CD',
//       'skill_figma_desc': 'Alat desain UI/UX berbasis cloud untuk desain antarmuka kolaboratif',
//       'skill_android_studio_desc': 'IDE resmi untuk pengembangan Android berbasis IntelliJ',
//       'skill_vscode_desc': 'Editor kode ringan dengan ekosistem ekstensi yang luas',
//       'skill_postman_desc': 'Platform pengembangan API untuk menguji dan mendokumentasikan API',

//       // --- Experience Model ---
//       'exp_0_jobs': 'Flutter Mobile Developer',
//       'exp_0_p_0':
//           'Mengelola dan mengembangkan berbagai proyek aplikasi mobile, berhasil meluncurkan tiga aplikasi di Play Store.',
//       'exp_0_p_1':
//           'Memimpin pengembangan website menggunakan Flutter, mengintegrasikan fungsionalitas lintas platform untuk performa yang lebih baik.',
//       'exp_0_p_2':
//           'Mengintegrasikan backend dengan Firebase dan mikroservis menggunakan Node.js, yang di-deploy di AWS.',
//       'exp_0_p_3':
//           'Berkolaborasi dalam tim lintas fungsi, memastikan pengiriman proyek tepat waktu.',
//       'exp_1_jobs': 'Flutter Mobile Developer',
//       'exp_1_p_0':
//           'Merancang dan mengimplementasikan MEDKIT, aplikasi e-commerce mobile untuk menyederhanakan janji medis dan konsultasi.',
//       'exp_1_p_1':
//           'Mengembangkan fitur untuk pemesanan janji, konsultasi dokter, dan pemesanan layanan rumah sakit secara online.',
//       'exp_1_p_2':
//           'Membangun panel admin untuk mengelola produk, layanan, dan akun pengguna.',
//       'exp_1_p_3':
//           'Menggunakan Flutter untuk pengembangan mobile dan Firebase untuk manajemen database.',
//       'exp_1_p_4':
//           'Menyediakan dokumentasi proyek dan demonstrasi video untuk pemangku kepentingan.',

//       // --- Project Model ---
//       'proj_0_p_0':
//           'Absensiku adalah aplikasi yang cocok untuk perusahaan dalam mengelola kehadiran karyawan. Aplikasi ini dirancang untuk memudahkan pemeriksaan semua aktivitas karyawan dengan beberapa fitur.',
//       'proj_0_p_1':
//           'Untuk karyawan: Memeriksa kehadiran dengan lokasi yang valid',
//       'proj_0_p_2':
//           'Keahlian: Flutter, GetX, RestAPI, Firebase, Bloc',
//       'proj_1_p_0':
//           'Propertiku adalah aplikasi yang dibuat untuk memudahkan pengajuan KPR. Anda dapat mengajukan pembelian rumah dengan memasukkan data pribadi dan file yang diminta, lalu memantau proses pengajuan hingga diterima atau ditolak tanpa harus menghubungi bank secara manual.',
//       'proj_1_p_1':
//           'Keahlian: Flutter, GetX, RestAPI, Firebase, Bloc',
//       'proj_2_p_0':
//           'Propertiku Bank adalah versi aplikasi Propertiku untuk bank yang bertujuan memudahkan pemeriksaan, evaluasi, dan pemrosesan pengajuan KPR. Dengan aplikasi ini, bank dapat menerima dan merevisi data, memberikan penilaian, dan mengirim proposal ke pengguna.',
//       'proj_2_p_1':
//           'Keahlian: Flutter, GetX, RestAPI, Firebase, Bloc',
//       'proj_3_p_0':
//           'MEDKIT adalah aplikasi berbasis mobile yang dirancang untuk memfasilitasi jual beli produk dan layanan yang ditawarkan oleh mitra. Proses ini beroperasi dengan konsep E-Commerce, memungkinkan pelanggan untuk melihat dan memesan produk atau layanan melalui fitur yang tersedia.',
//       'proj_3_p_1':
//           'Sistem ini bertujuan menghemat waktu dan biaya, menarik lebih banyak pelanggan baru, menyederhanakan konsultasi dengan dokter, memudahkan pencarian opsi perawatan, dan menyederhanakan proses pendaftaran layanan medis.',
//       'proj_3_p_2':
//           'Keahlian: Flutter, GetX, RestAPI, Firebase',
//       'proj_4_p_0':
//           'MEDKIT ADMIN adalah platform yang dirancang untuk mengelola produk, layanan, dan fitur operasional lainnya secara efisien, menyediakan administrasi yang lancar bagi mitra dan memastikan integrasi yang mulus dengan aplikasi mobile MEDKIT.',
//       'proj_4_p_1':
//           'Keahlian: Flutter, GetX, RestAPI, Firebase',
//     },
//   };

//   static String of(BuildContext context, String key) {
//     final lang = context.watch<LanguageProvider>();
//     return _data[lang.locale]?[key] ?? _data['en']?[key] ?? key;
//   }

//   static String ofLocale(String locale, String key) {
//     return _data[locale]?[key] ?? _data['en']?[key] ?? key;
//   }
// }

import 'package:ariadesta/services/language_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppTranslations {
  static const Map<String, Map<String, String>> _data = {
    'en': {
      // Navbar & Drawer
      'nav_about': 'About',
      'nav_latest': 'Latest',
      'nav_experience': 'Experience',
      'nav_project': 'Projects',
      'nav_contact': 'Contact',
      'download_cv': 'Download CV',
      'loading': 'Loading...',

      // Section titles
      'section_about': 'About Me',
      'section_skills': 'Technical Skills',
      'section_experience': 'Work Experience',
      'section_project': 'Featured Projects',
      'section_latest_app': 'Featured Mobile App',
      'section_contact': 'Get in Touch',
      'skills_subtitle':
          'Core technologies, tools, and frameworks I utilize to build scalable solutions:',

      // Hero
      'hero_title_small': "HI, I'm \nAria Desta 👋",
      'hero_title_large': "HI, I'm Aria Desta 👋",
      'hero_description':
          "Full-Stack Software Engineer with 5+ years of experience in IT and modern software development. Specialized in building high-performance cross-platform mobile apps with Flutter and scalable backends with Laravel.",

      // About
      'about_me_text':
          "I am a Full-Stack Software Engineer holding a Bachelor's degree in Information Technology with 5+ years of experience in IT, specializing in cross-platform mobile development (Flutter) and backend architecture (Laravel).\n\nSince beginning my professional engineering career in 2022, I have engineered and deployed scalable digital solutions for organizations like PT Andalan Solusi Cemerlang and RS Citra Husada Jember. My track record includes publishing production-ready applications to the Google Play Store—ranging from digital wallet platforms (Cuan) and enterprise attendance tracking systems (Absensiku) to event management ecosystems featuring QR-based e-ticketing (Nusatic App).\n\nMy technical core encompasses cross-platform UI engineering (Android, iOS, Web), state management architectures (BLoC, GetX), relational database design (MySQL, SQLite), and secure third-party integrations (JWT, Midtrans, Xendit, Firebase).\n\nI am dedicated to writing clean, maintainable code, optimizing system performance, and collaborating effectively with cross-functional teams to deliver technology solutions that drive business growth 🚀.",

      // Latest App
      'latest_date': 'Oct 2024 ~ Present',
      'tech_used': 'Tech Stack:',
      'tech_frontend': 'Frontend',
      'tech_backend': 'Backend',
      'tech_api': 'API Documentation',
      'tech_database': 'Database',
      'tech_payment': 'Payment Gateway',
      'tech_video': 'Video Demo',
      'cuan_desc':
          "Cuan is a digital wallet application engineered to facilitate secure financial transactions, including e-payments, fund transfers, mobile top-ups, utility bill payments, and offline QRIS scanning.",
      'cuan_tech_desc':
          "Built using Flutter with the BLoC pattern for structured and predictable state management. Integrated with secure REST APIs, JWT authentication, and Midtrans Payment Gateway for real-time transaction processing.",

      // Latest Project
      'section_latest_project': 'Latest Featured Project',
      'nusatic_date': 'Jan 2025 ~ Present',
      'nusatic_desc':
          "Nusatic App is the official mobile platform for the Nusatic Nusapet event. It serves as an integrated digital ecosystem featuring QR-based e-ticketing, real-time event schedules, and an exclusive marketplace for verified vendors.",
      'nusatic_tech_desc':
          "Developed using Flutter for mobile clients and Laravel for administrative control panels. Utilizes GetX for reactive state management, JWT for user authorization, and Xendit Payment Gateway for automated transaction processing.",

      // Contact
      'contact_subtitle': "Interested in collaborating or hiring? Let's discuss.",
      'email_hint': 'Your Email',
      'subject_hint': 'Subject',
      'message_hint': 'Your Message',
      'send_btn': 'Send Message',
      'success_title': 'Message Sent Successfully',
      'success_desc':
          "Thank you for reaching out. I will respond to your message shortly.",
      'send_another': 'Send Another Message',

      // Footer
      'footer_rights': 'All rights reserved.',
      'footer_crafted': 'Built with Flutter',

      // Language toggle
      'lang_en': 'EN',
      'lang_id': 'ID',

      // --- Skill Model ---
      'skill_flutter_desc': 'Cross-platform UI framework for building natively compiled mobile and web applications',
      'skill_dart_desc': 'Client-optimized programming language for multi-platform application development',
      'skill_firebase_desc': 'Backend-as-a-Service offering authentication, real-time database, and cloud services',
      'skill_laravel_desc': 'PHP framework with elegant syntax for building robust web applications and APIs',
      'skill_php_desc': 'Server-side scripting language for dynamic backend web development',
      'skill_python_desc': 'Versatile programming language utilized for automation, scripting, and data handling',
      'skill_sqlite_desc': 'Lightweight relational database engine for client-side local data storage',
      'skill_mysql_desc': 'Open-source relational database management system for structured data modeling',
      'skill_git_desc': 'Distributed version control system for tracking source code changes',
      'skill_github_desc': 'Cloud platform for version control, code review, and CI/CD workflows',
      'skill_gitlab_desc': 'DevOps platform providing repository management and automated pipelines',
      'skill_figma_desc': 'Interface design and prototyping tool for collaborative UI/UX workflows',
      'skill_android_studio_desc': 'IDE for native Android build configuration, profiling, and debugging',
      'skill_vscode_desc': 'Streamlined code editor optimized for cross-platform app development',
      'skill_postman_desc': 'API platform for designing, testing, and documenting RESTful APIs',

      // --- Experience Model ---
      'exp_0_jobs': 'Flutter Mobile Developer',
      'exp_0_p_0':
          'Managed end-to-end mobile app development lifecycle and successfully published 3 applications to the Google Play Store.',
      'exp_0_p_1':
          'Engineered cross-platform Flutter mobile and web applications with a focus on high performance and clean UI.',
      'exp_0_p_2':
          'Integrated backend infrastructure using Firebase and Node.js microservices deployed on AWS.',
      'exp_0_p_3':
          'Collaborated closely with cross-functional teams to ensure on-time delivery meeting quality standards.',
      'exp_1_jobs': 'Flutter Mobile Developer',
      'exp_1_p_0':
          'Developed MEDKIT, a healthcare e-commerce application designed to streamline online consultations and medical appointments.',
      'exp_1_p_1':
          'Engineered features for doctor appointment booking, teleconsultations, and hospital service ordering.',
      'exp_1_p_2':
          'Built an administrative web dashboard to manage products, service catalogs, and user permissions.',
      'exp_1_p_3':
          'Utilized Flutter for mobile client interfaces and Firebase for real-time database management.',
      'exp_1_p_4':
          'Provided technical documentation and video demonstration workflows for project stakeholders.',

      // --- Project Model ---
      'proj_0_p_0':
          'Absensiku - Enterprise employee attendance tracking system designed for efficient activity monitoring and attendance verification.',
      'proj_0_p_1':
          'Key Features: Location-validated check-ins (GPS validation), shift summaries, and activity logs.',
      'proj_0_p_2':
          'Tech Stack: Flutter, GetX, REST API, Firebase, BLoC',
      'proj_1_p_0':
          'Propertiku - Mortgage application platform facilitating digital file submission and real-time application status tracking.',
      'proj_1_p_1':
          'Tech Stack: Flutter, GetX, REST API, Firebase, BLoC',
      'proj_2_p_0':
          'Propertiku Bank - Banking portal designed to evaluate, revise, and process mortgage applications submitted via Propertiku.',
      'proj_2_p_1':
          'Tech Stack: Flutter, GetX, REST API, Firebase, BLoC',
      'proj_3_p_0':
          'MEDKIT - Mobile healthcare platform enabling online medical bookings, consultations, and medical product sales.',
      'proj_3_p_1':
          'Impact: Streamlined client onboarding and improved registration efficiency for healthcare partners.',
      'proj_3_p_2':
          'Tech Stack: Flutter, GetX, REST API, Firebase',
      'proj_4_p_0':
          'MEDKIT ADMIN - Management platform designed to control product inventories, operations, and partner system integrations.',
      'proj_4_p_1':
          'Tech Stack: Flutter, GetX, REST API, Firebase',
    },
    'id': {
      // Navbar & Drawer
      'nav_about': 'Tentang',
      'nav_latest': 'Terbaru',
      'nav_experience': 'Pengalaman',
      'nav_project': 'Proyek',
      'nav_contact': 'Kontak',
      'download_cv': 'Unduh CV',
      'loading': 'Memuat...',

      // Section titles
      'section_about': 'Tentang Saya',
      'section_skills': 'Keahlian Teknis',
      'section_experience': 'Pengalaman Kerja',
      'section_project': 'Proyek Pilihan',
      'section_latest_app': 'Aplikasi Mobile Terbaru',
      'section_contact': 'Hubungi Saya',
      'skills_subtitle':
          'Teknologi, alat, dan framework utama yang saya kuasai untuk membangun solusi perangkat lunak:',

      // Hero
      'hero_title_small': "HALO, Saya \nAria Desta 👋",
      'hero_title_large': "HALO, Saya Aria Desta 👋",
      'hero_description':
          "Full-Stack Software Engineer dengan pengalaman 5+ tahun di bidang IT dan pengembangan aplikasi modern. Berspesialisasi dalam membangun aplikasi mobile berkinerja tinggi dengan Flutter serta arsitektur backend yang fleksibel dan aman dengan Laravel.",

      // About
      'about_me_text':
          "Saya adalah seorang Full-Stack Software Engineer berlatar belakang Sarjana Teknologi Informasi dengan pengalaman 5+ tahun di bidang IT, berfokus pada pengembangan aplikasi mobile lintas platform (Flutter) dan arsitektur backend (Laravel).\n\nSejak memulai karir profesional sebagai developer pada tahun 2022, saya telah merancang dan membangun berbagai solusi digital untuk industri, termasuk di PT Andalan Solusi Cemerlang dan RS Citra Husada Jember. Portofolio saya mencakup aplikasi produksi yang telah dirilis di Google Play Store, mulai dari sistem dompet digital (Cuan), aplikasi presensi perusahaan (Absensiku), hingga ekosistem manajemen event berbasis e-ticketing QR Code (Nusatic App).\n\nKeahlian teknis utama saya meliputi pengembangan UI cross-platform (Android, iOS, Web), pengelolaan state management (BLoC, GetX), perancangan basis data (MySQL, SQLite), serta integrasi sistem keamanan dan pembayaran (JWT, Midtrans, Xendit, Firebase).\n\nSaya mengutamakan penulisan kode yang bersih dan terstruktur (clean code), optimasi performa aplikasi, serta berkolaborasi secara efektif dalam tim untuk menghadirkan produk teknologi yang memberikan dampak nyata bagi bisnis 🚀.",

      // Latest App
      'latest_date': 'Okt 2024 ~ Sekarang',
      'tech_used': 'Teknologi yang Digunakan:',
      'tech_frontend': 'Frontend',
      'tech_backend': 'Backend',
      'tech_api': 'Dokumentasi API',
      'tech_database': 'Database',
      'tech_payment': 'Payment Gateway',
      'tech_video': 'Video Demo',
      'cuan_desc':
          "Cuan adalah aplikasi dompet digital yang dirancang untuk mempermudah transaksi keuangan seperti pembayaran elektronik, transfer dana, isi ulang pulsa, pembayaran tagihan, serta transaksi QRIS secara langsung.",
      'cuan_tech_desc':
          "Dibangun menggunakan Flutter dengan pola BLoC untuk pengelolaan data yang terstruktur dan efisien. Terintegrasi dengan REST API, autentikasi JWT untuk keamanan data, serta Payment Gateway Midtrans untuk memproses transaksi secara aman dan real-time.",

      // Latest Project
      'section_latest_project': 'Proyek Unggulan Terbaru',
      'nusatic_date': 'Jan 2025 ~ Sekarang',
      'nusatic_desc':
          "Nusatic App adalah aplikasi resmi pameran Nusatic Nusapet yang berfungsi sebagai ekosistem digital terpadu. Dilengkapi fitur pembelian dan penukaran tiket digital berbasis QR Code, jadwal agenda pameran, serta marketplace khusus bagi penjual terverifikasi.",
      'nusatic_tech_desc':
          "Dikembangkan menggunakan Flutter untuk aplikasi mobile dan Laravel untuk panel admin. Memanfaatkan GetX untuk manajemen state yang responsif, autentikasi JWT, serta integrasi Payment Gateway Xendit untuk otomatisasi transaksi.",

      // Contact
      'contact_subtitle': 'Ingin berkolaborasi atau berdiskusi proyek? Hubungi saya.',
      'email_hint': 'Email Anda',
      'subject_hint': 'Subjek / Topik',
      'message_hint': 'Pesan Anda',
      'send_btn': 'Kirim Pesan',
      'success_title': 'Pesan Berhasil Terkirim',
      'success_desc':
          'Terima kasih telah menghubungi saya. Saya akan segera merespons pesan Anda.',
      'send_another': 'Kirim Pesan Lain',

      // Footer
      'footer_rights': 'Hak cipta dilindungi.',
      'footer_crafted': 'Dibuat dengan Flutter',

      // Language toggle
      'lang_en': 'EN',
      'lang_id': 'ID',

      // --- Skill Model ---
      'skill_flutter_desc': 'Framework UI lintas platform untuk membangun aplikasi mobile dan web yang dikompilasi secara native',
      'skill_dart_desc': 'Bahasa pemrograman teroptimasi untuk pengembangan aplikasi lintas platform yang cepat',
      'skill_firebase_desc': 'Platform backend untuk autentikasi, database real-time, dan layanan cloud hosting',
      'skill_laravel_desc': 'Framework PHP dengan arsitektur elegan untuk membangun RESTful API dan aplikasi web yang tangguh',
      'skill_php_desc': 'Bahasa pemrogramm server-side untuk pengembangan aplikasi web dinamis',
      'skill_python_desc': 'Bahasa pemrograman serbaguna untuk otomatisasi, scripting backend, dan pemrosesan data',
      'skill_sqlite_desc': 'Mesin database relasional ringan untuk penyimpanan data lokal pada perangkat',
      'skill_mysql_desc': 'Sistem manajemen database relasional untuk pemodelan data terstruktur',
      'skill_git_desc': 'Sistem kontrol versi terdistribusi untuk melacak perubahan kode program',
      'skill_github_desc': 'Platform cloud untuk manajemen repositori kode, kolaborasi tim, dan CI/CD',
      'skill_gitlab_desc': 'Platform DevOps untuk pengelolaan repositori dan otomatisasi pipeline CI/CD',
      'skill_figma_desc': 'Alat desain antarmuka berbasis cloud untuk pembuatan prototipe dan kolaborasi UI/UX',
      'skill_android_studio_desc': 'IDE resmi untuk konfigurasi build, profiling, dan debugging aplikasi Android native',
      'skill_vscode_desc': 'Editor kode teroptimasi untuk alur kerja pengembangan aplikasi multi-platform',
      'skill_postman_desc': 'Platform untuk merancang, menguji, dan mendokumentasikan RESTful API',

      // --- Experience Model ---
      'exp_0_jobs': 'Flutter Mobile Developer',
      'exp_0_p_0':
          'Mengelola siklus pengembangan aplikasi mobile secara end-to-end dan berhasil meluncurkan 3 aplikasi di Google Play Store.',
      'exp_0_p_1':
          'Merancang dan membangun aplikasi web dan mobile berbasis Flutter dengan fokus pada efisiensi performa dan tampilan yang intuitif.',
      'exp_0_p_2':
          'Mengintegrasikan layanan backend menggunakan Firebase dan microservices Node.js yang berjalan di cloud AWS.',
      'exp_0_p_3':
          'Bekerja sama secara efektif dalam tim lintas fungsi untuk memastikan penyelesaian proyek tepat waktu sesuai standar kualitas.',
      'exp_1_jobs': 'Flutter Mobile Developer',
      'exp_1_p_0':
          'Mengembangkan MEDKIT, aplikasi e-commerce kesehatan yang menyederhanakan proses konsultasi dokter dan janji medis.',
      'exp_1_p_1':
          'Membangun fitur pemesanan janji dokter, konsultasi daring, dan pemesanan layanan rumah sakit secara online.',
      'exp_1_p_2':
          'Membuat panel admin berbasis web untuk pengelolaan katalog produk, layanan, dan manajemen hak akses pengguna.',
      'exp_1_p_3':
          'Menggunakan Flutter untuk antarmuka mobile dan Firebase untuk manajemen database real-time.',
      'exp_1_p_4':
          'Menyusun dokumentasi teknis dan skenario demonstrasi aplikasi bagi para pemangku kepentingan.',

      // --- Project Model ---
      'proj_0_p_0':
          'Absensiku - Aplikasi presensi karyawan perusahaan yang dirancang untuk mempermudah validasi kehadiran dan pemantauan aktivitas kerja.',
      'proj_0_p_1':
          'Fitur Utama: Validasi presensi berbasis lokasi (GPS validation), rekap shift, dan ringkasan aktivitas.',
      'proj_0_p_2':
          'Keahlian: Flutter, GetX, REST API, Firebase, BLoC',
      'proj_1_p_0':
          'Propertiku - Platform pengajuan KPR digital yang memfasilitasi pengunggahan dokumen dan pemantauan status pengajuan secara real-time.',
      'proj_1_p_1':
          'Keahlian: Flutter, GetX, REST API, Firebase, BLoC',
      'proj_2_p_0':
          'Propertiku Bank - Portal perbankan untuk mengevaluasi, merevisi, dan memproses pengajuan KPR dari pengguna aplikasi Propertiku.',
      'proj_2_p_1':
          'Keahlian: Flutter, GetX, REST API, Firebase, BLoC',
      'proj_3_p_0':
          'MEDKIT - Platform e-commerce kesehatan untuk memfasilitasi pemesanan layanan medis, konsultasi digital, dan produk kesehatan.',
      'proj_3_p_1':
          'Dampak: Menyederhanakan alur pendaftaran pasien dan meningkatkan efisiensi operasional rumah sakit mitra.',
      'proj_3_p_2':
          'Keahlian: Flutter, GetX, REST API, Firebase',
      'proj_4_p_0':
          'MEDKIT ADMIN - Platform manajemen administrasi untuk mengontrol inventaris produk, operasional, dan integrasi sistem mitra.',
      'proj_4_p_1':
          'Keahlian: Flutter, GetX, REST API, Firebase',
    },
  };

  static String of(BuildContext context, String key) {
    final lang = context.watch<LanguageProvider>();
    return _data[lang.locale]?[key] ?? _data['en']?[key] ?? key;
  }

  static String ofLocale(String locale, String key) {
    return _data[locale]?[key] ?? _data['en']?[key] ?? key;
  }
}