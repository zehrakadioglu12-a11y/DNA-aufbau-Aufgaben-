
<!DOCTYPE html>
<html lang="de">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>DNA – Aufbau und Aufgaben</title>
<style>
*{box-sizing:border-box}
body{margin:0;font-family:Arial,sans-serif;background:#f7f3ff;color:#29304a;line-height:1.6}
header{background:linear-gradient(120deg,#6848d9,#e64fa7,#ff9b55);color:white;text-align:center;padding:55px 20px}
header h1{font-size:clamp(2rem,7vw,3.5rem);margin:0}
header p{font-size:1.15rem}
nav{background:#fff;padding:15px;text-align:center;position:sticky;top:0}
nav a{color:#6848d9;text-decoration:none;font-weight:bold;margin:0 12px}
main{max-width:950px;margin:30px auto;padding:0 16px}
section{background:white;border-radius:20px;padding:25px;margin-bottom:24px;box-shadow:0 5px 20px #493b7715}
h2{color:#6848d9}
.hero{background:linear-gradient(120deg,#e6faff,#fce8f5)}
.cards{display:grid;grid-template-columns:repeat(auto-fit,minmax(150px,1fr));gap:12px}
.card{padding:18px;border-radius:14px;text-align:center;background:#f0eaff}
.card:nth-child(2){background:#ffe9f3}
.card:nth-child(3){background:#e2f8f2}
.card:nth-child(4){background:#fff1dc}
.letter{font-size:2rem;font-weight:bold}
.dna{display:flex;justify-content:center;gap:12px;flex-wrap:wrap;margin:20px}
.dna span{padding:12px 16px;border-radius:12px;color:white;font-weight:bold}
.a{background:#e75a91}.t{background:#4388df}.g{background:#25a88a}.c{background:#e89a35}
.note{background:#fff4d9;border-left:5px solid #ffb638;padding:14px;border-radius:8px}
button{border:0;background:#6848d9;color:white;padding:12px 18px;border-radius:10px;font-size:1rem;margin:5px;cursor:pointer}
button:hover{background:#4b32a8}
#result{font-weight:bold;margin-top:12px}
footer{text-align:center;background:#302653;color:white;padding:25px}
</style>
</head>
<body>
<header>
<h1>🧬 Die Welt der DNA</h1>
<p>Aufbau, Aufgaben und spannende Fakten einfach erklärt</p>
</header>
<nav>
<a href="#was">Was ist DNA?</a>
<a href="#aufbau">Aufbau</a>
<a href="#aufgaben">Aufgaben</a>
<a href="#quiz">Quiz</a>
</nav>
<main>
<section class="hero" id="was">
<h2>🌟 Was ist DNA?</h2>
<p>DNA bedeutet <b>Desoxyribonukleinsäure</b>. Sie enthält die Erbinformation eines Lebewesens. Diese Informationen helfen den Zellen dabei, ihre Aufgaben zu erfüllen.</p>
<div class="note">💡 Merke: Die DNA speichert Erbinformationen und gibt sie bei Zellteilungen weiter.</div>
</section>

<section id="aufbau">
<h2>🔬 Wie ist DNA aufgebaut?</h2>
<p>Die DNA besteht aus zwei Strängen, die wie eine verdrehte Leiter aussehen. Diese Form heißt <b>Doppelhelix</b>.</p>
<p>Die DNA besteht aus vielen kleinen Bausteinen. Ein Baustein heißt Nukleotid und enthält Zucker, Phosphat und eine Base.</p>
<h3>Die vier DNA-Basen</h3>
<div class="cards">
<div class="card"><div class="letter" style="color:#e75a91">A</div><b>Adenin</b></div>
<div class="card"><div class="letter" style="color:#4388df">T</div><b>Thymin</b></div>
<div class="card"><div class="letter" style="color:#25a88a">G</div><b>Guanin</b></div>
<div class="card"><div class="letter" style="color:#e89a35">C</div><b>Cytosin</b></div>
</div>
<h3>Welche Basen passen zusammen?</h3>
<div class="dna">
<span class="a">A</span><span class="t">T</span>
<span class="g">G</span><span class="c">C</span>
</div>
<p class="note">Adenin passt zu Thymin (A–T). Guanin passt zu Cytosin (G–C).</p>
</section>

<section id="aufgaben">
<h2>🎯 Welche Aufgaben hat die DNA?</h2>
<div class="cards">
<div class="card"><h3>📦 Speicherung</h3><p>Die DNA speichert die Erbinformation.</p></div>
<div class="card"><h3>🔁 Weitergabe</h3><p>Sie wird vor einer Zellteilung kopiert.</p></div>
<div class="card"><h3>🏗️ Proteine</h3><p>Sie enthält Informationen, die Zellen zur Herstellung von Proteinen nutzen.</p></div>
<div class="card"><h3>🌱 Entwicklung</h3><p>Die Erbinformation beeinflusst die Entwicklung und Funktion von Zellen.</p></div>
</div>
</section>

<section id="quiz">
<h2>🧠 Teste dein Wissen!</h2>
<p id="question">1. Wie heißt die typische Form der DNA?</p>
<div id="answers">
<button onclick="answer(false)">Einzelkreis</button>
<button onclick="answer(true)">Doppelhelix</button>
<button onclick="answer(false)">Würfel</button>
</div>
<p id="result"></p>
<button onclick="nextQuestion()">Nächste Frage ➜</button>
</section>
</main>
<footer>
<p>🧬 DNA – Aufbau und Aufgaben</p>
<p>Eine kleine Lernseite für den Biologieunterricht</p>
</footer>
<script>
const questions=[
{q:"1. Wie heißt die typische Form der DNA?",a:["Einzelkreis","Doppelhelix","Würfel"],c:1},
{q:"2. Welche Basen passen zusammen?",a:["A und T","A und G","T und C"],c:0},
{q:"3. Was speichert die DNA?",a:["Wasser","Erbinformation","Sauerstoff"],c:1},
{q:"4. Woraus besteht ein Nukleotid?",a:["Zucker, Phosphat und Base","Nur aus Wasser","Aus Eiweiß"],c:0}
];
let current=0;
function answer(ok){
const r=document.getElementById("result");
const buttons=document.querySelectorAll("#answers button");
buttons.forEach(b=>b.disabled=true);
r.textContent=ok?"🎉 Richtig! Sehr gut!":"💡 Leider falsch. Die richtige Antwort ist: "+questions[current].a[questions[current].c];
r.style.color=ok?"#15966c":"#d34b70";
}
function nextQuestion(){
current=(current+1)%questions.length;
document.getElementById("question").textContent=questions[current].q;
document.getElementById("result").textContent="";
document.getElementById("answers").innerHTML=questions[current].a.map((a,i)=>'<button onclick="answer('+ (i===questions[current].c) +')">'+a+'</button>').join("");
}
</script>
</body>
</html>
