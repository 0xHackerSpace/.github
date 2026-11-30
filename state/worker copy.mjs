export default {
    async fetch(request, env, ctx) {
        if (request.method !== "POST") {
            return new Response("Method Not Allowed", { status: 405 });
        }

        try {
            const payload = await request.json();

            // ✨ FIX: Handle HCP Terraform's verification ping safely
            // Verification payloads often include a test trigger or lack typical metadata
            if (!payload.workspace_name || payload.run_status === "verification") {
                return new Response("Verification ping received successfully", { status: 200 });
            }

            const workspaceName = payload.workspace_name || "Unknown Workspace";
            const organizationName = payload.organization_name || "Unknown Org";
            const message = payload.message || "No message provided.";
            const runUrl = payload.run_url || "";
            const runId = payload.run_id || "N/A";
            const trigger = payload.run_status || "notification";

            let color = 7506394;
            if (["applied", "completed"].includes(trigger)) color = 3066993;
            if (["errored", "canceled", "failed"].includes(trigger)) color = 15158332;
            if (["planning", "needs_attention"].includes(trigger)) color = 15105570;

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
                        footer: { text: "HCP Terraform Notification System" },
                        timestamp: new Date().toISOString()
                    }
                ]
            };

            const discordWebhookUrl = env.DISCORD_WEBHOOK_URL;
            if (!discordWebhookUrl) {
                return new Response("Missing DISCORD_WEBHOOK_URL secret", { status: 500 });
            }

            const response = await fetch(discordWebhookUrl, {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify(discordPayload)
            });

            return new Response("Notification forwarded successfully", { status: response.status });

        } catch (error) {
            // Return a 200 during testing if you want to bypass aggressive schema failures entirely
            return new Response(`Error processing webhook: ${ error.message }`, { status: 500 });
        }
    }
};
