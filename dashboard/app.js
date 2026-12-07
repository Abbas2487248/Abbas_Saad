document.getElementById("year").textContent = new Date().getFullYear();

const statusText = document.getElementById("statusText");
const params = new URLSearchParams(window.location.search);
if (params.get("notice") === "published") {
  statusText.textContent = "لوحة ABBAS SAAD جاهزة. افحص GitHub Actions لمعرفة حالة السيرفر.";
} else {
  statusText.textContent = "حالة الجلسة تُعرض داخل GitHub Actions.";
}