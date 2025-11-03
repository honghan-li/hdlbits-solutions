document.getElementById("uiload_select").value = 0
document.getElementById("uiload_load").click()
setTimeout(() => {
    console.log(Array.from(document.querySelectorAll('.CodeMirror-line')).map(line => line.textContent).join('\n'))
    document.getElementsByClassName("vlgstat_link")[1].click()
}, 1000);
