// Keeps the tour steady on ordinary laptops. Runs before the tour's own code.
// The sharpest pictures (home/day/0.jpg to 7.jpg, 4096 px) need well over 500 MB of memory. On computers with little free memory the tour
// then shows an error or restarts over and over, so it stops at the 2048 px ones (_phone). To use the sharpest, add ?sharp to the address.
// If the browser still drops the 3D view, the tour restarts with the smallest pictures, and after that it asks the visitor to reload.
let drops = 0; try { drops = +sessionStorage.getItem('tour-drops') || 0; } catch { /* no storage: treat it as the first try */ }
const TOO_BIG = drops ? /(^|\/)home\/\w+\/\d+(_phone)?\.jpg$/ : new URLSearchParams(location.search).has('sharp') ? null : /(^|\/)home\/\w+\/\d+\.jpg$/;
const get = window.fetch;
window.fetch = (...a) => TOO_BIG?.test(String(a[0]?.url ?? a[0])) ? new Promise(() => {}) : get(...a); // a picture we don't want is never answered
addEventListener('webglcontextlost', (e) => { // comes before the tour's own listener, which reloads the page
  let kept = false; try { sessionStorage.setItem('tour-drops', drops ? 0 : 1); kept = true; } catch { /* can't count, so don't risk a loop */ }
  if (!drops && kept) return;
  e.stopImmediatePropagation(); e.preventDefault();
  const box = document.querySelector('#trouble'); box.querySelector('span').textContent = 'This device ran out of memory. Close other tabs, then try again.';
  box.querySelector('button').onclick = () => location.reload(); box.hidden = false;
}, true);
