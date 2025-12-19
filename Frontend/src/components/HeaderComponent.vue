<template>
  <header class="header">
    <div class="container">
      <div class="header-content">
        <div class="header-icon">
          <ShieldCheck :size="40" :stroke-width="2.5" />
        </div>
        <div class="header-text">
          <h1>Phishing Email Detector</h1>
          <p class="subtitle">
            AI-Powered Email Security Analysis | IT 113 Project
          </p>
        </div>
      </div>
    </div>
  </header>
</template>

<script>
import { ShieldCheck } from "lucide-vue-next";

export default {
  name: "HeaderComponent",
  components: {
    ShieldCheck,
  },
};
</script>
