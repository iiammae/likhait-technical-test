import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [react()],
  server: {
    host: "0.0.0.0",
    port: 5173,
    watch: {
      // Docker Desktop's Windows bind-mount doesn't reliably deliver
      // native filesystem events into the container, so chokidar never
      // sees edits and Vite keeps serving stale cached transforms.
      usePolling: true,
    },
  },
});
