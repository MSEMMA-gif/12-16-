<!DOCTYPE html>
<html lang="vi" class="h-full">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
  <title>Đua Top Từ Vựng Tiếng Anh - Sport, Time, Toys, Transport & Weather</title>
  
  <meta name="apple-mobile-web-app-capable" content="yes">
  <meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
  <meta name="theme-color" content="#0f172a">
  
  <!-- Tailwind CSS -->
  <script src="https://cdn.tailwindcss.com"></script>
  <!-- FontAwesome Icons -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
  <!-- Canvas Confetti -->
  <script src="https://cdn.jsdelivr.net/npm/canvas-confetti@1.6.0/dist/confetti.browser.min.js"></script>

  <style>
    @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&display=swap');
    
    body {
      font-family: 'Plus Jakarta Sans', sans-serif;
      touch-action: manipulation;
      -webkit-tap-highlight-color: transparent;
    }

    .perspective-1000 { perspective: 1000px; }
    .transform-style-3d { transform-style: preserve-3d; }
    .backface-hidden { backface-visibility: hidden; }
    .rotate-y-180 { transform: rotateY(180deg); }

    .custom-scrollbar::-webkit-scrollbar { width: 4px; height: 4px; }
    .custom-scrollbar::-webkit-scrollbar-track { background: rgba(255,255,255,0.05); }
    .custom-scrollbar::-webkit-scrollbar-thumb { background: rgba(255,255,255,0.2); border-radius: 4px; }

    @keyframes shake {
      0%, 100% { transform: translateX(0); }
      20%, 60% { transform: translateX(-8px); }
      40%, 80% { transform: translateX(8px); }
    }
    .shake { animation: shake 0.4s ease-in-out; }
  </style>
