/**
 * QA Assistant — envia o resultado de cada execução do Cypress para a aba Automação do projeto.
 *
 * JEITO MAIS FÁCIL (sem mexer em configuração): na raiz do projeto Cypress, rode
 *   node qa-assistant-cypress.cjs                 (igual ao `npx cypress run`, e envia o resultado)
 *   node qa-assistant-cypress.cjs --spec "cypress/e2e/login.cy.js"   (aceita as opções do cypress run)
 *
 * OPÇÃO AVANÇADA (recomendada no CI) — ligar no cypress.config.js:
 *   const { qaAssistantReporter } = require("./qa-assistant-cypress.cjs");
 *   module.exports = defineConfig({
 *     e2e: {
 *       setupNodeEvents(on, config) {
 *         qaAssistantReporter(on, config);
 *         return config;
 *       },
 *     },
 *   });
 *
 * Configuração, nesta ordem de prioridade:
 *   variáveis de ambiente (secrets do CI) → arquivo qa-assistant.env (vem no kit) → arquivo .env
 *   O qa-assistant.env é procurado na pasta atual e nas pastas acima (como o Git faz).
 *   QA_ASSISTANT_URL=...  QA_ASSISTANT_TOKEN=qaa_...  QA_ASSISTANT_PROJECT_ID=...
 * Para não enviar numa execução: QA_ASSISTANT_REPORT=false
 *
 * Para vincular um teste a um caso do QA Assistant, comece o título do it() com o código: it("CT001 — …").
 * Nunca derruba a execução: se o envio falhar, só mostra um aviso. Requer Node.js 18+. Sem dependências.
 */
"use strict";

const fs = require("node:fs");
const path = require("node:path");
const { execFileSync, spawnSync } = require("node:child_process");

const BOM = String.fromCharCode(0xfeff);
const TOKEN_PATTERN = /^qaa_[A-Za-z0-9_-]{43}$/;
const TOKEN_PLACEHOLDER = "cole_aqui_sua_chave_qaa";
/** Arquivo próprio do kit: não conflita com um .env que o projeto Cypress já tenha. */
const DEDICATED_ENV_FILE = "qa-assistant.env";
const MAX_TESTS = 3000;
const MAX_ERROR_CHARS = 1500;
const REQUEST_TIMEOUT_MS = 30000;
const PREFIX = "[QA Assistant]";

