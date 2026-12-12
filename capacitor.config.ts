import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'com.jpcom.store',
  appName: 'JP.com',
  webDir: 'www',
  android: {
    allowMixedContent: false
  }
};

export default config;
