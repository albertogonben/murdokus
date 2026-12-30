import { execFileSync } from 'node:child_process';
import { writeFileSync } from 'node:fs';

const repository = 'albertogonben/murdokus';
const git = (...args) => execFileSync('git', args, { encoding: 'utf8' }).trim();
const [branch, output, revision = 'HEAD'] = process.argv.slice(2);
if (!/^f(?:[3-9]|10)$/.test(branch) || !output) throw new Error('Uso: node scripts/site-snapshot.mjs <fase> <salida> [revisión]');
const sha = git('rev-parse', '--verify', `${revision}^{commit}`);
const tracked = new Set(git('ls-tree', '-r', '--name-only', sha).split('\n'));
const read = path => git('show', `${sha}:${path}`);
const documents = Object.fromEntries([
  'docs/SEGUIMIENTO.md', 'docs/design/RETROSPECTIVA_F2.md', 'docs/design/PLAN_TECNICO.md',
  'docs/PLAN_RECONCILIACION_F3.md', 'docs/qa/DEC-QA-001.md', 'docs/qa/F3/F3-QA/README.md',
  'docs/qa/F3/F3-QA/DICTAMEN_COMPLEMENTARIO.md', 'docs/qa/F3/F3-QA/CANDIDATA_QA_F3_01.md',
].filter(path => tracked.has(path)).map(path => [path, read(path)]));
if (!documents['docs/SEGUIMIENTO.md']) throw new Error('El commit carece de docs/SEGUIMIENTO.md');
const commits = git('log', '-80', '--format=%H%x09%s', sha).split('\n').map(line => {
  const [commit, ...subject] = line.split('\t');
  return { sha: commit, subject: subject.join('\t') };
});
const runId = process.env.GITHUB_RUN_ID;
const snapshot = {
  repository, branch, sha, date: git('show', '-s', '--format=%cI', sha), documents, commits,
  tests: runId ? { result: process.env.MURDOKUS_TEST_RESULT, url: `https://github.com/${repository}/actions/runs/${runId}` } : null,
};
writeFileSync(output, JSON.stringify(snapshot, null, 2) + '\n');
