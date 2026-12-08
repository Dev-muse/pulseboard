export default function App() {
  const buildSha = import.meta.env.VITE_BUILD_SHA || "local-dev";
  const envName = import.meta.env.VITE_APP_ENV || "development";

  return (
    <main style={{ fontFamily: "system-ui, sans-serif", padding: "2rem", maxWidth: "680px", margin: "0 auto" }}>
      <h1>PulseBoard</h1>
      <p>End-to-end React, Docker, Terraform, OIDC, ECS, and EC2 pipeline.</p>
      <ul>
        <li><strong>Environment:</strong> {envName}</li>
        <li><strong>Build SHA:</strong> <code>{buildSha}</code></li>
      </ul>
    </main>
  );
}
