export default {
    async fetch(request, env, ctx) {
        if (request.method !== "POST") {
            return new Response("Method Not Allowed", { status: 405 });
        }

        // 1. Extract protocol metadata headers
        const hcpSignature = request.headers.get("X-Signatures");
        const notificationId = request.headers.get("X-Notification-Id");

        const bodyText = await request.text();
        let payload;
        try {
            payload = JSON.parse(bodyText);
        } catch (e) {
            return new Response("Malformed JSON payload", { status: 400 });
        }

        // 2. Handle the formal Verification event
        // The protocol specifies payload.notifications contains the events array
        const isVerification = payload.notifications?.some(n => n.trigger === "verification") ||
            payload.run_status === "verification";

        if (isVerification) {
            return new Response("Verification signature protocol handshake successful", { status: 200 });
        }

        // 3. Webhook Security: Validate the HMAC Signature Protocol
        const secretToken = env.HCP_WEBHOOK_SECRET;
        if (secretToken && hcpSignature) {
            const encoder = new TextEncoder();
            const key = await crypto.subtle.importKey(
                "raw",
                encoder.encode(secretToken),
                { name: "HMAC", hash: "SHA-256" },
                false,
                ["sign"]
            );

            const signatureBuffer = await crypto.subtle.sign("HMAC", key, encoder.encode(bodyText));
            const calculatedSignature = Array.from(new Uint8Array(signatureBuffer))
                .map(b => b.toString(16).padStart(2, "0"))
                .join("");

            // Fail fast if signatures do not match
            if (calculatedSignature !== hcpSignature) {
                return new Response("Unauthorized: Signature mismatch", { status: 401 });
            }
        }

        try {
            // 4. Extract protocol fields safely
            const workspaceName = payload.workspace_name || "Unknown Workspace";
            const organizationName = payload.organization_name || "Unknown Org";

            // HCP aggregates events in the 'notifications' array
            const firstNotification = payload.notifications?.[0] || {};
            const message = firstNotification.message || payload.message || "No message provided.";
            const trigger = firstNotification.trigger || payload.run_status || "notification";

            const runUrl = payload.run_url || "";
            const runId = payload.run_id || "N/A";

            // Color mapping
            let color = 7506394;
            if (["run:completed", "applied"].includes(trigger)) color = 3066993;
            if (["run:errored", "failed", "canceled"].includes(trigger)) color = 15158332;
            if (["run:planning", "needs_attention"].includes(trigger)) color = 15105570;

            // 5. Build Discord wrapper
            const discordPayload = {
                username: "HCP Terraform Bot",
                avatar_url: "https://githubusercontent.com",
                embeds: [
                    {
                        title: `🚀 Protocol Event: ${ trigger.toUpperCase() }`,
                        description: `**Message:** ${ message }`,
                        url: runUrl,
                        color: color,
                        fields: [
                            { name: "Organization", value: organizationName, inline: true },
                            { name: "Workspace", value: workspaceName, inline: true },
                            { name: "Notification ID", value: `\`${ notificationId || "N/A" }\``, inline: false },
                            { name: "Run ID", value: `\`${ runId }\``, inline: true }
                        ],
                        footer: { text: "Verified HCP Webhook Protocol Engine" },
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

            return new Response("Protocol payload forwarded", { status: response.status });

        } catch (error) {
            return new Response(`Protocol Processing Error: ${ error.message }`, { status: 500 });
        }
    }
};
