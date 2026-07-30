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
      'nav_project': 'Project',
      'nav_contact': 'Contact',
      'download_cv': 'Download CV',
      'loading': 'Loading...',

      // Section titles
      'section_about': 'About Me',
      'section_skills': 'Skills',
      'section_experience': 'Experience',
      'section_project': 'Project',
      'section_latest_app': 'My Latest App',
      'section_contact': 'Contact Us',
      'skills_subtitle':
          'The skills, tools and technologies I am really good at:',

      // Hero
      'hero_title_small': "HI, I'm \nAria Desta 👋",
      'hero_title_large': "HI, I'm Aria Desta 👋",
      'hero_description':
          "I'm a Full stack developer specializing in Flutter and Laravel. Creating exceptional digital experiences with fast, accessible, and visually stunning apps. Let's build something amazing together.",

      // About
      'about_me_text':
          "As a recent graduate with a focus on Flutter mobile development, I have been exploring the world of programming since 2019. I view coding as a creative form of art 🎨, enabling me to build innovative digital solutions.\n\nIn 2022, I began my professional journey as a Flutter developer 🚀, gaining valuable experience through an internship at RS Citra Husada Jember and later working at PT Andalan Solusi Cemerlang.\n\nI am fascinated by Flutter's power to create stunning cross-platform applications from a single codebase 💡. This versatile framework allows developers to build apps for Android, iOS, web, Windows, macOS, Linux, and even embedded devices 🌍. To complement my frontend skills, I am also proficient in backend development using Laravel, a robust framework for building efficient and secure web applications 🔒.\n\nMy primary goal is to deliver an exceptional user experience through intuitive and responsive design ✨. However, I don't stop here; I am always eager to learn new technologies 📚, adapt to industry trends, and foster effective communication 🤝. I am committed to creating innovative solutions that have a positive impact 💪.\n\nTo share knowledge and inspire others, I have started documenting my projects on Instagram 📸. While still in the early stages, I believe in continuous improvement and learning 🔄.\n\nI am excited to collaborate on new projects and create something amazing together! 🚀💻🎉",

      // Latest App
      'latest_date': 'Oct 2024 ~ Present',
      'tech_used': 'Technology used :',
      'tech_frontend': 'Frontend',
      'tech_backend': 'Backend',
      'tech_api': 'API Documentation',
      'tech_database': 'Database',
      'tech_payment': 'Payment Gateway',
      'tech_video': 'Video Demo Apps',
      'cuan_desc':
          "Cuan is a digital wallet application 💳 that offers various financial services, including electronic payments 💸, money transfers 🔄, mobile top-ups 📱, bill payments 🧾, and QRIS transactions for offline needs 🛒. Designed to simplify financial activities, Cuan ensures secure transactions 🔒 through advanced encryption technology.",
      'cuan_tech_desc':
          "This project was built using Flutter! 🌟 With a simple interface and smooth animations, it offers a seamless and interactive user experience. 💫 Built using the BLoC pattern for efficient data handling and responsiveness 🛠️, along with API integration to enhance functionality. Authentication is powered by JWT for secure access and data protection 🔐, and Midtrans integration ensures a secure transaction process. 💳🔒",

      // Latest Project
      'section_latest_project': 'My Latest Project',
      'nusatic_date': 'Jan 2025 ~ Present',
      'nusatic_desc':
          "Nusatic App 📱 is the official application of the Nusatic Nusapet event by PT Akuatik Flona Nusantara Kreasi, designed to expand the reach and ensure the continuity of the event experience for all visitors and participants.\n\nThis app serves as a digital solution that allows the Nusatic event—which takes place only three days a year—to remain accessible and engaging at any time. 🗓️ With Nusatic App, users can perform various essential activities such as 🎟️ purchasing and redeeming event tickets digitally, ℹ️ accessing complete event schedules and participant information, and browsing 🛒 a marketplace of featured products sold by official event sellers.\n\nUnlike general marketplaces, every product available on Nusatic App is offered by ✅ trusted sellers who have officially joined the Nusatic event. This ensures product authenticity 🔍 and quality, providing buyers with greater security 🔒 and confidence.\n\nWith the support of modern technology, Nusatic App not only extends the event's presence into the digital realm 🌐 but also brings convenience 🤝, comfort 📲, and seamless year-round interaction between organizers, sellers, and visitors — all in one integrated platform. 💡",
      'nusatic_tech_desc':
          "This project is built using Flutter for the Apps and Laravel for the Panels! 🌟 With a clean interface and smooth animations, the app delivers an intuitive and interactive user experience. 💫 It uses GETX for efficient and responsive data management 🛠️, and API integration to enhance overall functionality. Authentication is handled via JWT for secure access and data protection 🔐, along with Xendit integration.",

      // Contact
      'contact_subtitle': "Let's talk about your project",
      'email_hint': 'Your Mail',
      'subject_hint': 'How I Can Help You',
      'message_hint': 'Message',
      'send_btn': 'Send Message',
      'success_title': 'Message Sent Successfully!',
      'success_desc':
          "Thank you for contacting us. We'll get back to you soon.",
      'send_another': 'Send Another Message',

      // Footer
      'footer_rights': 'All rights reserved.',
      'footer_crafted': 'Crafted with 🔥 and Flutter',

      // Language toggle
      'lang_en': 'EN',
      'lang_id': 'ID',

      // --- Skill Model ---
      'skill_flutter_desc': 'Cross-platform UI framework for building natively compiled apps from a single codebase',
      'skill_dart_desc': 'Client-optimized programming language for fast apps on any platform',
      'skill_firebase_desc': 'Backend-as-a-Service platform providing authentication, database, hosting, and more',
      'skill_laravel_desc': 'PHP web framework with elegant syntax for building robust web applications',
      'skill_php_desc': 'Server-side scripting language for dynamic web development',
      'skill_python_desc': 'Versatile programming language for web, data science, and automation',
      'skill_sqlite_desc': 'Lightweight embedded relational database engine',
      'skill_mysql_desc': 'Popular open-source relational database management system',
      'skill_git_desc': 'Distributed version control system for tracking code changes',
      'skill_github_desc': 'Code hosting platform with collaboration and CI/CD tools',
      'skill_gitlab_desc': 'DevOps platform for source code management and CI/CD pipelines',
      'skill_figma_desc': 'Cloud-based UI/UX design tool for collaborative interface design',
      'skill_android_studio_desc': 'Official IDE for Android development based on IntelliJ',
      'skill_vscode_desc': 'Lightweight code editor with extensive extension ecosystem',
      'skill_postman_desc': 'API development platform for testing and documenting APIs',

      // --- Experience Model ---
      'exp_0_jobs': 'Flutter Mobile Developer',
      'exp_0_p_0':
          'Managed and developed multiple mobile application projects, successfully launching three apps on the Play Store.',
      'exp_0_p_1':
          'Led the development of a website using Flutter, integrating cross-platform functionality for enhanced performance.',
      'exp_0_p_2':
          'Engineered backend integrations with Firebase and microservices built with Node.js, deployed seamlessly on AWS.',
      'exp_0_p_3':
          'Demonstrated collaboration skills within a cross-functional team environment, ensuring timely project delivery.',
      'exp_1_jobs': 'Flutter Mobile Developer',
      'exp_1_p_0':
          'Designed and implemented MEDKIT two apps, a mobile e-commerce application aimed at simplifying medical appointments and consultations.',
      'exp_1_p_1':
          'Developed features for customers to book appointments, consult with doctors, and order hospital services online.',
      'exp_1_p_2':
          'Built an admin panel to manage products, services, and user accounts.',
      'exp_1_p_3':
          'Used Flutter for mobile development and Firebase for database management.',
      'exp_1_p_4':
          'Provided detailed project documentation and a video demonstration for stakeholders.',

      // --- Project Model ---
      'proj_0_p_0':
          'Absensiku is an application that is suitable for companies in managing employee attendance. This application is designed in such a way as to make it easier to check all employee activities with several features including.',
      'proj_0_p_1':
          'For employees : Checking attendance with valid location',
      'proj_0_p_2':
          'Skills : Flutter, GetX , RestAPI, Firebase , Bloc',
      'proj_1_p_0':
          'Propertiku is an application made to make it easier to apply for mortgages. You can apply for a mortgage purchase by entering your personal data and files requested for submission through this application, then you can monitor the application process until you know the application has been accepted or rejected without having to contact the bank manually.',
      'proj_1_p_1':
          'Skills : Flutter, GetX , RestAPI, Firebase , Bloc',
      'proj_2_p_0':
          'Propertiku Bank is a version of the Propertiku application for banks that aims to make it easier to check, evaluate and process mortgage applications. With this application, the Bank can more easily receive and revise data, provide assessments in the selection process, and send proposals to users',
      'proj_2_p_1':
          'Skills : Flutter, GetX , RestAPI, Firebase , Bloc',
      'proj_3_p_0':
          'MEDKIT is a mobile-based application designed to facilitate the buying and selling of products and services offered by our partners. This process operates on an E-Commerce concept, allowing customers to browse and place orders for products or services through the available features within the app.',
      'proj_3_p_1':
          'The system aims to save time and costs in reaching individuals, attract more new customers, simplify consultations with doctors, make it easier to find treatment options, and streamline the process of booking appointments or registering for medical services.',
      'proj_3_p_2':
          'Skills : Flutter, GetX , RestAPI, Firebase',
      'proj_4_p_0':
          'MEDKIT ADMIN is a platform designed to efficiently manage products, services, and other operational features, providing seamless administration for partners and ensuring smooth integration with the MEDKIT mobile application.',
      'proj_4_p_1':
          'Skills : Flutter, GetX , RestAPI, Firebase',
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
      'section_skills': 'Keahlian',
      'section_experience': 'Pengalaman',
      'section_project': 'Proyek',
      'section_latest_app': 'Aplikasi Terbaru Saya',
      'section_contact': 'Hubungi Kami',
      'skills_subtitle':
          'Keahlian, alat, dan teknologi yang saya kuasai:',

      // Hero
      'hero_title_small': "HALO, Saya \nAria Desta 👋",
      'hero_title_large': "HALO, Saya Aria Desta 👋",
      'hero_description':
          "Saya seorang Full stack developer yang berspesialisasi dalam Flutter dan Laravel. Menciptakan pengalaman digital yang luar biasa dengan aplikasi yang cepat, mudah diakses, dan memukau secara visual. Mari kita bangun sesuatu yang menakjubkan bersama.",

      // About
      'about_me_text':
          "Sebagai lulusan baru yang berfokus pada pengembangan mobile Flutter, saya telah menjelajahi dunia pemrograman sejak 2019. Saya memandang coding sebagai bentuk seni kreatif 🎨, yang memungkinkan saya membangun solusi digital inovatif.\n\nPada tahun 2022, saya memulai perjalanan profesional sebagai Flutter developer 🚀, mendapatkan pengalaman berharga melalui magang di RS Citra Husada Jember dan kemudian bekerja di PT Andalan Solusi Cemerlang.\n\nSaya terpesona oleh kekuatan Flutter dalam menciptakan aplikasi lintas platform yang menakjubkan dari satu basis kode 💡. Kerangka kerja serbaguna ini memungkinkan pengembang untuk membangun aplikasi untuk Android, iOS, web, Windows, macOS, Linux, dan bahkan perangkat tertanam 🌍. Untuk melengkapi keterampilan frontend saya, saya juga mahir dalam pengembangan backend menggunakan Laravel, sebuah framework yang tangguh untuk membangun aplikasi web yang efisien dan aman 🔒.\n\nTujuan utama saya adalah memberikan pengalaman pengguna yang luar biasa melalui desain yang intuitif dan responsif ✨. Namun, saya tidak berhenti di sini; saya selalu bersemangat untuk mempelajari teknologi baru 📚, beradaptasi dengan tren industri, dan membina komunikasi yang efektif 🤝. Saya berkomitmen untuk menciptakan solusi inovatif yang memberikan dampak positif 💪.\n\nUntuk berbagi pengetahuan dan menginspirasi orang lain, saya mulai mendokumentasikan proyek saya di Instagram 📸. Meskipun masih dalam tahap awal, saya percaya pada perbaikan dan pembelajaran berkelanjutan 🔄.\n\nSaya sangat bersemangat untuk berkolaborasi dalam proyek baru dan menciptakan sesuatu yang menakjubkan bersama! 🚀💻🎉",

      // Latest App
      'latest_date': 'Okt 2024 ~ Sekarang',
      'tech_used': 'Teknologi yang digunakan :',
      'tech_frontend': 'Frontend',
      'tech_backend': 'Backend',
      'tech_api': 'Dokumentasi API',
      'tech_database': 'Database',
      'tech_payment': 'Payment Gateway',
      'tech_video': 'Video Demo Aplikasi',
      'cuan_desc':
          "Cuan adalah aplikasi dompet digital 💳 yang menawarkan berbagai layanan keuangan, termasuk pembayaran elektronik 💸, transfer uang 🔄, isi ulang pulsa 📱, pembayaran tagihan 🧾, dan transaksi QRIS untuk kebutuhan offline 🛒. Dirancang untuk menyederhanakan aktivitas keuangan, Cuan memastikan transaksi yang aman 🔒 melalui teknologi enkripsi canggih.",
      'cuan_tech_desc':
          "Proyek ini dibangun menggunakan Flutter! 🌟 Dengan antarmuka sederhana dan animasi yang halus, ia menawarkan pengalaman pengguna yang mulus dan interaktif. 💫 Dibangun menggunakan pola BLoC untuk penanganan data yang efisien dan responsivitas 🛠️, serta integrasi API untuk meningkatkan fungsionalitas. Autentikasi didukung oleh JWT untuk akses aman dan perlindungan data 🔐, dan integrasi Midtrans memastikan proses transaksi yang aman. 💳🔒",

      // Latest Project
      'section_latest_project': 'Proyek Terbaru Saya',
      'nusatic_date': 'Jan 2025 ~ Sekarang',
      'nusatic_desc':
          "Nusatic App 📱 merupakan aplikasi resmi dari event Nusatic Nusapet dari PT Akuatik Flona Nusantara Kreasi, dirancang untuk memperluas jangkauan serta keberlanjutan pengalaman event bagi seluruh pengunjung maupun peserta.\n\nAplikasi ini hadir sebagai solusi digital agar event Nusatic, yang hanya berlangsung selama 3 hari dalam setahun, dapat tetap diakses dan dinikmati kapan saja. 🗓️ Melalui Nusatic App, pengguna dapat melakukan berbagai aktivitas penting seperti 🎟️ pembelian dan penukaran tiket secara digital, ℹ️ mengakses informasi lengkap seputar agenda dan peserta event, serta menjelajahi 🛒 marketplace yang menjual produk-produk unggulan dari seller resmi yang berpartisipasi langsung dalam event Nusatic.\n\nBerbeda dengan marketplace umum lainnya, setiap produk yang tersedia di Nusatic App didukung oleh ✅ seller terpercaya yang telah bergabung di event Nusatic. Hal ini memastikan keaslian 🔍 (originalitas) dan kualitas produk, memberikan rasa aman 🔒 dan keyakinan lebih bagi para pembeli.\n\nDengan dukungan teknologi ini, Nusatic App tidak hanya memperpanjang usia event ke ranah digital 🌐, tetapi juga menghadirkan kemudahan 🤝, kenyamanan 📲, dan kesinambungan interaksi antara penyelenggara, seller, dan pengunjung sepanjang tahun dalam satu platform terintegrasi. 💡",
      'nusatic_tech_desc':
          "Proyek ini dibangun menggunakan Flutter untuk Apps dan Laravel untuk Panels ! 🌟 Dengan antarmuka yang sederhana dan animasi yang halus, aplikasi ini menawarkan pengalaman pengguna yang mulus dan interaktif. 💫 Menggunakan GETX untuk pengelolaan data yang efisien dan responsif 🛠️, serta integrasi API untuk meningkatkan fungsionalitas. Autentikasi menggunakan JWT untuk akses yang aman dan perlindungan data 🔐, serta integrasi Xendit untuk proses transaksi yang aman. 💳🔒",

      // Contact
      'contact_subtitle': 'Mari bicarakan proyek Anda',
      'email_hint': 'Email Anda',
      'subject_hint': 'Bagaimana Saya Bisa Membantu',
      'message_hint': 'Pesan',
      'send_btn': 'Kirim Pesan',
      'success_title': 'Pesan Berhasil Dikirim!',
      'success_desc':
          'Terima kasih telah menghubungi kami. Kami akan segera menghubungi Anda.',
      'send_another': 'Kirim Pesan Lain',

      // Footer
      'footer_rights': 'Hak cipta dilindungi.',
      'footer_crafted': 'Dibuat dengan 🔥 dan Flutter',

      // Language toggle
      'lang_en': 'EN',
      'lang_id': 'ID',

      // --- Skill Model ---
      'skill_flutter_desc': 'Framework UI lintas platform untuk membangun aplikasi yang dikompilasi secara native dari satu basis kode',
      'skill_dart_desc': 'Bahasa pemrograman yang dioptimalkan untuk aplikasi cepat di berbagai platform',
      'skill_firebase_desc': 'Platform Backend-as-a-Service yang menyediakan autentikasi, database, hosting, dan lainnya',
      'skill_laravel_desc': 'Framework web PHP dengan sintaksis elegan untuk membangun aplikasi web yang tangguh',
      'skill_php_desc': 'Bahasa skrip sisi server untuk pengembangan web dinamis',
      'skill_python_desc': 'Bahasa pemrograman serbaguna untuk web, sains data, dan otomasi',
      'skill_sqlite_desc': 'Mesin basis data relasional ringan yang tertanam',
      'skill_mysql_desc': 'Sistem manajemen basis data relasional open-source populer',
      'skill_git_desc': 'Sistem kontrol versi terdistribusi untuk melacak perubahan kode',
      'skill_github_desc': 'Platform hosting kode dengan alat kolaborasi dan CI/CD',
      'skill_gitlab_desc': 'Platform DevOps untuk manajemen kode sumber dan pipeline CI/CD',
      'skill_figma_desc': 'Alat desain UI/UX berbasis cloud untuk desain antarmuka kolaboratif',
      'skill_android_studio_desc': 'IDE resmi untuk pengembangan Android berbasis IntelliJ',
      'skill_vscode_desc': 'Editor kode ringan dengan ekosistem ekstensi yang luas',
      'skill_postman_desc': 'Platform pengembangan API untuk menguji dan mendokumentasikan API',

      // --- Experience Model ---
      'exp_0_jobs': 'Flutter Mobile Developer',
      'exp_0_p_0':
          'Mengelola dan mengembangkan berbagai proyek aplikasi mobile, berhasil meluncurkan tiga aplikasi di Play Store.',
      'exp_0_p_1':
          'Memimpin pengembangan website menggunakan Flutter, mengintegrasikan fungsionalitas lintas platform untuk performa yang lebih baik.',
      'exp_0_p_2':
          'Mengintegrasikan backend dengan Firebase dan mikroservis menggunakan Node.js, yang di-deploy di AWS.',
      'exp_0_p_3':
          'Berkolaborasi dalam tim lintas fungsi, memastikan pengiriman proyek tepat waktu.',
      'exp_1_jobs': 'Flutter Mobile Developer',
      'exp_1_p_0':
          'Merancang dan mengimplementasikan MEDKIT, aplikasi e-commerce mobile untuk menyederhanakan janji medis dan konsultasi.',
      'exp_1_p_1':
          'Mengembangkan fitur untuk pemesanan janji, konsultasi dokter, dan pemesanan layanan rumah sakit secara online.',
      'exp_1_p_2':
          'Membangun panel admin untuk mengelola produk, layanan, dan akun pengguna.',
      'exp_1_p_3':
          'Menggunakan Flutter untuk pengembangan mobile dan Firebase untuk manajemen database.',
      'exp_1_p_4':
          'Menyediakan dokumentasi proyek dan demonstrasi video untuk pemangku kepentingan.',

      // --- Project Model ---
      'proj_0_p_0':
          'Absensiku adalah aplikasi yang cocok untuk perusahaan dalam mengelola kehadiran karyawan. Aplikasi ini dirancang untuk memudahkan pemeriksaan semua aktivitas karyawan dengan beberapa fitur.',
      'proj_0_p_1':
          'Untuk karyawan: Memeriksa kehadiran dengan lokasi yang valid',
      'proj_0_p_2':
          'Keahlian: Flutter, GetX, RestAPI, Firebase, Bloc',
      'proj_1_p_0':
          'Propertiku adalah aplikasi yang dibuat untuk memudahkan pengajuan KPR. Anda dapat mengajukan pembelian rumah dengan memasukkan data pribadi dan file yang diminta, lalu memantau proses pengajuan hingga diterima atau ditolak tanpa harus menghubungi bank secara manual.',
      'proj_1_p_1':
          'Keahlian: Flutter, GetX, RestAPI, Firebase, Bloc',
      'proj_2_p_0':
          'Propertiku Bank adalah versi aplikasi Propertiku untuk bank yang bertujuan memudahkan pemeriksaan, evaluasi, dan pemrosesan pengajuan KPR. Dengan aplikasi ini, bank dapat menerima dan merevisi data, memberikan penilaian, dan mengirim proposal ke pengguna.',
      'proj_2_p_1':
          'Keahlian: Flutter, GetX, RestAPI, Firebase, Bloc',
      'proj_3_p_0':
          'MEDKIT adalah aplikasi berbasis mobile yang dirancang untuk memfasilitasi jual beli produk dan layanan yang ditawarkan oleh mitra. Proses ini beroperasi dengan konsep E-Commerce, memungkinkan pelanggan untuk melihat dan memesan produk atau layanan melalui fitur yang tersedia.',
      'proj_3_p_1':
          'Sistem ini bertujuan menghemat waktu dan biaya, menarik lebih banyak pelanggan baru, menyederhanakan konsultasi dengan dokter, memudahkan pencarian opsi perawatan, dan menyederhanakan proses pendaftaran layanan medis.',
      'proj_3_p_2':
          'Keahlian: Flutter, GetX, RestAPI, Firebase',
      'proj_4_p_0':
          'MEDKIT ADMIN adalah platform yang dirancang untuk mengelola produk, layanan, dan fitur operasional lainnya secara efisien, menyediakan administrasi yang lancar bagi mitra dan memastikan integrasi yang mulus dengan aplikasi mobile MEDKIT.',
      'proj_4_p_1':
          'Keahlian: Flutter, GetX, RestAPI, Firebase',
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
