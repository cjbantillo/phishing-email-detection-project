<template>
  <div class="samples-section">
    <div class="section-header">
      <Clipboard :size="28" />
      <h2>Sample Test Cases</h2>
    </div>
    <p class="section-description">
      Try these examples to see the model in action
    </p>

    <div class="samples-grid">
      <div
        v-for="(sample, index) in samples"
        :key="index"
        class="sample-card"
        @click="$emit('loadSample', sample)"
      >
        <div class="card-header-badge">
          <span class="sample-badge" :class="sample.type">
            <AlertTriangle v-if="sample.type === 'phishing'" :size="16" />
            <CheckCircle2 v-else :size="16" />
            {{ sample.type }}
          </span>
        </div>

        <div class="card-icon-wrapper" :class="sample.type + '-icon'">
          <Mail :size="32" />
        </div>

        <div class="card-content">
          <p class="sample-text">{{ sample.text.substring(0, 120) }}...</p>
        </div>

        <button class="btn-load">
          <ArrowRight :size="16" />
          <span>Load Sample</span>
        </button>
      </div>
    </div>
  </div>
</template>

<script>
import {
  Clipboard,
  AlertTriangle,
  CheckCircle2,
  ArrowRight,
  Mail,
} from "lucide-vue-next";

export default {
  name: "SampleEmails",
  components: {
    Clipboard,
    AlertTriangle,
    CheckCircle2,
    ArrowRight,
    Mail,
  },
  props: {
    samples: {
      type: Array,
      required: true,
    },
  },
  emits: ["loadSample"],
};
</script>

<style scoped>
.samples-section {
  margin-bottom: 2rem;
}

.section-header {
  display: flex;
  align-items: center;
  gap: 1rem;
  margin-bottom: 0.75rem;
  padding: 0 0.25rem;
}

.section-header svg {
  color: hsl(var(--primary));
}

.section-header h2 {
  font-size: 1.5rem;
  font-weight: 700;
  color: hsl(var(--foreground));
  margin: 0;
}

.section-description {
  color: hsl(var(--muted-foreground));
  margin-bottom: 1.5rem;
  padding: 0 0.25rem;
  font-size: 0.9375rem;
}

.samples-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 1rem;
}

.sample-card {
  background: hsl(var(--card));
  border: 1px solid hsl(var(--border));
  border-radius: calc(var(--radius) + 4px);
  padding: 1.5rem;
  cursor: pointer;
  transition: all 0.2s ease;
  display: flex;
  flex-direction: column;
  gap: 1rem;
  position: relative;
  overflow: hidden;
}

.sample-card::before {
  content: "";
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 3px;
  background: linear-gradient(
    90deg,
    hsl(var(--primary)),
    hsl(var(--primary) / 0.5)
  );
  opacity: 0;
  transition: opacity 0.2s ease;
}

.sample-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 16px -4px rgb(0 0 0 / 0.1);
  border-color: hsl(var(--primary) / 0.3);
}

.sample-card:hover::before {
  opacity: 1;
}

.card-header-badge {
  display: flex;
  justify-content: flex-start;
  margin-bottom: 0.5rem;
}

.sample-badge {
  display: inline-flex;
  align-items: center;
  gap: 0.375rem;
  padding: 0.375rem 0.75rem;
  border-radius: calc(var(--radius));
  font-size: 0.75rem;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.05em;
  transition: all 0.2s ease;
}

.sample-badge svg {
  flex-shrink: 0;
}

.sample-badge.phishing {
  background: hsl(0, 84%, 60% / 0.1);
  color: hsl(0, 84%, 60%);
  border: 1px solid hsl(0, 84%, 60% / 0.2);
}

.sample-badge.legitimate {
  background: hsl(160, 84%, 39% / 0.1);
  color: hsl(160, 84%, 39%);
  border: 1px solid hsl(160, 84%, 39% / 0.2);
}

.sample-card:hover .sample-badge {
  transform: scale(1.05);
}

.card-icon-wrapper {
  width: 56px;
  height: 56px;
  border-radius: calc(var(--radius) + 2px);
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.2s ease;
  margin: 0.5rem 0;
}

.phishing-icon {
  background: hsl(0, 84%, 60% / 0.1);
  color: hsl(0, 84%, 60%);
}

.legitimate-icon {
  background: hsl(160, 84%, 39% / 0.1);
  color: hsl(160, 84%, 39%);
}

.sample-card:hover .card-icon-wrapper {
  transform: scale(1.1) rotate(5deg);
}

.card-content {
  flex: 1;
  min-height: 80px;
}

.sample-text {
  font-size: 0.875rem;
  color: hsl(var(--muted-foreground));
  line-height: 1.6;
  margin: 0;
  display: -webkit-box;
  -webkit-line-clamp: 3;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.btn-load {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.5rem;
  padding: 0.75rem 1rem;
  background: hsl(var(--primary));
  color: hsl(var(--primary-foreground));
  border: none;
  border-radius: var(--radius);
  font-size: 0.875rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.2s ease;
  margin-top: auto;
}

.btn-load:hover {
  background: hsl(var(--primary) / 0.9);
  transform: translateX(4px);
  gap: 0.75rem;
}

.btn-load svg {
  transition: transform 0.2s ease;
}

.btn-load:hover svg {
  transform: translateX(2px);
}

@media (max-width: 1024px) {
  .samples-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 768px) {
  .samples-grid {
    grid-template-columns: 1fr;
  }

  .card-icon-wrapper {
    width: 48px;
    height: 48px;
  }

  .card-icon-wrapper svg {
    width: 24px;
    height: 24px;
  }
}
</style>
