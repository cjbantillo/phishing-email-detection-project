<template>
  <div v-if="modelInfo" class="model-info-section">
    <div class="section-header">
      <BarChart3 :size="28" />
      <h2>Model Performance</h2>
    </div>

    <div class="info-cards-grid">
      <!-- Algorithm Card -->
      <div class="info-card algorithm-card">
        <div class="card-icon">
          <Cpu :size="32" />
        </div>
        <div class="card-content">
          <span class="card-label">Algorithm</span>
          <span class="card-value">{{ modelInfo.algorithm }}</span>
          <span class="card-subtitle">{{ modelInfo.feature_extraction }}</span>
        </div>
      </div>

      <!-- Accuracy Card -->
      <div class="info-card accuracy-card">
        <div class="card-icon">
          <Target :size="32" />
        </div>
        <div class="card-content">
          <span class="card-label">Accuracy</span>
          <span class="card-value highlight">{{ modelInfo.accuracy }}%</span>
          <span class="card-subtitle"
            >{{ modelInfo.training_samples.toLocaleString() }} samples</span
          >
        </div>
      </div>

      <!-- Precision Card -->
      <div class="info-card precision-card">
        <div class="card-icon">
          <Zap :size="32" />
        </div>
        <div class="card-content">
          <span class="card-label">Precision</span>
          <span class="card-value highlight"
            >{{ modelInfo.precision_phishing }}%</span
          >
          <span class="card-subtitle">Low false positives</span>
        </div>
      </div>

      <!-- Recall Card -->
      <div class="info-card recall-card">
        <div class="card-icon">
          <Shield :size="32" />
        </div>
        <div class="card-content">
          <span class="card-label">Recall</span>
          <span class="card-value highlight"
            >{{ modelInfo.recall_phishing }}%</span
          >
          <span class="card-subtitle">Catches threats</span>
        </div>
      </div>

      <!-- AI Enhancement Card (if available) -->
      <div v-if="modelInfo.ai_enhanced" class="info-card ai-card">
        <div class="card-icon">
          <Sparkles :size="32" />
        </div>
        <div class="card-content">
          <span class="card-label">AI Enhanced</span>
          <span class="card-value">{{ modelInfo.ai_model }}</span>
          <span class="card-subtitle">Advanced analysis</span>
        </div>
      </div>

      <!-- Training Data Card -->
      <div class="info-card data-card">
        <div class="card-icon">
          <Database :size="32" />
        </div>
        <div class="card-content">
          <span class="card-label">Training Data</span>
          <span class="card-value"
            >{{ (modelInfo.training_samples / 1000).toFixed(1) }}K</span
          >
          <span class="card-subtitle">{{ modelInfo.test_split }} split</span>
        </div>
      </div>
    </div>

    <!-- Capabilities Section -->
    <div class="capabilities-card">
      <div class="capabilities-header">
        <CheckCircle :size="20" />
        <h3>Detection Capabilities</h3>
      </div>
      <div class="capabilities-grid">
        <div
          v-for="(capability, index) in modelInfo.capabilities"
          :key="index"
          class="capability-item"
        >
          <ChevronRight :size="16" />
          <span>{{ capability }}</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import {
  BarChart3,
  Cpu,
  Target,
  Zap,
  Shield,
  Sparkles,
  Database,
  CheckCircle,
  ChevronRight,
} from "lucide-vue-next";

export default {
  name: "ModelInfo",
  components: {
    BarChart3,
    Cpu,
    Target,
    Zap,
    Shield,
    Sparkles,
    Database,
    CheckCircle,
    ChevronRight,
  },
  props: {
    modelInfo: {
      type: Object,
      default: null,
    },
  },
};
</script>

<style scoped>
.model-info-section {
  margin-bottom: 2rem;
}

.section-header {
  display: flex;
  align-items: center;
  gap: 1rem;
  margin-bottom: 1.5rem;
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

.info-cards-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  grid-template-rows: repeat(2, 1fr);
  gap: 1rem;
  margin-bottom: 1.5rem;
}

