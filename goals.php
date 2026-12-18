<?php
declare(strict_types=1);

require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/includes/auth.php';
requireLogin();

$userId = (int) $_SESSION['user_id'];
$message = '';
$error = '';

function formatGoalDeadline(?string $deadline): string
{
    if ($deadline === null || $deadline === '') {
        return 'No deadline';
    }
    $date = strtotime($deadline);
    return $date === false ? $deadline : date('d M Y, H:i', $date);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = (string) ($_POST['action'] ?? 'create');
    $goalId = (int) ($_POST['goal_id'] ?? 0);
    $title = trim((string) ($_POST['title'] ?? ''));
    $description = trim((string) ($_POST['description'] ?? ''));
    $deadlineInput = trim((string) ($_POST['deadline'] ?? ''));
    $deadline = null;
    if ($deadlineInput !== '') {
        $deadlineDate = DateTime::createFromFormat('Y-m-d\TH:i', $deadlineInput);
        $deadlineErrors = DateTime::getLastErrors();
        if (!$deadlineDate || ($deadlineErrors !== false && ($deadlineErrors['warning_count'] > 0 || $deadlineErrors['error_count'] > 0))) {
            $error = 'Deadline harus berupa tanggal dan jam yang valid.';
        } else {
            $deadline = $deadlineDate->format('Y-m-d H:i:s');
        }
    }

    if ($action === 'delete' && $goalId > 0) {
        $statement = $pdo->prepare('DELETE FROM goals WHERE id_goal = ? AND user_id = ?');
        $statement->execute([$goalId, $userId]);
        $message = 'Goal berhasil dihapus.';
    } elseif ($action === 'toggle' && $goalId > 0) {
        $statement = $pdo->prepare("UPDATE goals SET status = IF(status = 'completed', 'pending', 'completed') WHERE id_goal = ? AND user_id = ?");
        $statement->execute([$goalId, $userId]);
        $message = 'Status goal berhasil diperbarui.';
    } elseif (($action === 'create' || $action === 'edit') && $error === '' && $title === '') {
        $error = 'Judul goal wajib diisi.';
    } elseif ($action === 'edit' && $goalId > 0 && $error === '') {
        $statement = $pdo->prepare('UPDATE goals SET title = ?, description = ?, deadline = ? WHERE id_goal = ? AND user_id = ?');
        $statement->execute([$title, $description, $deadline, $goalId, $userId]);
        $message = 'Goal berhasil diperbarui.';
    } elseif ($action === 'create' && $error === '') {
        $statement = $pdo->prepare('INSERT INTO goals (user_id, title, description, deadline) VALUES (?, ?, ?, ?)');
        $statement->execute([$userId, $title, $description, $deadline]);
        $message = 'Goal berhasil ditambahkan.';
    }
}

$perPage = 10;
$page = max(1, (int) ($_GET['page'] ?? 1));
$search = trim((string) ($_GET['q'] ?? ''));
$where = ' WHERE user_id = ?';
$queryParams = [$userId];
if ($search !== '') {
    $where .= ' AND (title LIKE ? OR description LIKE ? OR deadline LIKE ? OR status LIKE ?)';
    $searchValue = '%' . $search . '%';
    $queryParams = array_merge($queryParams, [$searchValue, $searchValue, $searchValue, $searchValue]);
}
$countStatement = $pdo->prepare('SELECT COUNT(*) FROM goals' . $where);
$countStatement->execute($queryParams);
$totalGoals = (int) $countStatement->fetchColumn();
$totalPages = max(1, (int) ceil($totalGoals / $perPage));
$page = min($page, $totalPages);
$offset = ($page - 1) * $perPage;

$statement = $pdo->prepare('SELECT id_goal, title, description, deadline, status FROM goals' . $where . ' ORDER BY status ASC, created_at DESC LIMIT ' . $perPage . ' OFFSET ' . $offset);
$statement->execute($queryParams);
$goals = $statement->fetchAll();

