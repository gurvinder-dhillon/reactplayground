import { runAgent, claudeCode } from 'openqa';
import { aistep } from './fixtures';

aistep(/^(.*)$/, async ({ page }, action: string) => {
    console.log(`\n[openqa] Step: ${action}`);
    await runAgent(claudeCode('claude-sonnet-4-6'), action, page, { verbose: true });
});
