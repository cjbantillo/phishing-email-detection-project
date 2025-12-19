<template>
  <div class="stats-section" v-if="statistics">
    <div class="section-header">
      <TrendingUp :size="28" />
      <h2>Usage Statistics</h2>
      <button @click="$emit('refresh')" class="btn-refresh">
        <RefreshCw :size="18" />
        <span>Refresh</span>
      </button>
    </div>

    <div class="stats-row">
      <!-- Total Predictions Card -->
      <div class="stat-card">
        <div class="stat-icon-wrapper primary-gradient">
          <Activity :size="28" />
        </div>
        <div class="stat-content">
          <span class="stat-value">{{ statistics.total_predictions }}</span>
          <span class="stat-label">Total Predictions</span>
        </div>
      </div>

      <!-- Phishing Detected Card -->
      <div class="stat-card danger-card">
        <div class="stat-icon-wrapper danger-gradient">
          <AlertTriangle :size="28" />
        </div>
        <div class="stat-content">
          <span class="stat-value">{{ statistics.phishing_detected }}</span>
          <span class="stat-label">Phishing Detected</span>
          <span class="stat-percentage"
            >{{ statistics.phishing_percentage }}%</span
          >
        </div>
      </div>

      <!-- Legitimate Emails Card -->
      <div class="stat-card safe-card">
        <div class="stat-icon-wrapper safe-gradient">
          <ShieldCheck :size="28" />
        </div>
        <div class="stat-content">
          <span class="stat-value">{{ statistics.legitimate_detected }}</span>
          <span class="stat-label">Legitimate Emails</span>
          <span class="stat-percentage"
            >{{ 100 - statistics.phishing_percentage }}%</span
          >
        </div>
      </div>

      <!-- Average Confidence Card -->
      <div class="stat-card">
        <div class="stat-icon-wrapper accent-gradient">
          <Percent :size="28" />
        </div>
        <div class="stat-content">
          <span class="stat-value">{{ statistics.average_confidence }}%</span>
          <span class="stat-label">Avg Confidence</span>
        </div>
      </div>

      <!-- Model Accuracy Card -->
      <div class="stat-card highlight-card">
        <div class="stat-icon-wrapper success-gradient">
          <Target :size="28" />
        </div>
        <div class="stat-content">
          <span class="stat-value">{{ statistics.model_accuracy }}%</span>
          <span class="stat-label">Model Accuracy</span>
          <span class="stat-type">{{ statistics.model_type }}</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import {
  TrendingUp,
  Activity,
  AlertTriangle,
  ShieldCheck,
  Percent,
  RefreshCw,
  Target,
} from "lucide-vue-next";

export default {
  name: "StatisticsCard",
  components: {
    TrendingUp,
    Activity,
    AlertTriangle,
    ShieldCheck,
    Percent,
    RefreshCw,
    Target,
  },
  props: {
    statistics: {
      type: Object,
      default: null,
    },
  },
  emits: ["refresh"],
};
</script>

<style scoped>
.stats-section {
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
  flex: 1;
}

.btn-refresh {
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.625rem 1.25rem;
  background: hsl(var(--card));
  border: 1px solid hsl(var(--border));
  border-radius: calc(var(--radius) + 2px);
  color: hsl(var(--foreground));
  font-size: 0.875rem;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s ease;
}

.btn-refresh:hover {
  background: hsl(var(--muted));
  border-color: hsl(var(--primary) / 0.3);
  transform: translateY(-1px);
  box-shadow: 0 2px 4px rgb(0 0 0 / 0.05);
}

.btn-refresh svg {
  transition: transform 0.3s ease;
}

.btn-refresh:hover svg {
  transform: rotate(180deg);
}

.stats-row {
  display: grid;
  grid-template-columns: repeat(5, 1fr);
  gap: 1rem;
}

.stat-card {
  background: hsl(var(--card));
  border: 1px solid hsl(var(--border));
  border-radius: calc(var(--radius) + 4px);
  padding: 1.5rem;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1rem;
  transition: all 0.2s ease;
  position: relative;
  overflow: hidden;
}

.stat-card::before {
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

.stat-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 16px -4px rgb(0 0 0 / 0.1);
  border-color: hsl(var(--primary) / 0.3);
}

.stat-card:hover::before {
  opacity: 1;
}

.danger-card::before {
  background: linear-gradient(90deg, hsl(0, 84%, 60%), hsl(0, 84%, 70%));
}

.safe-card::before {
  background: linear-gradient(90deg, hsl(160, 84%, 39%), hsl(160, 84%, 50%));
}

.highlight-card {
  background: linear-gradient(
    135deg,
    hsl(var(--primary) / 0.05) 0%,
    hsl(var(--primary) / 0.02) 100%
  );
  border: 2px solid hsl(var(--primary) / 0.2);
}

.highlight-card::before {
  opacity: 1;
}

.stat-icon-wrapper {
  width: 56px;
  height: 56px;
  border-radius: calc(var(--radius) + 2px);
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  transition: all 0.2s ease;
}

.stat-card:hover .stat-icon-wrapper {
  transform: scale(1.1);
}

.primary-gradient {
  background: linear-gradient(
    135deg,
    hsl(var(--primary)) 0%,
    hsl(var(--primary) / 0.8) 100%
  );
}

.danger-gradient {
  background: linear-gradient(
    135deg,
    hsl(0, 84%, 60%) 0%,
    hsl(0, 84%, 70%) 100%
  );
}

.safe-gradient {
  background: linear-gradient(
    135deg,
    hsl(160, 84%, 39%) 0%,
    hsl(160, 84%, 50%) 100%
  );
}

.accent-gradient {
  background: linear-gradient(
    135deg,
    hsl(45, 93%, 47%) 0%,
    hsl(45, 93%, 57%) 100%
  );
}

.success-gradient {
  background: linear-gradient(
    135deg,
    hsl(160, 84%, 39%) 0%,
    hsl(160, 84%, 50%) 100%
  );
}

.stat-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.25rem;
  text-align: center;
}

.stat-value {
  font-size: 2rem;
  font-weight: 700;
  color: hsl(var(--foreground));
  line-height: 1;
}

.stat-label {
  font-size: 0.8125rem;
  font-weight: 500;
  color: hsl(var(--muted-foreground));
  text-transform: uppercase;
  letter-spacing: 0.05em;
}

.stat-percentage {
  font-size: 0.75rem;
  font-weight: 600;
  color: hsl(var(--primary));
  margin-top: 0.125rem;
}

.stat-type {
  font-size: 0.75rem;
  color: hsl(var(--muted-foreground));
  margin-top: 0.125rem;
}

@media (max-width: 1200px) {
  .stats-row {
    grid-template-columns: repeat(3, 1fr);
  }
}

@media (max-width: 768px) {
  .stats-row {
    grid-template-columns: repeat(2, 1fr);
  }

  .stat-icon-wrapper {
    width: 48px;
    height: 48px;
  }

  .stat-icon-wrapper svg {
    width: 24px;
    height: 24px;
  }

  .stat-value {
    font-size: 1.5rem;
  }

  .btn-refresh span {
    display: none;
  }
}

@media (max-width: 480px) {
  .stats-row {
    grid-template-columns: 1fr;
  }
}
</style>
