// Checks the skill against the Agent Skills format (https://agentskills.io/specification).
import { existsSync, readFileSync, readdirSync } from 'node:fs';
import { dirname, join } from 'node:path';

const problems = [];
const need = (ok, text) => ok || problems.push(text);

for (const name of readdirSync('skills')) {
  const folder = join('skills', name);
  const text = readFileSync(join(folder, 'SKILL.md'), 'utf8');
  const head = /^---\n([\s\S]*?)\n---\n/.exec(text)?.[1] ?? '';
  const field = (key) => new RegExp(`^${key}: (.+)$`, 'm').exec(head)?.[1] ?? '';
  need(field('name') === name, `${name}: the name differs from the folder`);
  need(/^[a-z0-9]+(-[a-z0-9]+)*$/.test(name) && name.length <= 64, `${name}: invalid name`);
  need(field('description').length > 0 && field('description').length <= 1024, `${name}: description of ${field('description').length} characters (1024 at most)`);
  need(field('compatibility').length <= 500, `${name}: compatibility over 500 characters`);
  need(!/: /.test(field('description')) && !/: /.test(field('compatibility')), `${name}: a colon followed by a space breaks the YAML`);
  need(text.split('\n').length <= 500, `${name}: SKILL.md over 500 lines`);
  const files = ['SKILL.md', ...readdirSync(join(folder, 'references')).map((f) => join('references', f))];
  for (const file of files)
    for (const [, link] of readFileSync(join(folder, file), 'utf8').matchAll(/\]\((?!https?:|#)([^)#\s]+)/g))
      need(existsSync(join(folder, dirname(file), link)), `${name}/${file}: broken link ${link}`);
}
for (const file of ['plugin.json', 'marketplace.json']) JSON.parse(readFileSync(join('.claude-plugin', file), 'utf8'));

console.log(problems.length ? problems.join('\n') : 'The skill follows the format.');
process.exit(problems.length ? 1 : 0);