</head>
<body class="bg-slate-950 text-slate-100 min-h-screen flex flex-col justify-between selection:bg-amber-500 selection:text-slate-950">

  <!-- TOP HEADER -->
  <header class="bg-slate-900/90 backdrop-blur-md border-b border-slate-800 sticky top-0 z-40 px-4 py-3">
    <div class="max-w-md mx-auto flex items-center justify-between">
      <div class="flex items-center space-x-3">
        <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-amber-500 to-orange-500 flex items-center justify-center font-black text-slate-950 text-lg shadow-lg shadow-orange-500/20">
          🏆
        </div>
        <div>
          <h1 class="font-extrabold text-sm text-amber-400 uppercase tracking-wider">Vocab Arena 4</h1>
          <div id="userBadge" class="text-xs text-slate-300 font-semibold flex items-center gap-1">
            <span id="displayStudentName">Khách</span>
            <span class="text-slate-500">•</span>
            <span id="displayStudentClass" class="text-slate-400">Chưa nhập</span>
            <button onclick="openLoginModal()" class="ml-1 text-amber-400 hover:text-amber-300 underline text-[10px]">
              (Đổi)
            </button>
          </div>
        </div>
      </div>

      <!-- Quick Stats & Teacher Portal Toggle -->
      <div class="flex items-center space-x-2">
        <div class="bg-slate-800/80 border border-slate-700/50 rounded-lg px-2.5 py-1 text-center">
          <div class="text-[10px] text-slate-400 uppercase font-bold">Đã thuộc</div>
          <div id="headerMasteredCount" class="text-xs font-black text-emerald-400">0/250</div>
        </div>
        <button onclick="openTeacherAdmin()" class="bg-amber-500/10 border border-amber-500/30 text-amber-400 p-2 rounded-lg hover:bg-amber-500/20 active:scale-95 transition" title="Góc Giáo Viên">
          <i class="fa-solid fa-user-gear text-sm"></i>
        </button>
      </div>
    </div>
  </header>

  <!-- MAIN CONTAINER -->
  <main class="flex-1 max-w-md w-full mx-auto p-4 pb-24 flex flex-col justify-start">

    <!-- ZALO NOTICE -->
    <div id="zaloNotice" class="hidden bg-amber-500/10 border border-amber-500/30 rounded-xl p-2.5 mb-3 text-xs text-amber-300 flex items-center justify-between">
      <span>💡 Bấm <b>⋮</b> chọn <b>"Mở bằng Chrome/Safari"</b> để lưu tiến độ tốt nhất!</span>
      <button onclick="document.getElementById('zaloNotice').remove()" class="text-amber-400 font-bold ml-2">✕</button>
    </div>

    <!-- MASTERY PROGRESS BAR -->
    <div class="bg-slate-900 border border-slate-800 rounded-2xl p-3 mb-4">
      <div class="flex justify-between items-center text-xs font-bold mb-1.5">
        <span class="text-slate-300 flex items-center gap-1.5">
          <i class="fa-solid fa-circle-check text-emerald-400"></i> Tiến độ thuộc bài (Tự động lưu)
        </span>
        <span id="masteryPercentText" class="text-emerald-400">0%</span>
      </div>
      <div class="w-full bg-slate-800 rounded-full h-2.5 overflow-hidden">
        <div id="masteryProgressBar" class="bg-gradient-to-r from-emerald-500 to-teal-400 h-2.5 rounded-full transition-all duration-500" style="width: 0%"></div>
      </div>
    </div>

    <!-- CATEGORY FILTER SELECTOR (5 CHỦ ĐỀ MỚI) -->
    <div class="flex gap-1.5 overflow-x-auto pb-3 custom-scrollbar text-xs font-bold">
      <button onclick="selectMainCategory('all')" id="catbtn-all" class="cat-filter-btn active bg-amber-500 text-slate-950 px-3 py-1.5 rounded-xl whitespace-nowrap shadow-sm">Tất cả (250)</button>
      <button onclick="selectMainCategory('Thể thao & Giải trí')" id="catbtn-sport" class="cat-filter-btn bg-slate-900 text-slate-300 border border-slate-800 px-3 py-1.5 rounded-xl whitespace-nowrap">⚽ Thể thao & Giải trí</button>
      <button onclick="selectMainCategory('Thời gian')" id="catbtn-time" class="cat-filter-btn bg-slate-900 text-slate-300 border border-slate-800 px-3 py-1.5 rounded-xl whitespace-nowrap">⏰ Thời gian</button>
      <button onclick="selectMainCategory('Đồ chơi')" id="catbtn-toys" class="cat-filter-btn bg-slate-900 text-slate-300 border border-slate-800 px-3 py-1.5 rounded-xl whitespace-nowrap">🧸 Đồ chơi</button>
      <button onclick="selectMainCategory('Phương tiện')" id="catbtn-transport" class="cat-filter-btn bg-slate-900 text-slate-300 border border-slate-800 px-3 py-1.5 rounded-xl whitespace-nowrap">🚀 Phương tiện</button>
      <button onclick="selectMainCategory('Thời tiết')" id="catbtn-weather" class="cat-filter-btn bg-slate-900 text-slate-300 border border-slate-800 px-3 py-1.5 rounded-xl whitespace-nowrap">🌦️ Thời tiết</button>
    </div>

    <!-- TAB 1: FLASHCARDS -->
    <section id="tab-flashcards" class="tab-content flex flex-col gap-4">
      <div class="flex justify-between items-center bg-slate-900 p-2.5 rounded-xl border border-slate-800 gap-2">
        <button onclick="shuffleCards()" class="text-xs font-bold text-amber-400 hover:text-amber-300 flex items-center gap-1 bg-amber-500/10 px-2.5 py-1 rounded-lg border border-amber-500/20">
          <i class="fa-solid fa-shuffle"></i> Trộn thẻ
        </button>
        <label class="inline-flex items-center cursor-pointer">
          <input type="checkbox" id="onlyUnmasteredToggle" onchange="toggleFilterUnmastered()" class="sr-only peer">
          <div class="w-9 h-5 bg-slate-700 peer-focus:outline-none rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:border-slate-300 after:border after:rounded-full after:h-4 after:w-4 after:transition-all peer-checked:bg-amber-500 relative"></div>
          <span class="ml-2 text-xs font-bold text-slate-300">Chỉ từ chưa thuộc</span>
        </label>
      </div>

      <div class="perspective-1000 w-full h-72">
        <div id="flashcard" onclick="flipCard()" class="w-full h-full relative transform-style-3d transition-transform duration-500 cursor-pointer shadow-2xl rounded-3xl">
          <!-- Front Side -->
          <div class="absolute inset-0 bg-gradient-to-b from-slate-900 to-slate-800 border-2 border-slate-700/80 rounded-3xl p-6 flex flex-col justify-between items-center backface-hidden">
            <div class="w-full flex justify-between items-center text-xs font-bold text-slate-400">
              <span id="fcCategory" class="bg-slate-800 px-3 py-1 rounded-full border border-slate-700">Chủ đề</span>
              <span id="fcNumber">1/250</span>
            </div>
            <div class="text-center my-auto px-2">
              <div class="text-xs font-bold text-amber-400 uppercase tracking-widest mb-1">Tiếng Việt</div>
              <div id="fcVietnamese" class="text-2xl sm:text-3xl font-black text-white drop-shadow-md">Nghĩa tiếng Việt</div>
              <div class="text-xs text-slate-400 mt-3 flex items-center justify-center gap-1">
                <i class="fa-solid fa-rotate text-amber-400"></i> Chạm để xem Tiếng Anh
              </div>
            </div>
            <div class="w-full flex justify-center">
              <span id="fcStatusBadge" class="text-xs font-bold px-3 py-1 rounded-full bg-slate-800 text-slate-400">Chưa thuộc</span>
            </div>
          </div>

          <!-- Back Side -->
          <div class="absolute inset-0 bg-gradient-to-b from-amber-950/40 via-slate-900 to-slate-900 border-2 border-amber-500/50 rounded-3xl p-6 flex flex-col justify-between items-center backface-hidden rotate-y-180">
            <div class="w-full flex justify-between items-center">
              <span class="text-xs font-bold text-amber-400 bg-amber-500/10 border border-amber-500/20 px-3 py-1 rounded-full">Tiếng Anh</span>
              <button onclick="event.stopPropagation(); speakCurrentWord();" class="w-9 h-9 rounded-full bg-amber-500 text-slate-950 flex items-center justify-center hover:scale-110 active:scale-95 transition shadow-lg shadow-amber-500/30">
                <i class="fa-solid fa-volume-high"></i>
              </button>
            </div>
            <div class="text-center my-auto px-2">
              <div id="fcEnglish" class="text-2xl sm:text-3xl font-black text-amber-400 tracking-wide">English Word</div>
              <div id="fcAltHint" class="text-xs font-semibold text-slate-400 mt-1.5"></div>
            </div>
            <div class="text-xs text-slate-400">Chạm để lật lại</div>
          </div>
        </div>
      </div>

      <div class="grid grid-cols-2 gap-3 mt-1">
        <button id="btnMarkUnmastered" onclick="setMasteryStatus(false)" class="py-3 px-4 rounded-xl font-bold text-sm bg-slate-800 border border-rose-500/30 text-rose-400 hover:bg-rose-500/10 active:scale-95 transition flex items-center justify-center gap-2">
          <i class="fa-solid fa-xmark text-lg"></i> Ôn lại (Chưa thuộc)
        </button>
        <button id="btnMarkMastered" onclick="setMasteryStatus(true)" class="py-3 px-4 rounded-xl font-bold text-sm bg-emerald-500 text-slate-950 shadow-lg shadow-emerald-500/20 hover:bg-emerald-400 active:scale-95 transition flex items-center justify-center gap-2">
          <i class="fa-solid fa-check text-lg"></i> Đã thuộc bài ✅
        </button>
      </div>

      <div class="flex justify-between items-center gap-3">
        <button onclick="prevCard()" class="flex-1 py-3 rounded-xl bg-slate-800 border border-slate-700 text-slate-200 font-bold text-sm hover:bg-slate-700 active:scale-95 transition flex items-center justify-center gap-2">
          <i class="fa-solid fa-arrow-left"></i> Câu trước
        </button>
        <button onclick="nextCard()" class="flex-1 py-3 rounded-xl bg-amber-500 text-slate-950 font-extrabold text-sm shadow-lg shadow-amber-500/20 hover:bg-amber-400 active:scale-95 transition flex items-center justify-center gap-2">
          Câu tiếp <i class="fa-solid fa-arrow-right"></i>
        </button>
      </div>
    </section>

    <!-- TAB 2: MULTIPLE CHOICE QUIZ -->
    <section id="tab-quiz" class="tab-content hidden flex flex-col gap-4">
      <div class="bg-slate-900 border border-slate-800 p-3.5 rounded-2xl flex items-center justify-between">
        <div>
          <div class="text-[10px] uppercase font-bold text-slate-400">Thời gian</div>
          <div id="quizTimer" class="text-xl font-black text-amber-400">12s</div>
        </div>
        <div class="text-center">
          <div class="text-[10px] uppercase font-bold text-slate-400">Chuỗi Combo</div>
          <div id="quizStreak" class="text-xl font-black text-orange-500">🔥 0</div>
        </div>
        <div class="text-right">
          <div class="text-[10px] uppercase font-bold text-slate-400">Điểm trận</div>
          <div id="quizScore" class="text-xl font-black text-emerald-400">0</div>
        </div>
      </div>

      <div class="bg-gradient-to-b from-slate-900 to-slate-800 border-2 border-slate-700/80 rounded-3xl p-6 text-center shadow-xl">
        <span id="quizCategory" class="bg-slate-800 text-slate-400 text-[10px] font-bold px-3 py-1 rounded-full uppercase border border-slate-700">Trắc nghiệm</span>
        <div class="text-xs font-bold text-amber-400 uppercase tracking-widest mt-4">Từ này tiếng Anh là gì?</div>
        <div id="quizQuestion" class="text-2xl sm:text-3xl font-black text-white my-4">Thể thao</div>
      </div>

      <div id="quizOptions" class="grid grid-cols-1 gap-2.5"></div>
    </section>

    <!-- TAB 3: TYPING CHALLENGE -->
    <section id="tab-typing" class="tab-content hidden flex flex-col gap-4">
      <div class="bg-slate-900 border border-slate-800 p-3.5 rounded-2xl flex items-center justify-between">
        <div>
          <div class="text-[10px] uppercase font-bold text-slate-400">Thời gian</div>
          <div id="typingTimer" class="text-xl font-black text-amber-400">20s</div>
        </div>
        <div class="text-center">
          <div class="text-[10px] uppercase font-bold text-slate-400">Chuỗi Combo</div>
          <div id="typingStreak" class="text-xl font-black text-orange-500">🔥 0</div>
        </div>
        <div class="text-right">
          <div class="text-[10px] uppercase font-bold text-slate-400">Điểm Viết</div>
          <div id="typingScore" class="text-xl font-black text-emerald-400">0</div>
        </div>
      </div>

      <div id="typingCardContainer" class="bg-gradient-to-b from-slate-900 to-slate-800 border-2 border-slate-700/80 rounded-3xl p-6 text-center shadow-xl space-y-3">
        <div class="flex justify-between items-center">
          <span id="typingCategory" class="bg-slate-800 text-slate-400 text-[10px] font-bold px-3 py-1 rounded-full uppercase border border-slate-700">Kiểm tra viết từ</span>
          <button onclick="speakTypingHint()" class="text-amber-400 hover:text-amber-300 text-xs font-bold flex items-center gap-1">
            <i class="fa-solid fa-volume-high"></i> Nghe gợi ý
          </button>
        </div>
        
        <div class="text-xs font-bold text-amber-400 uppercase tracking-widest pt-2">Hãy gõ chính xác từ tiếng Anh:</div>
        <div id="typingQuestion" class="text-2xl sm:text-3xl font-black text-white">Thể thao</div>
        <div id="typingLengthHint" class="text-xs text-slate-400 font-semibold">Gợi ý: 5 chữ cái</div>

        <div class="pt-3">
          <input type="text" id="typingInput" autocomplete="off" autocorrect="off" autocapitalize="off" spellcheck="false" placeholder="Nhập từ tiếng Anh vào đây..." class="w-full px-4 py-3.5 bg-slate-950 border-2 border-amber-500/50 rounded-2xl text-center text-lg font-black text-amber-400 focus:outline-none focus:border-amber-400 placeholder-slate-600 transition">
        </div>

        <div id="typingFeedback" class="text-xs font-bold min-h-[20px] transition"></div>
      </div>

      <div class="grid grid-cols-2 gap-3">
        <button onclick="skipTypingQuestion()" class="py-3.5 px-4 rounded-xl font-bold text-sm bg-slate-800 text-slate-400 hover:bg-slate-700 active:scale-95 transition">
          Bỏ qua (-10pt)
        </button>
        <button onclick="checkTypingAnswer()" class="py-3.5 px-4 rounded-xl font-black text-sm bg-amber-500 text-slate-950 shadow-lg shadow-amber-500/20 hover:bg-amber-400 active:scale-95 transition flex items-center justify-center gap-2">
          Gửi đáp án <i class="fa-solid fa-paper-plane"></i>
        </button>
      </div>
    </section>

    <!-- TAB 4: DICTIONARY -->
    <section id="tab-dict" class="tab-content hidden flex flex-col gap-3">
      <div class="sticky top-16 bg-slate-950 pt-1 pb-2 z-20 space-y-2">
        <div class="relative">
          <i class="fa-solid fa-magnifying-glass absolute left-3.5 top-3.5 text-slate-500 text-sm"></i>
          <input type="text" id="dictSearch" oninput="renderDictList()" placeholder="Tìm kiếm từ tiếng Việt hoặc Anh..." class="w-full pl-10 pr-4 py-2.5 bg-slate-900 border border-slate-800 rounded-xl text-sm focus:outline-none focus:border-amber-500 text-white placeholder-slate-500">
        </div>
        <div class="flex gap-2 overflow-x-auto pb-1 text-xs no-scrollbar">
          <button onclick="filterDictCategory('all')" class="dict-cat-btn active bg-amber-500 text-slate-950 font-bold px-3 py-1.5 rounded-lg whitespace-nowrap">Tất cả</button>
          <button onclick="filterDictCategory('unmastered')" class="dict-cat-btn bg-slate-900 text-slate-300 font-bold px-3 py-1.5 rounded-lg border border-slate-800 whitespace-nowrap">Chưa thuộc</button>
          <button onclick="filterDictCategory('mastered')" class="dict-cat-btn bg-slate-900 text-slate-300 font-bold px-3 py-1.5 rounded-lg border border-slate-800 whitespace-nowrap">Đã thuộc</button>
        </div>
      </div>

      <div id="dictListContainer" class="flex flex-col gap-2"></div>
    </section>

    <!-- TAB 5: LEADERBOARD -->
    <section id="tab-leaderboard" class="tab-content hidden flex flex-col gap-4">
      <div class="bg-gradient-to-r from-amber-500/20 via-orange-500/20 to-amber-500/20 border border-amber-500/30 rounded-2xl p-4 text-center">
        <h2 class="text-base font-extrabold text-amber-400 uppercase tracking-wider">🏆 Bảng Xếp Hạng Lớp Học</h2>
        <p class="text-xs text-slate-300 mt-1">Hệ thống đồng bộ tự động dữ liệu thi đấu!</p>
      </div>

      <div class="bg-slate-900 border border-slate-800 rounded-2xl p-3">
        <div class="flex justify-between items-center text-xs font-bold text-slate-400 pb-2 border-b border-slate-800 px-2">
          <span>Hạng & Thí sinh</span>
          <span>Điểm cao nhất</span>
        </div>
        <div id="leaderboardList" class="flex flex-col gap-2 mt-2"></div>
      </div>
    </section>

  </main>

  <!-- NAVIGATION BAR -->
  <nav class="fixed bottom-0 left-0 right-0 bg-slate-900/95 backdrop-blur-lg border-t border-slate-800 z-40 pb-safe">
    <div class="max-w-md mx-auto grid grid-cols-5 h-16">
      <button onclick="switchTab('flashcards')" id="nav-flashcards" class="nav-btn active text-amber-400 flex flex-col items-center justify-center gap-1">
        <i class="fa-solid fa-clone text-base"></i>
        <span class="text-[9px] font-bold">Thẻ học</span>
      </button>
      <button onclick="switchTab('quiz')" id="nav-quiz" class="nav-btn text-slate-400 flex flex-col items-center justify-center gap-1">
        <i class="fa-solid fa-gamepad text-base"></i>
        <span class="text-[9px] font-bold">Trắc nghiệm</span>
      </button>
      <button onclick="switchTab('typing')" id="nav-typing" class="nav-btn text-slate-400 flex flex-col items-center justify-center gap-1">
        <i class="fa-solid fa-keyboard text-base"></i>
        <span class="text-[9px] font-bold">Viết từ</span>
      </button>
      <button onclick="switchTab('dict')" id="nav-dict" class="nav-btn text-slate-400 flex flex-col items-center justify-center gap-1">
        <i class="fa-solid fa-book-bookmark text-base"></i>
        <span class="text-[9px] font-bold">Sổ từ</span>
      </button>
      <button onclick="switchTab('leaderboard')" id="nav-leaderboard" class="nav-btn text-slate-400 flex flex-col items-center justify-center gap-1">
        <i class="fa-solid fa-trophy text-base"></i>
        <span class="text-[9px] font-bold">Đua top</span>
      </button>
    </div>
  </nav>

  <!-- STUDENT LOGIN MODAL -->
  <div id="loginModal" class="fixed inset-0 bg-slate-950/80 backdrop-blur-sm z-50 flex items-center justify-center p-4">
    <div class="bg-slate-900 border border-slate-800 rounded-3xl p-6 w-full max-w-sm shadow-2xl space-y-4">
      <div class="text-center space-y-1">
        <div class="w-12 h-12 bg-amber-500 text-slate-950 text-2xl font-black rounded-2xl flex items-center justify-center mx-auto mb-2 shadow-lg shadow-amber-500/20">🎮</div>
        <h3 class="text-lg font-extrabold text-white">Đăng Nhập Học Sinh</h3>
        <p class="text-xs text-slate-400">Nhập tên để lưu kết quả học tập & thi đua</p>
      </div>

      <div class="space-y-3">
        <div>
          <label class="text-xs font-bold text-slate-300 block mb-1">Họ và Tên học sinh:</label>
          <input type="text" id="inputStudentName" placeholder="Ví dụ: Nguyễn Văn An" class="w-full px-4 py-3 bg-slate-800 border border-slate-700 rounded-xl text-sm text-white focus:outline-none focus:border-amber-500">
        </div>
        <div>
          <label class="text-xs font-bold text-slate-300 block mb-1">Lớp:</label>
          <input type="text" id="inputStudentClass" placeholder="Ví dụ: Lớp 5A1" class="w-full px-4 py-3 bg-slate-800 border border-slate-700 rounded-xl text-sm text-white focus:outline-none focus:border-amber-500">
        </div>
      </div>

      <button onclick="saveStudentInfo()" class="w-full py-3.5 bg-amber-500 text-slate-950 font-black rounded-xl text-sm shadow-lg shadow-amber-500/20 hover:bg-amber-400 active:scale-95 transition">
        Bắt Đầu Học Bài
      </button>
    </div>
  </div>

  <!-- TEACHER ADMIN MODAL (MÃ PIN: 9999) -->
  <div id="teacherModal" class="fixed inset-0 bg-slate-950/90 backdrop-blur-md z-50 flex items-center justify-center p-4 hidden">
    <div class="bg-slate-900 border border-amber-500/40 rounded-3xl p-6 w-full max-w-sm shadow-2xl space-y-4 relative">
      <button onclick="closeTeacherAdmin()" class="absolute top-4 right-4 text-slate-400 hover:text-white">✕</button>
      
      <div class="text-center space-y-1">
        <div class="w-12 h-12 bg-amber-500 text-slate-950 text-2xl font-black rounded-2xl flex items-center justify-center mx-auto mb-2">🎓</div>
        <h3 class="text-lg font-extrabold text-amber-400">Góc Quản Lý Giáo Viên</h3>
        <p class="text-xs text-slate-400">Xem danh sách học sinh & kết quả trực tiếp</p>
      </div>

      <div id="teacherPinContainer" class="space-y-3">
        <input type="password" id="teacherPinInput" placeholder="Nhập mã PIN Giáo Viên" class="w-full px-4 py-3 bg-slate-800 border border-slate-700 rounded-xl text-sm text-white text-center focus:outline-none focus:border-amber-500">
        <button onclick="verifyTeacherPin()" class="w-full py-3 bg-amber-500 text-slate-950 font-bold rounded-xl text-sm hover:bg-amber-400">Xác Nhận PIN</button>
      </div>

      <div id="teacherContent" class="hidden space-y-3">
        <div class="bg-slate-800 p-3 rounded-xl border border-slate-700 text-xs space-y-1">
          <div class="flex justify-between">
            <span class="text-slate-400">Học sinh trên máy này:</span>
            <span id="teacherTotalStudents" class="font-bold text-amber-400">0 em</span>
          </div>
          <div class="flex justify-between">
            <span class="text-slate-400">Máy chủ Google Sheet:</span>
            <span id="teacherSheetStatus" class="font-bold text-emerald-400">Đã kết nối ✅</span>
          </div>
        </div>

        <a id="btnOpenGoogleSheet" href="#" target="_blank" class="w-full py-3 bg-emerald-500 text-slate-950 font-black rounded-xl text-sm flex items-center justify-center gap-2 hover:bg-emerald-400">
          <i class="fa-solid fa-file-excel"></i> Mở Bảng Google Sheet Chi Tiết
        </a>

        <button onclick="clearAllDataPrompt()" class="w-full py-2.5 bg-rose-500/20 text-rose-400 border border-rose-500/30 font-bold rounded-xl text-xs hover:bg-rose-500/30">
          Xóa Bộ Nhớ Đệm Trên Máy Này
        </button>
      </div>
    </div>
  </div>

  <!-- JAVASCRIPT APP CODE -->
  <script>
    // 1. LINK WEB APP API (Gửi điểm tự động về Google Sheets)
    const GOOGLE_SHEET_URL = "https://script.google.com/macros/s/AKfycbypljDW79mkKMEBKCQQq7jlB5Cud5wbxqMQosS_mcy1SFZyzRESPJna8LIMa-X5cXEL1g/exec";

    // 2. LINK FILE GOOGLE SHEET GỐC (Giáo viên mở xem bảng điểm)
    const GOOGLE_SHEET_VIEW_LINK = "https://docs.google.com/spreadsheets/d/11qD0PBgEgXQAMYKytACQI5nHUAIBxz7x_Fksoh5wSUE/edit";

    // BỘ TỪ VỰNG 250 TỪ (CHỦ ĐỀ 12 -> 16)
    const vocabData = [
      // --- 12. THỂ THAO & GIẢI TRÍ (SPORT & LEISURE) ---
      { id: 1, vi: "thể thao", en: "sport", cat: "Thể thao & Giải trí" },
      { id: 2, vi: "sở thích", en: "hobby", cat: "Thể thao & Giải trí" },
      { id: 3, vi: "cầu lông", en: "badminton", cat: "Thể thao & Giải trí" },
      { id: 4, vi: "bóng chày", en: "baseball", cat: "Thể thao & Giải trí" },
      { id: 5, vi: "bóng rổ", en: "basketball", cat: "Thể thao & Giải trí" },
      { id: 6, vi: "đi câu cá", en: "go fishing", cat: "Thể thao & Giải trí" },
      { id: 7, vi: "đi bơi", en: "go swimming", cat: "Thể thao & Giải trí" },
      { id: 8, vi: "chơi bóng đá", en: "play soccer", alt: ["play football"], cat: "Thể thao & Giải trí" },
      { id: 9, vi: "chơi cầu lông", en: "play badminton", cat: "Thể thao & Giải trí" },
      { id: 10, vi: "chơi quần vợt", en: "play tennis", cat: "Thể thao & Giải trí" },
      { id: 11, vi: "chơi khúc côn cầu", en: "play hockey", cat: "Thể thao & Giải trí" },
      { id: 12, vi: "ngày nghỉ / kỳ nghỉ", en: "holiday", cat: "Thể thao & Giải trí" },
      { id: 13, vi: "nhóm nhạc", en: "band", cat: "Thể thao & Giải trí" },
      { id: 14, vi: "đĩa CD", en: "CD", cat: "Thể thao & Giải trí" },
      { id: 15, vi: "máy phát CD", en: "CD player", cat: "Thể thao & Giải trí" },
      { id: 16, vi: "đĩa DVD", en: "DVD", cat: "Thể thao & Giải trí" },
      { id: 17, vi: "máy phát DVD", en: "DVD player", cat: "Thể thao & Giải trí" },
      { id: 18, vi: "thư điện tử", en: "email", cat: "Thể thao & Giải trí" },
      { id: 19, vi: "mạng internet", en: "internet", cat: "Thể thao & Giải trí" },
      { id: 20, vi: "trang web", en: "website", cat: "Thể thao & Giải trí" },
      { id: 21, vi: "thông điệp / tin nhắn", en: "message", cat: "Thể thao & Giải trí" },
      { id: 22, vi: "nhắn tin", en: "text", alt: ["text a message"], cat: "Thể thao & Giải trí" },
      { id: 23, vi: "kênh (ti vi)", en: "channel", cat: "Thể thao & Giải trí" },
      { id: 24, vi: "chương trình", en: "programme", alt: ["program"], cat: "Thể thao & Giải trí" },
      { id: 25, vi: "phim hoạt hình", en: "cartoon", cat: "Thể thao & Giải trí" },
      { id: 26, vi: "buổi hòa nhạc", en: "concert", cat: "Thể thao & Giải trí" },
      { id: 27, vi: "trượt tuyết (ski)", en: "ski", cat: "Thể thao & Giải trí" },
      { id: 28, vi: "nắm tuyết (để ném)", en: "snowball", cat: "Thể thao & Giải trí" },
      { id: 29, vi: "trượt ván tuyết", en: "snowboarding", cat: "Thể thao & Giải trí" },
      { id: 30, vi: "người tuyết", en: "snowman", cat: "Thể thao & Giải trí" },
      { id: 31, vi: "câu cá", en: "fishing", cat: "Thể thao & Giải
