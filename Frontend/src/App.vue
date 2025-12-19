<template>
  <div id="app">
    <HeaderComponent />

    <main class="container">
      <ModelInfo :modelInfo="modelInfo" />

      <EmailInput
        v-model:emailText="emailText"
        :loading="loading"
        @analyze="analyzeEmail"
        @clear="clearInput"
        @loadSample="loadSample"
      />

      <ResultsDisplay :prediction="prediction" />

      <StatisticsCard :statistics="statistics" @refresh="refreshStats" />

      <SampleEmails :samples="sampleEmails" @loadSample="loadSpecificSample" />
    </main>

    <FooterComponent />
  </div>
</template>

<script>
import axios from "axios";
import HeaderComponent from "./components/HeaderComponent.vue";
import ModelInfo from "./components/ModelInfo.vue";
import EmailInput from "./components/EmailInput.vue";
import ResultsDisplay from "./components/ResultsDisplay.vue";
import StatisticsCard from "./components/StatisticsCard.vue";
import SampleEmails from "./components/SampleEmails.vue";
import FooterComponent from "./components/FooterComponent.vue";

export default {
  name: "App",
  components: {
    HeaderComponent,
    ModelInfo,
    EmailInput,
    ResultsDisplay,
    StatisticsCard,
    SampleEmails,
    FooterComponent,
  },
  data() {
    return {
      emailText: "",
      prediction: null,
      statistics: null,
      modelInfo: null,
      loading: false,
      sampleEmails: [
        {
          type: "phishing",
          text: "Urgent action required! Your account will be suspended. Click httpwwwsuspiciouslink immediately to verify your identity and avoid account closure.",
        },
        {
          type: "phishing",
          text: "Dear customer httpwwwbankverifycom urgent security update required please provide your password and credit card details to prevent account suspension act now",
        },
        {
          type: "legitimate",
          text: "Hello, I wanted to follow up on our meeting yesterday. Could you please send me the quarterly report when you get a chance? Thanks for your help with this project.",
        },
        {
          type: "phishing",
          text: "Congratulations you have won 1000000 dollars prize money please click httpwwwclaimprize to claim your reward immediately limited time offer act fast",
        },
      ],
    };
  },
  mounted() {
    this.fetchModelInfo();
    this.fetchStatistics();
  },
  methods: {
    async analyzeEmail() {
      if (!this.emailText.trim()) return;

      this.loading = true;
      try {
        const response = await axios.post("/api/predict", {
          email_text: this.emailText,
        });
        this.prediction = response.data;
        await this.fetchStatistics(); // Refresh stats after prediction
      } catch (error) {
        alert(
          "Error analyzing email: " +
            (error.response?.data?.error || error.message)
        );
      } finally {
        this.loading = false;
      }
    },

    async fetchStatistics() {
      try {
        const response = await axios.get("/api/statistics");
        this.statistics = response.data;
      } catch (error) {
        console.error("Error fetching statistics:", error);
      }
    },

    async fetchModelInfo() {
      try {
        const response = await axios.get("/api/model-info");
        this.modelInfo = response.data;
      } catch (error) {
        console.error("Error fetching model info:", error);
      }
    },

    refreshStats() {
      this.fetchStatistics();
    },

    clearInput() {
      this.emailText = "";
      this.prediction = null;
    },

    loadSample() {
      const randomSample =
        this.sampleEmails[Math.floor(Math.random() * this.sampleEmails.length)];
      this.emailText = randomSample.text;
      this.prediction = null;
    },

    loadSpecificSample(sample) {
      this.emailText = sample.text;
      this.prediction = null;
      window.scrollTo({ top: 0, behavior: "smooth" });
    },

    formatTimestamp(timestamp) {
      return new Date(timestamp).toLocaleString();
    },
  },
};
</script>
