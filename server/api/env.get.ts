export default defineEventHandler(() => {
  const config = useRuntimeConfig();
  const keys = ['appName', 'apiUrl', 'environment', 'version'] as const;
  const keyMap: Record<string, string> = {
    appName: 'APP_NAME',
    apiUrl: 'API_URL',
    environment: 'ENVIRONMENT',
    version: 'VERSION',
  };
  return {
    envs: keys.map((k) => ({
      key: keyMap[k],
      value: (config.public as any)[k] || 'Not set',
    })),
  };
});
