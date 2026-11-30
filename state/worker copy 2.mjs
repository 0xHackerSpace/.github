export default {
    async fetch(request, env, ctx) {
        // Only accept POST requests from HCP Terraform
        if (request.method !== "POST") {
            return new Response("Method Not Allowed", { status: 405 });
        }

        try {
            const payload = await request.json();

            // Extract key details from the HCP Terraform notification payload
            const workspaceName = payload.workspace_name || "Unknown Workspace";
            const organizationName = payload.organization_name || "Unknown Org";
            const message = payload.message || "No message provided.";
            const runUrl = payload.run_url || "";
            const runId = payload.run_id || "N/A";
            const trigger = payload.run_status || "notification";

            // Determine embed color based on the run status
            let color = 7506394; // Grey default
            if (["applied", "completed"].includes(trigger)) color = 3066993; // Green
            if (["errored", "canceled", "failed"].includes(trigger)) color = 15158332; // Red
            if (["planning", "needs_attention"].includes(trigger)) color = 15105570; // Orange

            // Construct the Discord Rich Embed payload
            const discordPayload = {
                username: "HCP Terraform Bot",
                avatar_url: "https://githubusercontent.com",
                embeds: [
                    {
                        title: `🚀 Terraform Run: ${ trigger.toUpperCase() }`,
                        description: `**Message:** ${ message }`,
                        url: runUrl,
                        color: color,
                        fields: [
                            { name: "Organization", value: organizationName, inline: true },
                            { name: "Workspace", value: workspaceName, inline: true },
                            { name: "Run ID", value: `\`${ runId }\``, inline: true }
                        ],
                        footer: {
                            text: "HCP Terraform Notification System"
                        },
                        timestamp: new Date().toISOString()
                    }
                ]
            };

            // Retrieve the secret Discord URL configured in Cloudflare Environment Variables
            const discordWebhookUrl = env.DISCORD_WEBHOOK_URL;
            if (!discordWebhookUrl) {
                return new Response("Missing DISCORD_WEBHOOK_URL secret", { status: 500 });
            }

            // Forward the formatted embed payload to Discord
            const response = await fetch(discordWebhookUrl, {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify(discordPayload)
            });

            return new Response("Notification forwarded successfully", { status: response.status });

        } catch (error) {
            return new Response(`Error processing webhook: ${ error.message }`, { status: 500 });
        }
    }
};