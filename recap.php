<?php
declare(strict_types=1);

require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/includes/auth.php';
requireLogin();

$userId = (int) $_SESSION['user_id'];
$timezone = new DateTimeZone('Asia/Jakarta');
$today = new DateTimeImmutable('today', $timezone);
$monthInput = is_string($_GET['month'] ?? null) ? $_GET['month'] : '';
$dateInput = is_string($_GET['date'] ?? null) ? $_GET['date'] : '';
$monthStart = $today->modify('first day of this month')->setTime(0, 0);
$selectedDate = null;
$openDailyRecap = false;

if (preg_match('/^\d{4}-\d{2}$/D', $monthInput) === 1 && (int) substr($monthInput, 0, 4) >= 1000) {
    $requestedMonth = DateTimeImmutable::createFromFormat('!Y-m', $monthInput, $timezone);
    if ($requestedMonth !== false && $requestedMonth->format('Y-m') === $monthInput) {
        $monthStart = $requestedMonth;
    }
}

if (preg_match('/^\d{4}-\d{2}-\d{2}$/D', $dateInput) === 1 && (int) substr($dateInput, 0, 4) >= 1000) {
    $requestedDate = DateTimeImmutable::createFromFormat('!Y-m-d', $dateInput, $timezone);
    if ($requestedDate !== false && $requestedDate->format('Y-m-d') === $dateInput) {
        $selectedDate = $requestedDate;
        $monthStart = $requestedDate->modify('first day of this month')->setTime(0, 0);
        $openDailyRecap = true;
    }
}

if ($selectedDate === null && $monthStart->format('Y-m') === $today->format('Y-m')) {
    $selectedDate = $today;
}

$monthEnd = $monthStart->modify('+1 month');
$previousMonth = $monthStart->modify('-1 month');
$nextMonth = $monthStart->modify('+1 month');
$selectedDateKey = $selectedDate?->format('Y-m-d');
$moodLabels = [
    'happy' => ['label' => 'Happy'],
    'good' => ['label' => 'Good'],
    'okay' => ['label' => 'Okay'],
    'sad' => ['label' => 'Sad'],
    'stressed' => ['label' => 'Stressed'],
];

$statement = $pdo->prepare('SELECT COUNT(*) FROM moods WHERE user_id = ?');
$statement->execute([$userId]);
$moods = (int) $statement->fetchColumn();

$statement = $pdo->prepare('SELECT COUNT(*) FROM journals WHERE user_id = ?');
$statement->execute([$userId]);
$journals = (int) $statement->fetchColumn();

$statement = $pdo->prepare("SELECT COUNT(*) FROM goals WHERE user_id = ? AND status = 'completed'");
$statement->execute([$userId]);
$completed = (int) $statement->fetchColumn();

$moodStatement = $pdo->prepare(
    'SELECT mood, note, mood_date FROM moods
     WHERE user_id = ? AND mood_date >= ? AND mood_date < ?
     ORDER BY mood_date'
);
$moodStatement->execute([$userId, $monthStart->format('Y-m-d'), $monthEnd->format('Y-m-d')]);
$moodsByDate = [];
foreach ($moodStatement->fetchAll() as $moodEntry) {
    $moodsByDate[(string) $moodEntry['mood_date']] = $moodEntry;
}

$moodCounts = array_fill_keys(array_keys($moodLabels), 0);
foreach ($moodsByDate as $moodEntry) {
    $moodKey = (string) $moodEntry['mood'];
    if (array_key_exists($moodKey, $moodCounts)) {
        $moodCounts[$moodKey]++;
    }
}
$monthlyMoodCount = count($moodsByDate);
$highestMoodCount = $monthlyMoodCount > 0 ? max($moodCounts) : 0;
$topMoodKeys = $highestMoodCount > 0
    ? array_keys(array_filter($moodCounts, static fn (int $count): bool => $count === $highestMoodCount))
    : [];
$maxMoodCount = max($moodCounts);