.info-card {
  background: hsl(var(--card));
  border: 1px solid hsl(var(--border));
  border-radius: calc(var(--radius) + 4px);
  padding: 1.5rem;
  display: flex;
  flex-direction: column;
  gap: 1rem;
  transition: all 0.2s ease;
  position: relative;
  overflow: hidden;
}

.info-card::before {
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

.info-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 16px -4px rgb(0 0 0 / 0.1);
  border-color: hsl(var(--primary) / 0.3);
}

.info-card:hover::before {
  opacity: 1;
}

.card-icon {
  width: 56px;
  height: 56px;
  border-radius: calc(var(--radius) + 2px);
  display: flex;
  align-items: center;
  justify-content: center;
  background: hsl(var(--primary) / 0.08);
  color: hsl(var(--primary));
  transition: all 0.2s ease;
}

.info-card:hover .card-icon {
  background: hsl(var(--primary) / 0.15);
  transform: scale(1.05);
}

.algorithm-card .card-icon {
  background: hsl(173, 58%, 39% / 0.08);
  color: hsl(173, 58%, 39%);
}

.accuracy-card .card-icon {
  background: hsl(160, 84%, 39% / 0.08);
  color: hsl(160, 84%, 39%);
}

.precision-card .card-icon {
  background: hsl(45, 93%, 47% / 0.08);
  color: hsl(45, 93%, 47%);
}

.recall-card .card-icon {
  background: hsl(221, 83%, 53% / 0.08);
  color: hsl(221, 83%, 53%);
}

.ai-card .card-icon {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
}

.data-card .card-icon {
  background: hsl(280, 50%, 50% / 0.08);
  color: hsl(280, 50%, 50%);
}

.card-content {
  display: flex;
  flex-direction: column;
  gap: 0.375rem;
}

.card-label {
  font-size: 0.8125rem;
  font-weight: 500;
  color: hsl(var(--muted-foreground));
  text-transform: uppercase;
  letter-spacing: 0.05em;
}

.card-value {
  font-size: 1.5rem;
  font-weight: 700;
  color: hsl(var(--foreground));
  line-height: 1.2;
}

.card-value.highlight {
  color: hsl(var(--primary));
}

.card-subtitle {
  font-size: 0.8125rem;
  color: hsl(var(--muted-foreground));
  font-weight: 500;
}

.capabilities-card {
  background: hsl(var(--card));
  border: 1px solid hsl(var(--border));
  border-radius: calc(var(--radius) + 4px);
  padding: 1.5rem;
  border-left: 3px solid hsl(var(--primary));
}

.capabilities-header {
  display: flex;
  align-items: center;
  gap: 0.625rem;
  margin-bottom: 1.25rem;
  color: hsl(var(--primary));
}

.capabilities-header h3 {
  font-size: 1rem;
  font-weight: 600;
  margin: 0;
  color: hsl(var(--foreground));
}

.capabilities-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 0.75rem;
}

.capability-item {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.625rem;
  background: hsl(var(--muted) / 0.5);
  border-radius: var(--radius);
  font-size: 0.875rem;
  color: hsl(var(--foreground));
  transition: all 0.2s ease;
}

.capability-item:hover {
  background: hsl(var(--muted));
  transform: translateX(4px);
}

.capability-item svg {
  color: hsl(var(--primary));
  flex-shrink: 0;
}

@media (max-width: 1024px) {
  .info-cards-grid {
    grid-template-columns: repeat(2, 1fr);
    grid-template-rows: auto;
  }
}

@media (max-width: 768px) {
  .info-cards-grid {
    grid-template-columns: 1fr;
    grid-template-rows: auto;
  }

  .card-icon {
    width: 48px;
    height: 48px;
  }

  .card-icon svg {
    width: 24px;
    height: 24px;
  }

  .card-value {
    font-size: 1.25rem;
  }

  .capabilities-grid {
    grid-template-columns: 1fr;
  }
}
</style>
