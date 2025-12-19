<template>
  <footer class="footer">
    <div class="container">
      <div class="footer-content">
        <!-- Project Info -->
        <div class="footer-section">
          <div class="footer-brand">
            <div class="brand-icon">
              <ShieldCheck :size="32" />
            </div>
            <div class="brand-text">
              <h3>Phishing Detector</h3>
              <p>AI-Powered Email Security</p>
            </div>
          </div>
        </div>

        <!-- Project Details -->
        <div class="footer-section">
          <h4 class="footer-heading">
            <GraduationCap :size="18" />
            Academic Project
          </h4>
          <ul class="footer-links">
            <li>
              <BookOpen :size="14" />
              IT 113 Thesis Project
            </li>
            <li>
              <Calendar :size="14" />
              December 2025
            </li>
            <li>
              <Award :size="14" />
              Machine Learning Research
            </li>
          </ul>
        </div>

        <!-- Model Statistics -->
        <div class="footer-section">
          <h4 class="footer-heading">
            <BarChart3 :size="18" />
            Model Performance
          </h4>
          <ul class="footer-links">
            <li>
              <Target :size="14" />
              98.54% Accuracy
            </li>
            <li>
              <Database :size="14" />
              82,486 Training Samples
            </li>
            <li>
              <Cpu :size="14" />
              Random Forest + TF-IDF
            </li>
          </ul>
        </div>

        <!-- Technologies -->
        <div class="footer-section">
          <h4 class="footer-heading">
            <Code :size="18" />
            Technologies
          </h4>
          <ul class="footer-links">
            <li>
              <Zap :size="14" />
              Vue.js 3 + Vite
            </li>
            <li>
              <Server :size="14" />
              Flask REST API
            </li>
            <li>
              <Sparkles :size="14" />
              Google Gemini AI
            </li>
          </ul>
        </div>
      </div>

      <!-- Footer Bottom -->
      <div class="footer-bottom">
        <div class="footer-divider"></div>
        <div class="footer-credits">
          <p>
            <Heart :size="14" class="heart-icon" />
            Built with passion for cybersecurity education
          </p>
          <p class="copyright">© 2025 IT 113 Project. All rights reserved.</p>
        </div>
      </div>
    </div>
  </footer>
</template>

<script>
import {
  ShieldCheck,
  GraduationCap,
  BookOpen,
  Calendar,
  Award,
  BarChart3,
  Target,
  Database,
  Cpu,
  Code,
  Zap,
  Server,
  Sparkles,
  Heart,
} from "lucide-vue-next";

export default {
  name: "FooterComponent",
  components: {
    ShieldCheck,
    GraduationCap,
    BookOpen,
    Calendar,
    Award,
    BarChart3,
    Target,
    Database,
    Cpu,
    Code,
    Zap,
    Server,
    Sparkles,
    Heart,
  },
};
</script>

<style scoped>
.footer {
  background: hsl(var(--card));
  border-top: 1px solid hsl(var(--border));
  padding: 3rem 0 1.5rem;
  margin-top: 4rem;
}

.footer-content {
  display: grid;
  grid-template-columns: 1.5fr 1fr 1fr 1fr;
  gap: 2rem;
  margin-bottom: 2rem;
}

.footer-section {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.footer-brand {
  display: flex;
  align-items: center;
  gap: 1rem;
}

.brand-icon {
  width: 56px;
  height: 56px;
  background: linear-gradient(
    135deg,
    hsl(var(--primary)) 0%,
    hsl(var(--primary) / 0.8) 100%
  );
  border-radius: calc(var(--radius) + 2px);
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  flex-shrink: 0;
}

.brand-text h3 {
  font-size: 1.25rem;
  font-weight: 700;
  color: hsl(var(--foreground));
  margin: 0 0 0.25rem 0;
}

.brand-text p {
  font-size: 0.875rem;
  color: hsl(var(--muted-foreground));
  margin: 0;
}

.footer-heading {
  font-size: 0.9375rem;
  font-weight: 600;
  color: hsl(var(--foreground));
  margin: 0;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.footer-heading svg {
  color: hsl(var(--primary));
}

.footer-links {
  list-style: none;
  padding: 0;
  margin: 0;
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.footer-links li {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  font-size: 0.875rem;
  color: hsl(var(--muted-foreground));
  transition: all 0.2s ease;
}

.footer-links li svg {
  color: hsl(var(--primary) / 0.6);
  flex-shrink: 0;
}

.footer-links li:hover {
  color: hsl(var(--foreground));
  transform: translateX(4px);
}

.footer-links li:hover svg {
  color: hsl(var(--primary));
}

.footer-bottom {
  margin-top: 2rem;
}

.footer-divider {
  height: 1px;
  background: hsl(var(--border));
  margin-bottom: 1.5rem;
}

.footer-credits {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 1rem;
}

.footer-credits p {
  font-size: 0.875rem;
  color: hsl(var(--muted-foreground));
  margin: 0;
  display: flex;
  align-items: center;
  gap: 0.375rem;
}

.heart-icon {
  color: #ef4444;
  animation: heartbeat 1.5s ease-in-out infinite;
}

@keyframes heartbeat {
  0%,
  100% {
    transform: scale(1);
  }
  10%,
  30% {
    transform: scale(1.1);
  }
  20%,
  40% {
    transform: scale(0.9);
  }
}

.copyright {
  font-weight: 500;
}

@media (max-width: 1024px) {
  .footer-content {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 768px) {
  .footer {
    padding: 2rem 0 1rem;
  }

  .footer-content {
    grid-template-columns: 1fr;
    gap: 2rem;
  }

  .footer-credits {
    flex-direction: column;
    text-align: center;
    gap: 0.5rem;
  }

  .brand-icon {
    width: 48px;
    height: 48px;
  }

  .brand-icon svg {
    width: 24px;
    height: 24px;
  }
}
</style>
