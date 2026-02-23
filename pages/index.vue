<script setup>
const config = useRuntimeConfig();
const envs = [
  { key: 'APP_NAME', value: config.public.appName || 'Not set' },
  { key: 'API_URL', value: config.public.apiUrl || 'Not set' },
  { key: 'ENVIRONMENT', value: config.public.environment || 'Not set' },
  { key: 'VERSION', value: config.public.version || 'Not set' },
];
const title = 'Server Compass Demo Environment Variables';

useHead({ title });
</script>

<template>
  <div
    class="wrapper"
    :style="{
      background: 'radial-gradient(circle at 15% 20%, rgba(0,212,255,0.08), transparent 40%), linear-gradient(135deg, #090d1c 0%, #0b1526 50%, #0a0f1d 100%)',
      color: '#e7edff',
      fontFamily: 'system-ui, sans-serif',
      minHeight: '100vh',
      padding: '40px 20px',
    }"
  >
    <main style="max-width: 760px; margin: 0 auto;">
      <!-- Header card -->
      <div :style="cardStyle">
        <div :style="eyebrowStyle">Nuxt.js demo</div>
        <h1 style="font-size: clamp(24px, 4vw, 32px); margin: 0 0 8px;">Server Compass</h1>
        <p style="color: #9fb2d2; font-size: 15px; margin: 0;">
          A production-ready Nuxt.js application deployed with
          <a href="https://servercompass.app/" style="color: #00d4ff; text-decoration: none;">Server Compass</a>
          &mdash; self-host Nuxt.js on any VPS in minutes.
        </p>
        <p style="color: #4a6080; font-size: 13px; margin: 10px 0 0;">Served by Nuxt 3 + Nitro</p>
      </div>

      <!-- Public env vars -->
      <div :style="cardStyle">
        <div :style="sectionTitleCyan">Public Environment Variables</div>
        <div
          v-for="env in envs"
          :key="env.key"
          style="display: flex; justify-content: space-between; align-items: center; padding: 12px 0; border-bottom: 1px solid #1b2634; gap: 12px;"
        >
          <span style="font-weight: 600; color: #7fb4ff; font-size: 14px;">{{ env.key }}</span>
          <code
            :style="{
              background: 'rgba(255,255,255,0.04)',
              border: '1px solid #1c2942',
              padding: '4px 10px',
              borderRadius: '6px',
              fontSize: '13px',
              color: env.value !== 'Not set' ? '#e7edff' : '#f5d06f',
            }"
          >{{ env.value }}</code>
        </div>
      </div>

      <!-- Private vars notice -->
      <div :style="cardStyle">
        <div :style="sectionTitleMuted">Private Variables (Server-side only)</div>
        <p style="color: #4a6080; font-size: 13px; margin-bottom: 12px;">
          These variables are available on the server but are never sent to the browser.
        </p>
        <div style="display: flex; gap: 8px; flex-wrap: wrap;">
          <span v-for="k in ['DATABASE_URL', 'API_SECRET_KEY']" :key="k" :style="pillStyle">{{ k }}</span>
        </div>
      </div>

      <!-- API endpoints -->
      <div :style="cardStyle">
        <div :style="sectionTitleCyan">API Endpoints</div>
        <div style="display: flex; gap: 12px; flex-wrap: wrap;">
          <a href="/api/health" :style="linkButtonStyle">GET /api/health</a>
          <a href="/api/env" :style="linkButtonStyle">GET /api/env</a>
        </div>
      </div>

      <!-- CTA -->
      <div :style="cardStyle">
        <p style="color: #9fb2d2; font-size: 14px; margin-bottom: 16px;">
          Self-host Nuxt.js to any VPS with Server Compass. Zero config, instant deploys.
        </p>
        <a
          href="https://servercompass.app/"
          style="display: inline-block; padding: 10px 24px; background: #00d4ff; color: #000; border-radius: 8px; text-decoration: none; font-weight: 600; font-size: 14px;"
        >Deploy with Server Compass</a>
      </div>
    </main>
  </div>
</template>

<script>
export default {
  data() {
    return {
      cardStyle: {
        background: 'rgba(17,26,46,0.9)',
        border: '1px solid #1c2942',
        borderRadius: '16px',
        padding: '24px 28px',
        marginBottom: '16px',
        boxShadow: '0 22px 50px rgba(6,10,24,0.5)',
      },
      eyebrowStyle: {
        display: 'inline-block',
        padding: '5px 12px',
        background: 'rgba(0,212,255,0.08)',
        border: '1px solid rgba(0,212,255,0.2)',
        borderRadius: '999px',
        color: '#00d4ff',
        fontSize: '12px',
        letterSpacing: '0.5px',
        textTransform: 'uppercase',
        marginBottom: '14px',
      },
      sectionTitleCyan: {
        fontSize: '13px',
        textTransform: 'uppercase',
        letterSpacing: '0.5px',
        color: '#00d4ff',
        marginBottom: '16px',
        paddingBottom: '12px',
        borderBottom: '1px solid #1c2942',
      },
      sectionTitleMuted: {
        fontSize: '13px',
        textTransform: 'uppercase',
        letterSpacing: '0.5px',
        color: '#9fb2d2',
        marginBottom: '12px',
      },
      pillStyle: {
        padding: '6px 12px',
        background: 'rgba(255,255,255,0.04)',
        border: '1px solid #1c2942',
        borderRadius: '999px',
        fontSize: '13px',
        color: '#9fb2d2',
      },
      linkButtonStyle: {
        padding: '10px 20px',
        background: 'rgba(255,255,255,0.06)',
        border: '1px solid #1c2942',
        borderRadius: '8px',
        color: '#e7edff',
        textDecoration: 'none',
        fontSize: '14px',
      },
    };
  },
};
</script>
