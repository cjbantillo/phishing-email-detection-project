<template>
  <div
    v-if="prediction"
    class="card result-card"
    :class="prediction.is_phishing ? 'danger' : 'safe'"
  >
    <div class="card-header">
      <Target :size="24" />
      <h2>Analysis Results</h2>
    </div>

    <div class="result-main">
      <div
        class="result-badge"
        :class="prediction.is_phishing ? 'badge-danger' : 'badge-safe'"
      >
        <AlertTriangle v-if="prediction.is_phishing" :size="24" />
        <CheckCircle2 v-else :size="24" />
        <span>{{
          prediction.is_phishing ? "PHISHING DETECTED" : "LEGITIMATE EMAIL"
        }}</span>
      </div>

      <div class="confidence-meter">
        <div class="confidence-label">Confidence Level</div>
        <div class="confidence-bar">
          <div
            class="confidence-fill"
            :style="{ width: prediction.confidence + '%' }"
            :class="prediction.is_phishing ? 'fill-danger' : 'fill-safe'"
          ></div>
        </div>
        <div class="confidence-value">{{ prediction.confidence }}%</div>
      </div>

      <div class="result-details">
        <div class="detail-item">
          <FileText :size="16" class="detail-icon" />
          <div>
            <span class="detail-label">Email Length</span>
            <span class="detail-value"
              >{{ prediction.email_length }} characters</span
            >
          </div>
        </div>
        <div class="detail-item">
          <Type :size="16" class="detail-icon" />
          <div>
            <span class="detail-label">Word Count</span>
            <span class="detail-value">{{ prediction.word_count }} words</span>
          </div>
        </div>
        <div class="detail-item">
          <Clock :size="16" class="detail-icon" />
          <div>
            <span class="detail-label">Analysis Time</span>
            <span class="detail-value">{{
              formatTimestamp(prediction.timestamp)
            }}</span>
          </div>
        </div>
        <div class="detail-item" v-if="prediction.ai_enhanced">
          <Sparkles :size="16" class="detail-icon" />
          <div>
            <span class="detail-label">AI Enhanced</span>
            <span class="detail-value">Gemini Pro</span>
          </div>
        </div>
      </div>
    </div>

    <!-- AI-Enhanced Explanation -->
    <div
      v-if="prediction.explanation && prediction.ai_enhanced"
      class="ai-analysis"
    >
      <div class="ai-header">
        <Sparkles :size="20" />
        <h3>AI Analysis</h3>
        <span class="ai-badge">Gemini Pro</span>
      </div>
      <p class="ai-explanation">{{ prediction.explanation }}</p>

      <div
        v-if="prediction.indicators && prediction.indicators.length > 0"
        class="indicators-section"
      >
        <h4>Detected Indicators:</h4>
        <ul class="indicators-list">
          <li v-for="(indicator, index) in prediction.indicators" :key="index">
            <ChevronRight :size="16" />
            {{ indicator }}
          </li>
        </ul>
      </div>

      <div v-if="prediction.risk_level" class="risk-level">
        <Shield :size="18" />
        <span
          >Risk Level:
          <strong :class="getRiskClass(prediction.risk_level)">{{
            prediction.risk_level.toUpperCase()
          }}</strong></span
        >
      </div>
    </div>

    <div class="result-explanation" v-else-if="prediction.is_phishing">
      <div class="explanation-header">
        <AlertCircle :size="20" />
        <h3>Warning Signs Detected</h3>
      </div>
      <p>
        This email exhibits characteristics commonly found in phishing attempts:
      </p>
      <ul>
        <li>
          <ChevronRight :size="16" /> Suspicious URL patterns or flattened links
        </li>
        <li><ChevronRight :size="16" /> Urgency-based language manipulation</li>
        <li>
          <ChevronRight :size="16" /> Potential obfuscation or encoding
          techniques
        </li>
        <li><ChevronRight :size="16" /> Unusual linguistic patterns</li>
      </ul>
      <div class="advice">
        <Info :size="18" />
        <div>
          <strong>Recommendation:</strong> Do not click any links or respond.
          Verify through official channels.
        </div>
      </div>
    </div>

    <div class="result-explanation safe-explanation" v-else>
      <div class="explanation-header">
        <CheckCircle :size="20" />
        <h3>Email Appears Safe</h3>
      </div>
      <p>
        This email shows normal communication patterns and does not exhibit
        common phishing indicators. However, always remain vigilant with
        unexpected requests.
      </p>
    </div>
  </div>
</template>

<script>
import {
  Target,
  AlertTriangle,
  CheckCircle2,
  FileText,
  Type,
  Clock,
  AlertCircle,
  Info,
  CheckCircle,
  ChevronRight,
  Sparkles,
  Shield,
} from "lucide-vue-next";

export default {
  name: "ResultsDisplay",
  components: {
    Target,
    AlertTriangle,
    CheckCircle2,
    FileText,
    Type,
    Clock,
    AlertCircle,
    Info,
    CheckCircle,
    ChevronRight,
    Sparkles,
    Shield,
  },
  props: {
    prediction: {
      type: Object,
      default: null,
    },
  },
  methods: {
    formatTimestamp(timestamp) {
      return new Date(timestamp).toLocaleString();
    },
    getRiskClass(riskLevel) {
      const classes = {
        high: "risk-high",
        medium: "risk-medium",
        low: "risk-low",
        safe: "risk-safe",
      };
      return classes[riskLevel] || "risk-medium";
    },
  },
};
</script>

<style scoped>
.ai-analysis {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 1.5rem;
  border-radius: 12px;
  margin-top: 1.5rem;
}

.ai-header {
  display: flex;
  align-items: center;
  gap: 0.75rem;
  margin-bottom: 1rem;
}

.ai-header h3 {
  margin: 0;
  font-size: 1.125rem;
  flex: 1;
}

.ai-badge {
  background: rgba(255, 255, 255, 0.2);
  padding: 0.25rem 0.75rem;
  border-radius: 12px;
  font-size: 0.75rem;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.ai-explanation {
  line-height: 1.7;
  margin-bottom: 1.25rem;
  opacity: 0.95;
}

.indicators-section h4 {
  font-size: 0.95rem;
  margin-bottom: 0.75rem;
  opacity: 0.9;
}

.indicators-list {
  list-style: none;
  padding: 0;
  margin: 0;
}

.indicators-list li {
  display: flex;
  align-items: flex-start;
  gap: 0.5rem;
  margin-bottom: 0.5rem;
  padding: 0.5rem;
  background: rgba(255, 255, 255, 0.1);
  border-radius: 6px;
  font-size: 0.9rem;
}

.indicators-list svg {
  flex-shrink: 0;
  margin-top: 0.2rem;
}

.risk-level {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  margin-top: 1.25rem;
  padding: 0.75rem 1rem;
  background: rgba(255, 255, 255, 0.15);
  border-radius: 8px;
  font-size: 0.95rem;
}

.risk-high {
  color: #fecaca;
  font-weight: 700;
}

.risk-medium {
  color: #fde68a;
  font-weight: 700;
}

.risk-low {
  color: #bfdbfe;
  font-weight: 700;
}

.risk-safe {
  color: #a7f3d0;
  font-weight: 700;
}
</style>
