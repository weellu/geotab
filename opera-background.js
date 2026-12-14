// Opera ei salli uuden välilehden korvaamista (Speed Dial pysyy),
// joten Geotab avataan työkalupalkin painikkeesta.
chrome.action.onClicked.addListener(function() {
  chrome.tabs.create({ url: chrome.runtime.getURL('geotab.html') });
});
