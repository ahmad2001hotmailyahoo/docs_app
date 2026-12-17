import { Controller } from "@hotwired/stimulus"
import { Editor } from "@tiptap/core"
import StarterKit from "@tiptap/starter-kit"

export default class extends Controller {
  static targets = ["editor", "title", "status"]
  static values = { url: String, content: String, editable: Boolean }

  connect() {
    this.editor = new Editor({
      element: this.editorTarget,
      extensions: [StarterKit],
      content: this.contentValue,
      editable: this.editableValue,
      onUpdate: () => this.scheduleSave(),
      onTransaction: () => this.refreshToolbar(),
    })
  }

  disconnect() {
    clearTimeout(this.timer)
    this.editor?.destroy()
  }

  command(event) {
    const chain = this.editor.chain().focus()
    switch (event.currentTarget.dataset.command) {
      case "bold": chain.toggleBold().run(); break
      case "italic": chain.toggleItalic().run(); break
      case "underline": chain.toggleUnderline().run(); break
      case "h1": chain.toggleHeading({ level: 1 }).run(); break
      case "h2": chain.toggleHeading({ level: 2 }).run(); break
      case "bullet": chain.toggleBulletList().run(); break
      case "ordered": chain.toggleOrderedList().run(); break
    }
  }

  scheduleSave() {
    this.setStatus("Unsaved changes…")
    clearTimeout(this.timer)
    this.timer = setTimeout(() => this.save(), 1000)
  }

  refreshToolbar() {
    if (!this.editor) return
    const checks = {
        bold: () => this.editor.isActive("bold"),
        italic: () => this.editor.isActive("italic"),
        underline: () => this.editor.isActive("underline"),
        h1: () => this.editor.isActive("heading", { level: 1 }),
        h2: () => this.editor.isActive("heading", { level: 2 }),
        bullet: () => this.editor.isActive("bulletList"),
        ordered: () => this.editor.isActive("orderedList"),
    }
    this.element.querySelectorAll("[data-command]").forEach((button) => {
        const check = checks[button.dataset.command]
        button.dataset.active = check ? check() : false
    })
    }

  async save() {
    this.setStatus("Saving…")
    try {
      const response = await fetch(this.urlValue, {
        method: "PATCH",
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content,
        },
        body: JSON.stringify({
          document: { title: this.titleTarget.value, content: this.editor.getHTML() },
        }),
      })
      if (!response.ok) {
        const data = await response.json().catch(() => ({}))
        throw new Error((data.errors || []).join(", ") || `Error ${response.status}`)
      }
      this.setStatus("Saved")
    } catch (error) {
      this.setStatus(`Save failed: ${error.message}`)
    }
  }

  setStatus(text) {
    this.statusTarget.textContent = text
  }
}
