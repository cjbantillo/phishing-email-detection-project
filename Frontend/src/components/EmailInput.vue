<template>
  <div class="card">
    <div class="card-header">
      <Mail :size="24" />
      <h2>Test Email Content</h2>
    </div>
    <p class="help-text">
      Paste or type an email to analyze for phishing indicators
    </p>

    <textarea
      :value="emailText"
      @input="$emit('update:emailText', $event.target.value)"
      class="email-input"
      placeholder="Enter email content here... (e.g., 'Urgent! Your account will be suspended. Click here: httpwwwsuspiciouslink...')"
      rows="8"
    ></textarea>

    <div class="button-group-spaced">
      <button
        @click="$emit('analyze')"
        class="btn btn-primary"
        :disabled="!emailText.trim() || loading"
      >
        <Loader2 v-if="loading" :size="18" class="animate-spin" />
        <Search v-else :size="18" />
        {{ loading ? "Analyzing..." : "Analyze Email" }}
      </button>
      <button
        @click="$emit('clear')"
        class="btn btn-secondary"
        :disabled="!emailText.trim()"
      >
        <Trash2 :size="18" />
        Clear
      </button>
      <button @click="$emit('loadSample')" class="btn btn-secondary">
        <FileText :size="18" />
        Load Sample
      </button>
    </div>
  </div>
</template>

<script>
import { Mail, Search, Trash2, FileText, Loader2 } from "lucide-vue-next";

export default {
  name: "EmailInput",
  components: {
    Mail,
    Search,
    Trash2,
    FileText,
    Loader2,
  },
  props: {
    emailText: {
      type: String,
      required: true,
    },
    loading: {
      type: Boolean,
      default: false,
    },
  },
  emits: ["update:emailText", "analyze", "clear", "loadSample"],
};
</script>

<style scoped>
.button-group-spaced {
  display: flex;
  gap: 1.5rem;
  flex-wrap: wrap;
}

@media (max-width: 640px) {
  .button-group-spaced {
    gap: 1rem;
  }
}
</style>
