/**
 * Send a desktop notification when Pi finishes its work and is waiting for input.
 *
 * `agent_end` can be followed by auto-retry / compaction / queued follow-ups,
 * so we hook `agent_settled`, which only fires when Pi is truly idle.
 *
 * Uses OSC 777, which Ghostty (and others like WezTerm, iTerm2) turn into a
 * desktop notification. Because the terminal emulator does the notifying,
 * this works even when Pi runs inside the nono sandbox without audio/DBus access.
 */
import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";

function notify(title: string, body: string): void {
	const safe = (s: string) => s.replace(/[\x00-\x1f\x7f]/g, " ");
	process.stdout.write(`\x1b]777;notify;${safe(title)};${safe(body)}\x07`);
}

export default function (pi: ExtensionAPI) {
	pi.on("agent_settled", async (_event, ctx) => {
		const cwd = ctx.cwd ?? process.cwd();
		notify(`Pi — ${cwd.split("/").filter(Boolean).pop() ?? cwd}`, `Ready: ${cwd}`);
	});
}