function parseEnvFile(text) {
  const out = {};
  const clean = text.startsWith(BOM) ? text.slice(1) : text;
  for (const raw of clean.split(/\r?\n/)) {
    const line = raw.trim();
    if (!line || line.startsWith("#")) continue;
    const m = line.match(/^(?:export\s+)?([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*)$/);
    if (!m) continue;
    let value = m[2].trim();
    if ((value.startsWith('"') && value.endsWith('"')) || (value.startsWith("'") && value.endsWith("'"))) {
      value = value.slice(1, -1);
    } else {
      value = value.replace(/\s+#.*$/, "");
    }
    out[m[1]] = value;
  }
  return out;
}

/** Procura o qa-assistant.env na pasta atual e, se não achar, nas pastas acima. */
function findEnvFileUpwards(startDir) {
  let dir = path.resolve(startDir);
  for (;;) {
    const candidate = path.join(dir, DEDICATED_ENV_FILE);
    if (fs.existsSync(candidate)) return candidate;
    const parent = path.dirname(dir);
    if (parent === dir) return null;
    dir = parent;
  }
}

function readEnvFile(file) {
  return file && fs.existsSync(file) ? parseEnvFile(fs.readFileSync(file, "utf8")) : {};
}

/** Variáveis do ambiente (ex.: secrets do CI) têm prioridade sobre os arquivos. */
function loadConfig(cwd, env) {
  const dedicatedPath = findEnvFileUpwards(cwd);
  const dedicated = readEnvFile(dedicatedPath);
  const genericPath = path.join(cwd, ".env");
  const generic = readEnvFile(genericPath);
  const get = (k) => String(env[k] ?? dedicated[k] ?? generic[k] ?? "").trim();
  const url = get("QA_ASSISTANT_URL").replace(/\/+$/, "");
  const token = get("QA_ASSISTANT_TOKEN");
  const projectId = get("QA_ASSISTANT_PROJECT_ID");
  const errors = [];
  if (!url) {
    errors.push(
      `falta QA_ASSISTANT_URL — copie o arquivo ${DEDICATED_ENV_FILE} do kit para a raiz do projeto Cypress (a pasta do cypress.config; procurei também nas pastas acima) ou, no CI, cadastre os secrets`,
    );
  }
  else if (!/^https?:\/\//i.test(url)) errors.push("QA_ASSISTANT_URL deve começar com http:// ou https://");
  if (!token) errors.push("falta QA_ASSISTANT_TOKEN");
  else if (token === TOKEN_PLACEHOLDER) {
    errors.push(`falta colar a sua chave: abra o ${DEDICATED_ENV_FILE} e troque ${TOKEN_PLACEHOLDER} pela chave`);
  } else if (!TOKEN_PATTERN.test(token)) {
    const extra = token.includes("qaa_") && !token.startsWith("qaa_") ? " Tem caracteres antes de «qaa_»: apague o que sobrou no começo." : "";
    errors.push(`QA_ASSISTANT_TOKEN em formato inválido (começa com qaa_ e tem 47 caracteres).${extra}`);
  }
  if (!projectId) errors.push("falta QA_ASSISTANT_PROJECT_ID");
  const envFile = dedicatedPath || (fs.existsSync(genericPath) ? genericPath : null);
  return errors.length > 0 ? { errors } : { config: { url, token, projectId, envFile } };
}

/**
 * Avisa quando o arquivo com a chave não está no .gitignore (e pode ir para o Git).
 * Só fala se o Git existir e a pasta for um repositório. Devolve true se avisou.
 */
function warnIfEnvNotIgnored(envFile, log) {
  if (!envFile) return false;
  const result = spawnSync("git", ["check-ignore", "-q", path.basename(envFile)], {
    cwd: path.dirname(envFile),
    timeout: 3000,
    stdio: "ignore",
  });
  // 0 = ignorado · 1 = não ignorado · 128 = não é repositório · null = Git não instalado
  if (result.status !== 1) return false;
  const name = path.basename(envFile);
  log(
    `${PREFIX} ⚠ O arquivo ${name} tem a sua chave pessoal e NÃO está no .gitignore, então pode ir para o Git. O arquivo continua onde está; para protegê-lo, abra o .gitignore do projeto, vá para a última linha, escreva só o nome ${name} e salve (Ctrl+S).`,
  );
  return true;
}

function gitValue(cwd, args) {
  try {
    return execFileSync("git", args, { cwd, timeout: 3000, stdio: ["ignore", "pipe", "ignore"] }).toString().trim() || null;
  } catch {
    return null;
  }
}

/** Branch / commit / link do build: CI conhecido primeiro, senão o git local. */
function detectContext(env, cwd) {
  if (env.GITHUB_ACTIONS === "true") {
    const runUrl =
      env.GITHUB_SERVER_URL && env.GITHUB_REPOSITORY && env.GITHUB_RUN_ID
        ? `${env.GITHUB_SERVER_URL}/${env.GITHUB_REPOSITORY}/actions/runs/${env.GITHUB_RUN_ID}`
        : null;
    return { ciProvider: "github", branch: env.GITHUB_HEAD_REF || env.GITHUB_REF_NAME || null, commitSha: env.GITHUB_SHA || null, buildUrl: runUrl };
  }
  if (env.GITLAB_CI === "true") {
    return { ciProvider: "gitlab", branch: env.CI_COMMIT_REF_NAME || null, commitSha: env.CI_COMMIT_SHA || null, buildUrl: env.CI_JOB_URL || null };
  }
  if (env.BITBUCKET_BUILD_NUMBER) {
    return { ciProvider: "bitbucket", branch: env.BITBUCKET_BRANCH || null, commitSha: env.BITBUCKET_COMMIT || null, buildUrl: null };
  }
  if (env.JENKINS_URL) {
    return { ciProvider: "jenkins", branch: env.BRANCH_NAME || env.GIT_BRANCH || null, commitSha: env.GIT_COMMIT || null, buildUrl: env.BUILD_URL || null };
  }
  return {
    ciProvider: env.CI ? "ci" : null,
    branch: gitValue(cwd, ["rev-parse", "--abbrev-ref", "HEAD"]),
    commitSha: gitValue(cwd, ["rev-parse", "HEAD"]),
    buildUrl: null,
  };
}

function testDuration(t) {
  if (typeof t.duration === "number") return t.duration;
  if (Array.isArray(t.attempts)) {
    const sum = t.attempts.reduce((acc, a) => acc + (typeof a.duration === "number" ? a.duration : 0), 0);
    return sum > 0 ? sum : null;
  }
  return null;
}

function testError(t) {
  if (typeof t.displayError === "string" && t.displayError.trim()) return t.displayError;
  const last = Array.isArray(t.attempts) ? t.attempts[t.attempts.length - 1] : null;
  const msg = last && last.error && (last.error.message || last.error.name);
  return typeof msg === "string" ? msg : null;
}

/** Resultado do Cypress (module API / after:run) → corpo enxuto do QA Assistant. */
function buildPayload(results, projectId, context) {
  const tests = [];
  for (const run of (results && results.runs) || []) {
    const spec = (run.spec && (run.spec.relative || run.spec.name)) || "";
    for (const t of run.tests || []) {
      if (tests.length >= MAX_TESTS) break;
      const title = Array.isArray(t.title) ? t.title.map(String) : [String(t.title || "")];
      const state = t.state;
      const err = state === "failed" ? testError(t) : null;
      tests.push({
        spec,
        title,
        state,
        durationMs: testDuration(t),
        ...(err ? { error: String(err).slice(0, MAX_ERROR_CHARS) } : {}),
      });
    }
  }
  const browser = results && results.browserName ? `${results.browserName} ${results.browserVersion || ""}`.trim() : null;
  return {
    projectId,
    tests,
    meta: {
      durationMs: results && typeof results.totalDuration === "number" ? results.totalDuration : null,
      startedAt: (results && results.startedTestsAt) || null,
      endedAt: (results && results.endedTestsAt) || null,
      browser,
      frameworkVersion: (results && results.cypressVersion) || null,
      ...context,
    },
  };
}

/**
 * Envia um resultado do Cypress. Nunca lança erro: devolve { ok, ... } e escreve no log.
 * Pode ser chamado direto se o projeto já usa outro `after:run`.
 */
async function sendRunResults(results, opts) {
  const o = opts || {};
  const cwd = o.cwd || process.cwd();
  const env = o.env || process.env;
  const log = o.log || ((m) => console.log(m));
  try {
    if (String(env.QA_ASSISTANT_REPORT || "").toLowerCase() === "false") {
      return { ok: false, skipped: "disabled" };
    }
    if (!results || !Array.isArray(results.runs)) {
      // `cypress open` (modo interativo) não entrega o resultado completo: nada a enviar.
      return { ok: false, skipped: "no_results" };
    }
    if (typeof fetch !== "function") {
      log(`${PREFIX} ⚠ Node.js 18+ é necessário para enviar o resultado (node -v).`);
      return { ok: false, error: "node_too_old" };
    }
    const loaded = loadConfig(cwd, env);
    if (loaded.errors) {
      log(`${PREFIX} ⚠ Resultado não enviado: ${loaded.errors.join("; ")}.`);
      return { ok: false, error: "config" };
    }
    const { config } = loaded;
    warnIfEnvNotIgnored(config.envFile, log);
    const body = buildPayload(results, config.projectId, detectContext(env, cwd));
    const controller = new AbortController();
    const timer = setTimeout(() => controller.abort(), REQUEST_TIMEOUT_MS);
    let res;
    try {
      res = await fetch(`${config.url}/api/ide/automation-runs`, {
        method: "POST",
        headers: { Authorization: `Bearer ${config.token}`, "Content-Type": "application/json" },
        body: JSON.stringify(body),
        signal: controller.signal,
      });
    } finally {
      clearTimeout(timer);
    }
    let data = {};
    try {
      data = await res.json();
    } catch {
      data = {};
    }
    if (!res.ok) {
      log(`${PREFIX} ⚠ Resultado não enviado: ${data.message || `HTTP ${res.status}`}`);
      return { ok: false, status: res.status, error: data.error || "http" };
    }
    const extra = data.truncated > 0 ? ` (${data.truncated} teste(s) além do limite ficaram de fora)` : "";
    log(
      `${PREFIX} ✔ Execução enviada para «${data.projectName}»: ${data.passed} passaram · ${data.failed} falharam · ${
        (data.pending || 0) + (data.skipped || 0)
      } pulados${extra}. Veja na aba Automação.`,
    );
    return { ok: true, runId: data.runId };
  } catch (e) {
    const reason = e && e.name === "AbortError" ? "tempo esgotado" : (e && e.cause && e.cause.code) || (e && e.message) || "erro de rede";
    log(`${PREFIX} ⚠ Resultado não enviado (${reason}). Confira QA_ASSISTANT_URL e a internet. Os testes não foram afetados.`);
    return { ok: false, error: "network" };
  }
}

/** Registra o envio automático ao fim de cada `cypress run`. */
function qaAssistantReporter(on, config, opts) {
  const cwd = (config && config.projectRoot) || process.cwd();
  on("after:run", async (results) => {
    await sendRunResults(results, { cwd, ...(opts || {}) });
  });
}

/**
 * Modo comando: `node qa-assistant-cypress.cjs [opções do cypress run]`.
 * Roda o Cypress pelo Module API (sem mexer no cypress.config) e envia o resultado.
 * Devolve o código de saída: 0 se tudo passou, 1 se algum teste falhou ou o Cypress não rodou.
 */
async function runCli(argv, opts) {
  const o = opts || {};
  const cwd = o.cwd || process.cwd();
  const log = o.log || ((m) => console.log(m));
  let cypress;
  try {
    cypress = o.cypress || require(require.resolve("cypress", { paths: [cwd] }));
  } catch {
    log(
      `${PREFIX} ✖ Cypress não encontrado em ${cwd}. Rode este comando na raiz do projeto Cypress (a pasta do package.json e do cypress.config) e confira se o Cypress está instalado (npm install).`,
    );
    return 1;
  }
  let runOptions = {};
  if (argv.length > 0) {
    try {
      runOptions = await cypress.cli.parseRunArguments(["cypress", "run", ...argv]);
    } catch (e) {
      log(`${PREFIX} ✖ Opção inválida para o cypress run: ${(e && e.message) || e}`);
      return 1;
    }
  }
  log(`${PREFIX} Rodando o Cypress… o resultado será enviado para a aba Automação ao final.`);
  let results;
  try {
    results = await cypress.run(runOptions);
  } catch (e) {
    log(`${PREFIX} ✖ O Cypress não conseguiu rodar: ${(e && e.message) || e}`);
    return 1;
  }
  if (!results || results.status === "failed") {
    log(`${PREFIX} ✖ O Cypress não conseguiu rodar: ${(results && results.message) || "erro desconhecido"}`);
    return 1;
  }
  await sendRunResults(results, { cwd, env: o.env, log });
  return results.totalFailed > 0 ? 1 : 0;
}

module.exports = {
  qaAssistantReporter,
  sendRunResults,
  buildPayload,
  parseEnvFile,
  loadConfig,
  detectContext,
  runCli,
  findEnvFileUpwards,
  warnIfEnvNotIgnored,
};

if (require.main === module) {
  runCli(process.argv.slice(2)).then((code) => {
    process.exitCode = code;
  });
}
