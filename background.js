// Create or update context menu with current language
function setupContextMenu() {
  chrome.contextMenus.removeAll(() => {
    chrome.contextMenus.create({
      id: "copy-as-markdown-link",
      title: chrome.i18n.getMessage("contextMenuTitle"),
      contexts: ["selection"]
    });
  });
}

// Update context menu on browser startup (supports language switching)
chrome.runtime.onStartup.addListener(setupContextMenu);

// Create context menu when extension is installed
chrome.runtime.onInstalled.addListener(setupContextMenu);

async function copyMarkdownLink(tab, selectedText) {
  if (!tab || typeof tab.id !== "number" || !tab.url) {
    return;
  }

  let text = selectedText;
  if (typeof text !== "string") {
    try {
      const results = await chrome.scripting.executeScript({
        target: { tabId: tab.id },
        func: () => window.getSelection?.().toString() ?? ""
      });
      text = results?.[0]?.result;
    } catch {
      return;
    }
  }

  const normalizedText = typeof text === "string" ? text.trim() : "";
  if (!normalizedText) {
    return;
  }

  const markdownLink = `[${normalizedText}](${tab.url})`;

  try {
    await chrome.scripting.executeScript({
      target: { tabId: tab.id },
      func: copyTextToClipboard,
      args: [markdownLink]
    });
  } catch (error) {
    console.error("Failed to copy:", error);
  }
}

// Handle context menu click
chrome.contextMenus.onClicked.addListener(async (info, tab) => {
  if (info.menuItemId === "copy-as-markdown-link") {
    await copyMarkdownLink(tab, info.selectionText);
  }
});

chrome.commands.onCommand.addListener(async (command) => {
  if (command !== "copy-as-markdown-link") {
    return;
  }

  try {
    const [tab] = await chrome.tabs.query({ active: true, currentWindow: true });
    if (tab) {
      await copyMarkdownLink(tab);
    }
  } catch {
    return;
  }
});

// Function to be executed in page context
function copyTextToClipboard(text) {
  const fallbackCopy = (fallbackText) => {
    const textArea = document.createElement("textarea");
    textArea.value = fallbackText;
    textArea.style.position = "fixed";
    textArea.style.left = "-9999px";
    document.body.appendChild(textArea);
    textArea.select();

    try {
      document.execCommand("copy");
    } catch (err) {
      console.error("Failed to copy text:", err);
    }

    document.body.removeChild(textArea);
  };

  if (navigator.clipboard && navigator.clipboard.writeText) {
    navigator.clipboard.writeText(text).catch(() => {
      fallbackCopy(text);
    });
  } else {
    fallbackCopy(text);
  }
}