$dayJournals = [];
$dayGoals = [];
if ($selectedDate !== null) {
    $selectedDateEnd = $selectedDate->modify('+1 day');
    $dayStart = $selectedDate->format('Y-m-d 00:00:00');
    $dayEnd = $selectedDateEnd->format('Y-m-d 00:00:00');

    $journalStatement = $pdo->prepare(
        'SELECT title, content FROM journals
         WHERE user_id = ? AND created_at >= ? AND created_at < ?
         ORDER BY created_at DESC'
    );
    $journalStatement->execute([$userId, $dayStart, $dayEnd]);
    $dayJournals = $journalStatement->fetchAll();

    $goalStatement = $pdo->prepare(
        'SELECT title, description, status FROM goals
         WHERE user_id = ? AND created_at >= ? AND created_at < ?
         ORDER BY created_at DESC'
    );
    $goalStatement->execute([$userId, $dayStart, $dayEnd]);
    $dayGoals = $goalStatement->fetchAll();
}

$selectedMood = $selectedDateKey !== null ? ($moodsByDate[$selectedDateKey] ?? null) : null;
$pageTitle = 'Personal Recap';
$activePage = 'recap';
require __DIR__ . '/includes/app_header.php';
?>
<style>
    .recap-insight{margin-top:22px;border-color:#e8deef;background:#fbf9fd}
    .recap-insight-grid{display:grid;grid-template-columns:minmax(220px,.75fr) minmax(0,1.25fr);gap:18px;margin-top:18px}
    .recap-insight-summary{display:flex;flex-direction:column;justify-content:center;min-height:180px;padding:22px;border:1px solid #e4d8ee;border-radius:18px;background:#eee5f6}
    .recap-insight-summary small,.recap-insight-summary strong{display:block}
    .recap-insight-summary small{color:#715b83;font-size:12px}
    .recap-insight-summary strong{margin-top:7px;color:#684487;font-family:'Playfair Display',serif;font-size:clamp(23px,3vw,34px);line-height:1.2}
    .recap-insight-summary p{margin:9px 0 0;color:#715b83;font-size:12px}
    .recap-insight-summary .recap-insight-top{display:inline-flex;flex-wrap:wrap;align-items:center;gap:5px;color:#684487;font-weight:700}
    .recap-insight-top-item{display:inline-flex;align-items:center;gap:4px}
    .recap-insight-top-item img{display:block;width:24px;height:24px;object-fit:contain;filter:drop-shadow(0 2px 3px rgba(49,25,66,.2))}
    .recap-insight-bars{display:grid;align-content:center;gap:14px;padding:20px;border:1px solid #ebe4f0;border-radius:18px;background:#fff}
    .recap-insight-row{display:grid;grid-template-columns:minmax(85px,.7fr) minmax(80px,1.3fr) 24px;align-items:center;gap:10px}
    .recap-insight-label{display:flex;align-items:center;gap:5px;color:#594969;font-size:12px;font-weight:700}
    .recap-insight-label img{display:block;width:22px;height:22px;flex:0 0 22px;object-fit:contain;filter:drop-shadow(0 2px 3px rgba(49,25,66,.18))}
    .recap-insight-track{height:10px;overflow:hidden;border-radius:999px;background:#eee8f3}
    .recap-insight-fill{display:block;height:100%;min-width:0;border-radius:inherit;background:linear-gradient(90deg,#8f58b8,#d879ad);transition:width .35s ease}
    .recap-insight-count{color:#594969;font-size:12px;font-weight:700;text-align:right}
    .recap-insight-empty{margin:0;color:#715b83;font-size:13px;line-height:1.6}
    .recap-insight-empty a{color:#684487;font-weight:700;text-decoration:underline;text-underline-offset:3px}
    .recap-calendar-panel{margin-top:22px;scroll-margin-top:96px}
    .recap-calendar-heading,.recap-day-heading{display:flex;align-items:center;justify-content:space-between;gap:16px}
    .recap-calendar-heading h2{min-width:0;text-align:center;font-size:clamp(21px,3vw,28px)}
    .recap-calendar-nav{display:grid;width:40px;height:40px;flex:0 0 40px;place-items:center;border:1px solid #ead5ef;border-radius:13px;color:#754b98;background:#fff9fd;transition:background .2s ease,transform .2s ease}
    .recap-calendar-nav:hover{background:#f0e2f8;transform:translateY(-2px)}
    .recap-calendar-nav svg{width:18px;height:18px}
    .recap-calendar-help{margin:8px 0 20px;color:var(--muted);font-size:12px}
    .recap-calendar-grid{display:grid;grid-template-columns:repeat(7,minmax(0,1fr));gap:8px}
    .recap-calendar-weekday{padding:5px 0;color:#8b7896;font-size:11px;font-weight:700;text-align:center}
    .recap-calendar-empty{min-height:76px}
    .recap-calendar-day{display:flex;min-width:0;min-height:76px;flex-direction:column;align-items:center;justify-content:center;gap:4px;padding:7px 4px;border:1px solid #eedff2;border-radius:15px;color:#563d67;background:rgba(255,255,255,.62);text-decoration:none;transition:background .2s ease,border-color .2s ease,box-shadow .2s ease,transform .2s ease}
    .recap-calendar-day:hover{border-color:#b98ad0;background:#f8edfc;box-shadow:0 8px 18px rgba(100,62,127,.12);transform:translateY(-3px)}
    .recap-calendar-day:focus-visible{outline:3px solid #b77be6;outline-offset:2px}
    .recap-calendar-day.has-mood{border-color:#e4c8ed;background:linear-gradient(145deg,#fff8fd,#f5eafa)}
    .recap-calendar-day.has-mood:hover{border-color:#b98ad0;background:#f8edfc}
    .recap-calendar-day.selected{border-color:#8958a8;background:linear-gradient(145deg,#f3e5fb,#fcebf5);box-shadow:inset 0 0 0 1px #8958a8}
    .recap-calendar-day time{font-size:13px;font-weight:700;line-height:1}
    .recap-calendar-mood{display:block;min-height:27px;line-height:1}
    .recap-calendar-mood img{display:block;width:27px;height:27px;object-fit:contain;filter:drop-shadow(0 2px 3px rgba(49,25,66,.18))}
    .recap-day-dialog{position:fixed;top:50%;left:50%;width:min(760px,calc(100vw - 32px));max-width:none;max-height:min(82vh,820px);margin:0;padding:clamp(20px,4vw,32px);overflow-y:auto;transform:translate(-50%,-50%);border:1px solid #ead8f0;border-radius:25px;color:inherit;background:linear-gradient(145deg,#fffaff,#fff 55%,#fcf3fc);box-shadow:0 28px 90px rgba(49,27,64,.28)}
    .recap-day-dialog::backdrop{background:rgba(38,25,48,.48);backdrop-filter:blur(5px)}
    .recap-day-heading{align-items:flex-start;margin-bottom:20px;padding-right:42px}
    .recap-dialog-close{position:absolute;top:18px;right:18px;display:grid;width:38px;height:38px;place-items:center;border:1px solid #ead5ef;border-radius:12px;color:#754b98;background:#fff9fd;cursor:pointer;transition:background .2s ease,transform .2s ease}
    .recap-dialog-close:hover{background:#f0e2f8;transform:translateY(-2px)}
    .recap-dialog-close svg{width:18px;height:18px}
    .recap-day-heading h2{font-size:clamp(23px,3vw,30px)}
    .recap-day-heading .eyebrow{margin-bottom:8px}
    .recap-day-counts{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:10px;margin-bottom:18px}
    .recap-day-count{padding:13px;border:1px solid #eedcf4;border-radius:15px;background:#fcf5fd}
    .recap-day-count span,.recap-day-count strong{display:block}
    .recap-day-count span{color:#806b8d;font-size:11px}
    .recap-day-count strong{margin-top:4px;color:#684483;font-family:'Playfair Display',serif;font-size:22px}
    .recap-day-details{display:grid;grid-template-columns:minmax(0,.8fr) minmax(0,1.2fr);gap:14px}
    .recap-day-activity{display:grid;min-width:0;align-content:start;gap:14px}
    .recap-day-detail{min-width:0;padding:18px;border:1px solid #eedff2;border-radius:17px;background:rgba(255,255,255,.62)}
    .recap-day-detail h3{margin-bottom:12px;color:#563d67;font-family:'Poppins','DM Sans',sans-serif;font-size:14px}
    .recap-mood-entry{display:flex;align-items:flex-start;gap:13px}
    .recap-mood-emoji{display:block;width:54px;height:54px;flex:0 0 54px;object-fit:contain;filter:drop-shadow(0 5px 6px rgba(49,25,66,.22))}
    .recap-mood-entry strong{color:#65427f;font-size:14px}
    .recap-mood-entry p,.recap-day-empty{margin:7px 0 0;color:#806e8b;font-size:12px;line-height:1.7;overflow-wrap:anywhere}
    .recap-day-list{display:grid;gap:10px}
    .recap-day-item{padding:12px;border-radius:12px;background:#fbf4fc}
    .recap-day-item strong{display:block;color:#563d67;font-size:12px}
    .recap-day-item p{margin:5px 0 0;color:#806e8b;font-size:11px;line-height:1.65;overflow-wrap:anywhere}
    .recap-day-item small{display:inline-block;margin-top:6px;color:#8254a0;font-size:10px;font-weight:700}
    .recap-day-prompt{margin:0;color:#806e8b;font-size:13px}
    @media(max-width:600px){.recap-insight-grid{grid-template-columns:1fr}.recap-insight-summary{min-height:0;padding:18px}.recap-insight-bars{padding:17px}.recap-insight-row{grid-template-columns:minmax(74px,.8fr) minmax(50px,1.2fr) 20px;gap:8px}.recap-insight-label,.recap-insight-count{font-size:11px}.recap-insight-label img{width:19px;height:19px;flex-basis:19px}.recap-calendar-grid{gap:5px}.recap-calendar-empty,.recap-calendar-day{min-height:58px}.recap-calendar-day{gap:3px;padding:5px 2px;border-radius:11px}.recap-calendar-weekday{font-size:9px}.recap-calendar-mood{min-height:22px}.recap-calendar-mood img{width:22px;height:22px}.recap-day-dialog{width:calc(100vw - 20px);max-height:88vh;padding:22px 16px;border-radius:20px}.recap-day-details{grid-template-columns:1fr}.recap-day-counts{gap:7px}.recap-day-count{padding:10px}.recap-day-heading{align-items:center}}
</style>
<main class="content recap-page">
    <p class="eyebrow">Your little universe ✦</p>
    <h1>Look how far <span>you've come.</span></h1>
    <p class="subcopy">Every check-in, journal page, and completed intention is part of your story.</p>
    <section class="recap-cover">
      <div><p class="eyebrow">Your personal recap</p><h2>Your days, your story ♡</h2><p>Small moments matter more than you think.</p></div>
      <span aria-hidden="true" class="recap-cover-spark">✦ ☾</span>
    </section>
    <div class="recap-tiles">
      <a href="mood.php" class="recap-tile"><span>☼</span><strong>Mood</strong><b><?php echo $moods; ?></b><small>Check-ins</small></a>
      <a href="journal.php" class="recap-tile"><span>✎</span><strong>Journal</strong><b><?php echo $journals; ?></b><small>Entries</small></a>
      <a href="goals.php" class="recap-tile"><span>✧</span><strong>Goals</strong><b><?php echo $completed; ?></b><small>Completed</small></a>
      <a href="vibe.php" class="recap-tile"><span>♫</span><strong>Vibe</strong><b>♡</b><small>Find your sound</small></a>
    </div>

    <section class="panel recap-insight" aria-labelledby="mood-insight-title">
        <p class="eyebrow">A gentle look back</p>
        <h2 id="mood-insight-title">Your mood overview</h2>
        <p class="recap-calendar-help">A simple summary of the check-ins you recorded in <?php echo e($monthStart->format('F Y')); ?>.</p>
        <?php if ($monthlyMoodCount > 0): ?>
            <div class="recap-insight-grid">
                <div class="recap-insight-summary">
                    <small>Mood check-ins recorded</small>
                    <strong><?php echo $monthlyMoodCount; ?> day<?php echo $monthlyMoodCount === 1 ? '' : 's'; ?></strong>
                    <?php if ($topMoodKeys): ?>
                        <p><?php echo count($topMoodKeys) === 1 ? 'Most logged mood' : 'Moods tied for most logged'; ?>:
                            <span class="recap-insight-top">
                                <?php foreach ($topMoodKeys as $index => $topMoodKey): ?>
                                    <?php if ($index > 0): ?><span aria-hidden="true">,</span><?php endif; ?>
                                    <span class="recap-insight-top-item"><img src="assets/images/moods/<?php echo e($topMoodKey); ?>.svg" alt=""><span><?php echo e($moodLabels[$topMoodKey]['label']); ?></span></span>
                                <?php endforeach; ?>
                            </span>
                        </p>
                    <?php endif; ?>
                </div>
                <div class="recap-insight-bars" role="group" aria-label="Mood check-in counts for <?php echo e($monthStart->format('F Y')); ?>">
                    <?php foreach ($moodLabels as $key => $moodLabel): ?>
                        <?php $moodCount = $moodCounts[$key]; ?>
                        <?php $barWidth = $maxMoodCount > 0 ? (int) round(($moodCount / $maxMoodCount) * 100) : 0; ?>
                        <div class="recap-insight-row">
                            <span class="recap-insight-label"><img src="assets/images/moods/<?php echo e($key); ?>.svg" alt=""><span><?php echo e($moodLabel['label']); ?></span></span>
                            <span class="recap-insight-track" aria-hidden="true"><span class="recap-insight-fill" style="width:<?php echo $barWidth; ?>%"></span></span>
                            <span class="recap-insight-count"><?php echo $moodCount; ?></span>
                        </div>
                    <?php endforeach; ?>
                </div>
            </div>
        <?php else: ?>
            <p class="recap-insight-empty">No mood check-ins for this month yet. <a href="mood.php">Add a check-in</a> whenever you feel ready.</p>
        <?php endif; ?>
    </section>

    <section class="panel recap-calendar-panel" id="mood-calendar" aria-labelledby="calendar-title">
        <div class="recap-calendar-heading">
            <a class="recap-calendar-nav" href="recap.php?month=<?php echo e($previousMonth->format('Y-m')); ?>#mood-calendar" aria-label="Previous month"><i data-feather="chevron-left"></i></a>
            <h2 id="calendar-title"><?php echo e($monthStart->format('F Y')); ?></h2>
            <a class="recap-calendar-nav" href="recap.php?month=<?php echo e($nextMonth->format('Y-m')); ?>#mood-calendar" aria-label="Next month"><i data-feather="chevron-right"></i></a>
        </div>
        <p class="recap-calendar-help">Choose a date to see that day's recap. Mood emojis appear on days with a check-in.</p>
        <div class="recap-calendar-grid" role="group" aria-label="<?php echo e($monthStart->format('F Y')); ?> mood calendar">
            <?php foreach (['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'] as $weekday): ?>
                <span class="recap-calendar-weekday" aria-hidden="true"><?php echo $weekday; ?></span>
            <?php endforeach; ?>
            <?php
            $daysInMonth = (int) $monthStart->format('t');
            $leadingDays = (int) $monthStart->format('N') - 1;
            for ($blank = 0; $blank < $leadingDays; $blank++):
            ?>
                <span class="recap-calendar-empty" aria-hidden="true"></span>
            <?php endfor; ?>
            <?php for ($day = 1; $day <= $daysInMonth; $day++):
                $calendarDate = $monthStart->setDate(
                    (int) $monthStart->format('Y'),
                    (int) $monthStart->format('m'),
                    $day
                );
                $dateKey = $calendarDate->format('Y-m-d');
                $dayMood = $moodsByDate[$dateKey] ?? null;
                $moodInfo = $dayMood !== null ? ($moodLabels[(string) $dayMood['mood']] ?? null) : null;
                $isSelected = $selectedDateKey === $dateKey;
                $dayLabel = $calendarDate->format('l, F j, Y');
                if ($moodInfo !== null) {
                    $dayLabel .= ', ' . $moodInfo['label'] . ' mood';
                } else {
                    $dayLabel .= ', no mood check-in';
                }
            ?>
                <a class="recap-calendar-day <?php echo $isSelected ? 'selected' : ''; ?> <?php echo $moodInfo !== null ? 'has-mood' : ''; ?>"
                   href="recap.php?date=<?php echo e($dateKey); ?>#mood-calendar"
                   aria-label="<?php echo e($dayLabel); ?>"
                   <?php echo $isSelected ? 'aria-current="date"' : ''; ?>>
                    <time datetime="<?php echo e($dateKey); ?>"><?php echo $day; ?></time>
                    <span class="recap-calendar-mood" aria-hidden="true"><?php if ($moodInfo !== null): ?><img src="assets/images/moods/<?php echo e((string) $dayMood['mood']); ?>.svg" alt=""><?php endif; ?></span>
                </a>
            <?php endfor; ?>
        </div>
    </section>

    <dialog class="recap-day-dialog" id="daily-recap" aria-labelledby="daily-recap-title" data-auto-open="<?php echo $openDailyRecap ? 'true' : 'false'; ?>" <?php echo $openDailyRecap ? 'open' : ''; ?>>
        <button class="recap-dialog-close" type="button" aria-label="Close daily recap" data-close-recap><i data-feather="x"></i></button>
        <?php if ($selectedDate !== null): ?>
            <div class="recap-day-heading">
                <div><p class="eyebrow">Daily recap</p><h2 id="daily-recap-title"><?php echo e($selectedDate->format('l, F j, Y')); ?></h2></div>
                <?php if ($selectedDateKey !== $today->format('Y-m-d')): ?><a class="quick-link" href="recap.php?date=<?php echo e($today->format('Y-m-d')); ?>">Today →</a><?php endif; ?>
            </div>
            <div class="recap-day-counts" aria-label="Activity totals for this date">
                <div class="recap-day-count"><span>Mood check-in</span><strong><?php echo $selectedMood !== null ? '1' : '0'; ?></strong></div>
                <div class="recap-day-count"><span>Journal entries</span><strong><?php echo count($dayJournals); ?></strong></div>
                <div class="recap-day-count"><span>Goals added</span><strong><?php echo count($dayGoals); ?></strong></div>
            </div>
            <div class="recap-day-details">
                <article class="recap-day-detail">
                    <h3>How you felt</h3>
                    <?php if ($selectedMood !== null): ?>
                        <?php $selectedMoodInfo = $moodLabels[(string) $selectedMood['mood']] ?? null; ?>
                        <div class="recap-mood-entry">
                            <?php if ($selectedMoodInfo !== null): ?>
                                <img class="recap-mood-emoji" src="assets/images/moods/<?php echo e((string) $selectedMood['mood']); ?>.svg" alt="">
                            <?php else: ?>
                                <span class="recap-mood-emoji" aria-hidden="true">♡</span>
                            <?php endif; ?>
                            <div>
                                <strong><?php echo $selectedMoodInfo !== null ? e($selectedMoodInfo['label']) : e(ucfirst((string) $selectedMood['mood'])); ?></strong>
                                <p><?php echo trim((string) $selectedMood['note']) !== '' ? nl2br(e((string) $selectedMood['note'])) : 'No note was added for this check-in.'; ?></p>
                            </div>
                        </div>
                    <?php else: ?>
                        <p class="recap-day-empty">There is no mood check-in for this date.</p>
                    <?php endif; ?>
                </article>
                <div class="recap-day-activity">
                    <article class="recap-day-detail">
                        <h3>Journal entries</h3>
                        <?php if ($dayJournals): ?>
                            <div class="recap-day-list">
                                <?php foreach ($dayJournals as $entry): ?>
                                    <article class="recap-day-item"><strong><?php echo e((string) $entry['title']); ?></strong><p><?php echo nl2br(e((string) $entry['content'])); ?></p></article>
                                <?php endforeach; ?>
                            </div>
                        <?php else: ?>
                            <p class="recap-day-empty">No journal entries were added on this date.</p>
                        <?php endif; ?>
                    </article>
                    <article class="recap-day-detail">
                        <h3>Goals added</h3>
                        <?php if ($dayGoals): ?>
                            <div class="recap-day-list">
                                <?php foreach ($dayGoals as $goal): ?>
                                    <article class="recap-day-item">
                                        <strong><?php echo e((string) $goal['title']); ?></strong>
                                        <?php if (trim((string) $goal['description']) !== ''): ?><p><?php echo e((string) $goal['description']); ?></p><?php endif; ?>
                                        <small><?php echo e(ucfirst((string) $goal['status'])); ?></small>
                                    </article>
                                <?php endforeach; ?>
                            </div>
                        <?php else: ?>
                            <p class="recap-day-empty">No goals were added on this date.</p>
                        <?php endif; ?>
                    </article>
                </div>
            </div>
        <?php else: ?>
            <p class="recap-day-prompt" id="daily-recap-title">Select a date in the calendar to see its recap.</p>
        <?php endif; ?>
    </dialog>

    <section class="panel" style="margin-top:22px"><h2>A gentle reminder</h2><p class="subcopy">You don't need a perfect day to make meaningful progress. Keep noticing what matters, writing what feels important, and celebrating small steps.</p><a class="button" href="dashboard.php">Back to your universe <i data-feather="arrow-right"></i></a></section>
</main>
<script>
const dailyRecapDialog = document.getElementById("daily-recap");
if (dailyRecapDialog) {
    const recapCalendar = document.getElementById("mood-calendar");
    const returnToCalendar = () => {
        const calendarUrl = new URL(window.location.href);
        calendarUrl.searchParams.delete("date");
        calendarUrl.searchParams.set("month", <?php echo json_encode($monthStart->format('Y-m')); ?>);
        calendarUrl.hash = "mood-calendar";
        window.history.replaceState(window.history.state, "", calendarUrl);
        window.requestAnimationFrame(() => recapCalendar.scrollIntoView({
            behavior: window.matchMedia("(prefers-reduced-motion: reduce)").matches ? "auto" : "smooth",
            block: "start"
        }));
    };
    if (dailyRecapDialog.dataset.autoOpen === "true" && typeof dailyRecapDialog.showModal === "function") {
        dailyRecapDialog.removeAttribute("open");
        dailyRecapDialog.showModal();
    }
    dailyRecapDialog.querySelector("[data-close-recap]").addEventListener("click", () => {
        if (typeof dailyRecapDialog.close === "function") dailyRecapDialog.close();
        else {
            dailyRecapDialog.removeAttribute("open");
            returnToCalendar();
        }
    });
    dailyRecapDialog.addEventListener("close", returnToCalendar);
    dailyRecapDialog.addEventListener("click", (event) => {
        if (event.target === dailyRecapDialog) {
            if (typeof dailyRecapDialog.close === "function") dailyRecapDialog.close();
            else {
                dailyRecapDialog.removeAttribute("open");
                returnToCalendar();
            }
        }
    });
}
</script>
<?php require __DIR__ . '/includes/app_footer.php'; ?>