$pageTitle = 'Daily Goals';
$activePage = 'goals';
require __DIR__ . '/includes/app_header.php';
?>
<style>
    .crud-actions{display:flex;flex-wrap:wrap;justify-content:flex-end;gap:8px;margin-top:14px}
    .crud-action{display:inline-flex;min-height:34px;align-items:center;gap:6px;padding:0 11px;border:1px solid var(--line);border-radius:9px;color:var(--deep-purple);background:var(--white);cursor:pointer;font:inherit;font-size:12px;font-weight:700;transition:background .2s ease,transform .2s ease}
    .crud-action:hover{background:var(--lavender);transform:translateY(-2px)}
    .goal-date-picker{position:relative}
    .goal-date-native{display:none!important}
    .goal-date-trigger[hidden]{display:none}
    .goal-date-trigger{display:flex;width:100%;min-height:48px;align-items:center;justify-content:space-between;gap:12px;padding:11px 14px;border:1px solid var(--line);border-radius:11px;color:var(--ink);background:var(--bg);cursor:pointer;font:inherit;text-align:left}
    .goal-date-trigger:hover,.goal-date-trigger[aria-expanded="true"]{border-color:var(--purple)}
    .goal-date-trigger:focus-visible,.goal-date-nav:focus-visible,.goal-date-day:focus-visible,.goal-time-step:focus-visible,.goal-date-footer button:focus-visible{outline:3px solid rgba(150,119,197,.3);outline-offset:2px}
    .goal-date-trigger.is-empty{color:var(--muted)}
    .goal-date-trigger svg{width:18px;height:18px;flex:0 0 auto;color:var(--deep-purple)}
    .goal-date-popover{position:absolute;z-index:70;top:calc(100% + 9px);left:0;width:min(340px,calc(100vw - 48px));padding:16px;border:1px solid var(--theme-border);border-radius:17px;color:var(--ink);background:var(--theme-surface);box-shadow:0 18px 48px rgba(48,37,65,.2)}
    .goal-date-popover[hidden]{display:none}
    .goal-date-heading{display:flex;align-items:center;justify-content:space-between;gap:12px;margin-bottom:12px}
    .goal-date-heading strong{color:var(--deep-purple);font-size:14px;text-transform:capitalize}
    .goal-date-nav{display:grid;width:32px;height:32px;place-items:center;border:1px solid var(--theme-border);border-radius:9px;color:var(--deep-purple);background:var(--theme-surface-raised);cursor:pointer}
    .goal-date-nav:hover,.goal-time-step:hover{background:var(--lavender)}
    .goal-date-weekdays,.goal-date-days{display:grid;grid-template-columns:repeat(7,minmax(0,1fr));gap:4px;text-align:center}
    .goal-date-weekdays{margin-bottom:5px;color:var(--muted);font-size:10px;font-weight:700}
    .goal-date-day{display:grid;min-width:0;aspect-ratio:1;place-items:center;border:0;border-radius:9px;color:var(--ink);background:transparent;cursor:pointer;font:inherit;font-size:12px}
    .goal-date-day:hover{background:var(--lavender)}
    .goal-date-day.is-other-month{color:var(--muted);opacity:.55}
    .goal-date-day.is-today{box-shadow:inset 0 0 0 1px var(--purple)}
    .goal-date-day.is-selected{color:#fff;background:linear-gradient(135deg,#9a5cba,#70458f);box-shadow:0 4px 12px rgba(112,83,156,.22)}
    .goal-time-row{display:flex;align-items:center;justify-content:center;gap:14px;margin-top:14px;padding:12px 0;border-top:1px solid var(--theme-border);border-bottom:1px solid var(--theme-border)}
    .goal-time-label{margin-right:auto;color:var(--muted);font-size:12px;font-weight:700}
    .goal-time-part{display:flex;align-items:center;gap:7px}
    .goal-time-step{display:grid;width:25px;height:25px;place-items:center;border:1px solid var(--theme-border);border-radius:8px;color:var(--deep-purple);background:var(--theme-surface-raised);cursor:pointer;font:inherit;line-height:1}
    .goal-time-value{min-width:22px;color:var(--ink);font-variant-numeric:tabular-nums;text-align:center}
    .goal-date-footer{display:flex;align-items:center;justify-content:space-between;gap:8px;margin-top:13px}
    .goal-date-footer button{padding:7px 9px;border:0;border-radius:8px;color:var(--deep-purple);background:transparent;cursor:pointer;font:inherit;font-size:11px;font-weight:700}
    .goal-date-footer button:hover{background:var(--lavender)}
    .goal-date-footer .goal-date-done{padding-inline:13px;color:#fff;background:linear-gradient(110deg,#9a5cba,#70458f)}
    .goal-date-footer .goal-date-done:hover{background:linear-gradient(110deg,#ad70c9,#7e53a1)}
    .crud-action.delete{color:#a45573}.crud-item{display:flex;flex-direction:column}.crud-item .crud-actions{margin-top:auto;padding-top:14px}.goal-complete h3{text-decoration:line-through;opacity:.65}.goal-status{display:inline-flex;margin-top:10px;padding:4px 9px;border-radius:20px;color:var(--deep-purple);background:var(--lavender);font-size:11px;font-weight:700}
</style>
<main class="content">
    <p class="eyebrow">Intentions</p>
    <h1>Small steps, <span>big growth.</span></h1>
    <p class="subcopy">Turn your intentions into simple goals you can celebrate.</p>
    <div class="page-grid">
    <section class="panel">
        <h2>Add a goal</h2>
        <form class="form-grid" method="post" style="margin-top:20px">
            <input type="hidden" name="action" value="create">
            <label>Goal title<input name="title" required maxlength="200" placeholder="What would you like to do?"></label>
            <label>Description<textarea name="description" placeholder="A little detail..."></textarea></label>
            <label>Deadline
                <div class="goal-date-picker" data-date-picker>
                    <input type="datetime-local" name="deadline" id="create-goal-deadline">
                    <button class="goal-date-trigger is-empty" type="button" aria-haspopup="dialog" aria-expanded="false" aria-controls="create-deadline-picker" hidden>
                        <span data-date-label>Pilih tanggal dan waktu</span><i data-feather="calendar" aria-hidden="true"></i>
                    </button>
                    <div class="goal-date-popover" id="create-deadline-picker" role="dialog" aria-label="Pilih deadline" hidden>
                        <div class="goal-date-heading">
                            <button class="goal-date-nav" type="button" data-date-action="previous-month" aria-label="Bulan sebelumnya">‹</button>
                            <strong data-month-label></strong>
                            <button class="goal-date-nav" type="button" data-date-action="next-month" aria-label="Bulan berikutnya">›</button>
                        </div>
                        <div class="goal-date-weekdays" aria-hidden="true"><span>Min</span><span>Sen</span><span>Sel</span><span>Rab</span><span>Kam</span><span>Jum</span><span>Sab</span></div>
                        <div class="goal-date-days" data-calendar-days></div>
                        <div class="goal-time-row">
                            <span class="goal-time-label">Waktu</span>
                            <div class="goal-time-part"><button class="goal-time-step" type="button" data-time-unit="hour" data-time-step="-1" aria-label="Kurangi jam">−</button><output class="goal-time-value" data-time-value="hour">00</output><button class="goal-time-step" type="button" data-time-unit="hour" data-time-step="1" aria-label="Tambah jam">+</button></div>
                            <span aria-hidden="true">:</span>
                            <div class="goal-time-part"><button class="goal-time-step" type="button" data-time-unit="minute" data-time-step="-1" aria-label="Kurangi menit">−</button><output class="goal-time-value" data-time-value="minute">00</output><button class="goal-time-step" type="button" data-time-unit="minute" data-time-step="1" aria-label="Tambah menit">+</button></div>
                        </div>
                        <div class="goal-date-footer"><button type="button" data-date-action="clear">Hapus</button><button type="button" data-date-action="today">Hari ini</button><button class="goal-date-done" type="button" data-date-action="close">Selesai</button></div>
                    </div>
                </div>
            </label>
            <button class="button" type="submit">Save goal <i data-feather="arrow-right"></i></button>
        </form>
    </section>
    <section class="panel pagination-section" id="goals-list">
        <h2>My goals</h2>
        <form class="list-search" method="get">
            <label for="goal-search">Cari goal</label>
            <div><input id="goal-search" name="q" value="<?php echo e($search); ?>" placeholder="Cari judul, deskripsi, status, atau deadline"><button type="submit">Cari</button></div>
        </form>
        <div class="list">
            <?php if (!$goals): ?><p class="subcopy"><?php echo $search !== '' ? 'Tidak ada goal yang cocok dengan pencarianmu.' : 'Set one small intention to begin.'; ?></p><?php endif; ?>
            <?php foreach ($goals as $goal): ?>
                <article class="list-item crud-item <?php echo $goal['status'] === 'completed' ? 'goal-complete' : ''; ?>">
                    <h3><?php echo e((string) $goal['title']); ?></h3>
                    <p><?php echo e((string) ($goal['description'] ?: 'No description')); ?> · <?php echo e(formatGoalDeadline($goal['deadline'] !== null ? (string) $goal['deadline'] : null)); ?></p>
                    <span class="goal-status"><?php echo $goal['status'] === 'completed' ? 'Completed' : 'In progress'; ?></span>
                    <div class="crud-actions">
                        <form method="post">
                            <input type="hidden" name="action" value="toggle">
                            <input type="hidden" name="goal_id" value="<?php echo (int) $goal['id_goal']; ?>">
                            <button class="crud-action" type="submit"><i data-feather="check-circle"></i> <?php echo $goal['status'] === 'completed' ? 'Undo' : 'Complete'; ?></button>
                        </form>
                        <button class="crud-action edit-goal" type="button" data-id="<?php echo (int) $goal['id_goal']; ?>" data-title="<?php echo e((string) $goal['title']); ?>" data-description="<?php echo e((string) $goal['description']); ?>" data-deadline="<?php echo $goal['deadline'] !== null ? e(date('Y-m-d\TH:i', strtotime((string) $goal['deadline']))) : ''; ?>"><i data-feather="edit-3"></i> Edit</button>
                        <form method="post" data-confirm="Goal ini akan dihapus permanen." data-confirm-title="Hapus goal?" data-confirm-action="Hapus">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="goal_id" value="<?php echo (int) $goal['id_goal']; ?>">
                            <button class="crud-action delete" type="submit"><i data-feather="trash-2"></i> Delete</button>
                        </form>
                    </div>
                </article>
            <?php endforeach; ?>
        </div>
        <?php if ($totalGoals > 0): ?>
            <div class="pagination">
                <span>Halaman <?php echo $page; ?> dari <?php echo $totalPages; ?> · <?php echo $totalGoals; ?> goal</span>
                <div>
                    <?php if ($page > 1): ?><a href="goals.php?q=<?php echo urlencode($search); ?>&amp;page=<?php echo $page - 1; ?>#goals-list">← Sebelumnya</a><?php endif; ?>
                    <?php if ($page < $totalPages): ?><a href="goals.php?q=<?php echo urlencode($search); ?>&amp;page=<?php echo $page + 1; ?>#goals-list">Selanjutnya →</a><?php endif; ?>
                </div>
            </div>
        <?php endif; ?>
    </section>
    </div>
</main>
<div class="alert-dialog-backdrop" id="goal-modal" role="dialog" aria-modal="true" aria-labelledby="goal-modal-title">
    <section class="alert-dialog">
        <button class="menu-toggle" id="close-goal-modal" type="button" aria-label="Close edit goal"><i data-feather="x"></i></button>
        <h2 id="goal-modal-title">Edit goal</h2>
        <form class="form-grid" method="post">
            <input type="hidden" name="action" value="edit"><input type="hidden" name="goal_id" id="goal-id">
            <label>Goal title<input name="title" id="goal-title" required maxlength="200"></label>
            <label>Description<textarea name="description" id="goal-description"></textarea></label>
            <label>Deadline
                <div class="goal-date-picker" data-date-picker>
                    <input type="datetime-local" name="deadline" id="goal-deadline">
                    <button class="goal-date-trigger is-empty" type="button" aria-haspopup="dialog" aria-expanded="false" aria-controls="edit-deadline-picker" hidden>
                        <span data-date-label>Pilih tanggal dan waktu</span><i data-feather="calendar" aria-hidden="true"></i>
                    </button>
                    <div class="goal-date-popover" id="edit-deadline-picker" role="dialog" aria-label="Pilih deadline" hidden>
                        <div class="goal-date-heading">
                            <button class="goal-date-nav" type="button" data-date-action="previous-month" aria-label="Bulan sebelumnya">‹</button>
                            <strong data-month-label></strong>
                            <button class="goal-date-nav" type="button" data-date-action="next-month" aria-label="Bulan berikutnya">›</button>
                        </div>
                        <div class="goal-date-weekdays" aria-hidden="true"><span>Min</span><span>Sen</span><span>Sel</span><span>Rab</span><span>Kam</span><span>Jum</span><span>Sab</span></div>
                        <div class="goal-date-days" data-calendar-days></div>
                        <div class="goal-time-row">
                            <span class="goal-time-label">Waktu</span>
                            <div class="goal-time-part"><button class="goal-time-step" type="button" data-time-unit="hour" data-time-step="-1" aria-label="Kurangi jam">−</button><output class="goal-time-value" data-time-value="hour">00</output><button class="goal-time-step" type="button" data-time-unit="hour" data-time-step="1" aria-label="Tambah jam">+</button></div>
                            <span aria-hidden="true">:</span>
                            <div class="goal-time-part"><button class="goal-time-step" type="button" data-time-unit="minute" data-time-step="-1" aria-label="Kurangi menit">−</button><output class="goal-time-value" data-time-value="minute">00</output><button class="goal-time-step" type="button" data-time-unit="minute" data-time-step="1" aria-label="Tambah menit">+</button></div>
                        </div>
                        <div class="goal-date-footer"><button type="button" data-date-action="clear">Hapus</button><button type="button" data-date-action="today">Hari ini</button><button class="goal-date-done" type="button" data-date-action="close">Selesai</button></div>
                    </div>
                </div>
            </label>
            <button class="button" type="submit">Update goal <i data-feather="check"></i></button>
        </form>
    </section>
</div>
<?php require __DIR__ . '/includes/app_footer.php'; ?>
<script>
const goalModal=document.getElementById("goal-modal");
const closeGoalModal=()=>{goalModal.classList.remove("open");document.body.classList.remove("dialog-open");};
const datePickers=[...document.querySelectorAll("[data-date-picker]")];
const padDatePart=value=>String(value).padStart(2,"0");
const parseDateValue=value=>{
    const match=/^(\d{4})-(\d{2})-(\d{2})T(\d{2}):(\d{2})$/.exec(value||"");
    return match?{date:new Date(Number(match[1]),Number(match[2])-1,Number(match[3])),hour:Number(match[4]),minute:Number(match[5])}:null;
};
const toDateValue=date=>`${date.getFullYear()}-${padDatePart(date.getMonth()+1)}-${padDatePart(date.getDate())}`;
const dateLabelFormatter=new Intl.DateTimeFormat("id-ID",{day:"numeric",month:"long",year:"numeric",hour:"2-digit",minute:"2-digit"});
datePickers.forEach(picker=>{
    const field=picker.querySelector('input[type="datetime-local"]');
    const trigger=picker.querySelector(".goal-date-trigger");
    const popover=picker.querySelector(".goal-date-popover");
    const monthLabel=picker.querySelector("[data-month-label]");
    const daysContainer=picker.querySelector("[data-calendar-days]");
    const hourOutput=picker.querySelector('[data-time-value="hour"]');
    const minuteOutput=picker.querySelector('[data-time-value="minute"]');
    let selected=parseDateValue(field.value);
    let viewDate=selected?.date||new Date();
    let hour=selected?.hour??new Date().getHours();
    let minute=selected?.minute??new Date().getMinutes();
    field.classList.add("goal-date-native");
    trigger.hidden=false;
    const updateTrigger=()=>{
        const value=parseDateValue(field.value);
        const label=picker.querySelector("[data-date-label]");
        if(value){
            label.textContent=dateLabelFormatter.format(new Date(value.date.getFullYear(),value.date.getMonth(),value.date.getDate(),value.hour,value.minute));
            trigger.classList.remove("is-empty");
        }else{
            label.textContent="Pilih tanggal dan waktu";
            trigger.classList.add("is-empty");
        }
    };
    const commit=()=>{
        field.value=selected?`${toDateValue(selected.date)}T${padDatePart(hour)}:${padDatePart(minute)}`:"";
        field.dispatchEvent(new Event("input",{bubbles:true}));
        updateTrigger();
    };
    const render=()=>{
        monthLabel.textContent=new Intl.DateTimeFormat("id-ID",{month:"long",year:"numeric"}).format(viewDate);
        hourOutput.textContent=padDatePart(hour);
        minuteOutput.textContent=padDatePart(minute);
        daysContainer.replaceChildren();
        const year=viewDate.getFullYear(),month=viewDate.getMonth(),firstWeekday=new Date(year,month,1).getDay();
        const today=new Date();
        for(let index=0;index<42;index++){
            const date=new Date(year,month,index-firstWeekday+1);
            const day=document.createElement("button");
            const dateValue=toDateValue(date);
            const isSelected=selected&&toDateValue(selected.date)===dateValue;
            day.type="button";
            day.className="goal-date-day";
            day.textContent=String(date.getDate());
            day.dataset.pickDate=dateValue;
            day.setAttribute("aria-label",new Intl.DateTimeFormat("id-ID",{dateStyle:"full"}).format(date));
            day.setAttribute("aria-pressed",String(Boolean(isSelected)));
            if(date.getMonth()!==month)day.classList.add("is-other-month");
            if(toDateValue(date)===toDateValue(today))day.classList.add("is-today");
            if(isSelected)day.classList.add("is-selected");
            daysContainer.append(day);
        }
    };
    const open=()=>{
        const value=parseDateValue(field.value);
        selected=value;
        if(value){viewDate=value.date;hour=value.hour;minute=value.minute;}
        else{const now=new Date();viewDate=now;hour=now.getHours();minute=now.getMinutes();}
        render();
        popover.hidden=false;
        trigger.setAttribute("aria-expanded","true");
        picker.classList.add("is-open");
    };
    const close=()=>{
        popover.hidden=true;
        trigger.setAttribute("aria-expanded","false");
        picker.classList.remove("is-open");
    };
    trigger.addEventListener("click",()=>popover.hidden?open():close());
    field.addEventListener("input",updateTrigger);
    popover.addEventListener("click",event=>{
        const dayButton=event.target.closest("[data-pick-date]");
        if(dayButton){
            const [year,month,day]=dayButton.dataset.pickDate.split("-").map(Number);
            selected={date:new Date(year,month-1,day),hour,minute};
            viewDate=new Date(year,month-1,1);
            commit();
            render();
            return;
        }
        const actionButton=event.target.closest("[data-date-action]");
        if(actionButton){
            const action=actionButton.dataset.dateAction;
            if(action==="previous-month"||action==="next-month"){
                viewDate=new Date(viewDate.getFullYear(),viewDate.getMonth()+(action==="next-month"?1:-1),1);
                render();
            }else if(action==="today"){
                const now=new Date();
                selected={date:new Date(now.getFullYear(),now.getMonth(),now.getDate()),hour:now.getHours(),minute:now.getMinutes()};
                hour=now.getHours();minute=now.getMinutes();viewDate=selected.date;
                commit();render();
            }else if(action==="clear"){
                selected=null;commit();close();
            }else if(action==="close"){
                close();
            }
            return;
        }
        const timeButton=event.target.closest("[data-time-unit]");
        if(timeButton){
            const amount=Number(timeButton.dataset.timeStep);
            if(timeButton.dataset.timeUnit==="hour")hour=(hour+amount+24)%24;
            else minute=(minute+amount+60)%60;
            if(selected)commit();
            render();
        }
    });
    updateTrigger();
    render();
});
document.addEventListener("click",event=>datePickers.forEach(picker=>{if(!picker.contains(event.target)&&picker.classList.contains("is-open")){picker.querySelector(".goal-date-popover").hidden=true;picker.querySelector(".goal-date-trigger").setAttribute("aria-expanded","false");picker.classList.remove("is-open");}}));
document.addEventListener("keydown",event=>{
    if(event.key!=="Escape")return;
    const openPicker=datePickers.find(picker=>picker.classList.contains("is-open"));
    if(openPicker){openPicker.querySelector(".goal-date-trigger").click();event.stopImmediatePropagation();}
});
document.querySelectorAll(".edit-goal").forEach((button)=>button.addEventListener("click",()=>{
    document.getElementById("goal-id").value=button.dataset.id;
    document.getElementById("goal-title").value=button.dataset.title;
    document.getElementById("goal-description").value=button.dataset.description;
    document.getElementById("goal-deadline").value=button.dataset.deadline;
    document.getElementById("goal-deadline").dispatchEvent(new Event("input",{bubbles:true}));
    goalModal.classList.add("open");document.body.classList.add("dialog-open");
}));
document.getElementById("close-goal-modal").addEventListener("click",closeGoalModal);
goalModal.addEventListener("click",(event)=>{if(event.target===goalModal)closeGoalModal();});
document.addEventListener("keydown",(event)=>{if(event.key==="Escape")closeGoalModal();});
</script>
