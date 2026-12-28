/**
 * QA Assistant — envio de casos de teste pela IDE (Cursor / VS Code).
 *
 * Este arquivo é o "carteiro": lê os .feature e o qa-assistant.env e envia para a aba Teste do projeto.
 * Você não precisa editar nada aqui.
 *
 * Coloque este arquivo e o qa-assistant.env na RAIZ do projeto (a pasta que você abre na IDE) e rode lá:
 *   node qa-assistant-push.mjs                      envia todos os .feature da pasta testes_manuais (na raiz)
 *   node qa-assistant-push.mjs --check              confere chave e projeto, sem enviar
 *   node qa-assistant-push.mjs casos/login.feature  envia um arquivo
 *   node qa-assistant-push.mjs outra-pasta/         envia todos os .feature de outra pasta
 *
 * qa-assistant.env (vem pronto no kit: projeto → aba Teste → «Enviar casos pela IDE»):
 *   QA_ASSISTANT_URL=https://...
 *   QA_ASSISTANT_TOKEN=qaa_...
 *   QA_ASSISTANT_PROJECT_ID=...
 *   (opcional) QA_ASSISTANT_CASES=...   só se a pasta dos .feature NÃO for testes_manuais, na raiz
 *
 * O qa-assistant.env é procurado na pasta atual e nas pastas acima (como o Git faz).
 * Variáveis de ambiente valem mais que o arquivo. Um .env na pasta atual ainda é aceito (kits antigos).
 *
 * Requer Node.js 18+. Sem dependências.
 */
import { readFileSync, readdirSync, statSync, existsSync } from "node:fs";
import { spawnSync } from "node:child_process";
import path from "node:path";
import { pathToFileURL } from "node:url";

export const ENV_FILE = "qa-assistant.env";
const ENV_KEYS = ["QA_ASSISTANT_URL", "QA_ASSISTANT_TOKEN", "QA_ASSISTANT_PROJECT_ID"];
const TOKEN_PATTERN = /^qaa_[A-Za-z0-9_-]{43}$/;
const TOKEN_PLACEHOLDER = "cole_aqui_sua_chave_qaa";
const DEFAULT_CASES = "testes_manuais";
/** Nome padrão dos kits antigos: só vale se testes_manuais não existir. */
const LEGACY_CASES = "casos";

/** Lê KEY=valor de um arquivo de configuração (ignora comentários, aceita aspas e BOM). */
export function parseEnvFile(text) {
  const out = {};
  for (const raw of text.replace(/^﻿/, "").split(/\r?\n/)) {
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
export function findEnvFileUpwards(startDir) {
  let dir = path.resolve(startDir);
  for (;;) {
    const candidate = path.join(dir, ENV_FILE);
    if (existsSync(candidate)) return candidate;
    const parent = path.dirname(dir);
    if (parent === dir) return null;
    dir = parent;
  }
}

/** Pasta dos casos quando QA_ASSISTANT_CASES não está definido: testes_manuais (ou casos/, de kits antigos). */
function defaultCasesFolder(baseDir) {
  if (existsSync(path.join(baseDir, DEFAULT_CASES))) return DEFAULT_CASES;
  if (existsSync(path.join(baseDir, LEGACY_CASES))) return LEGACY_CASES;
  return DEFAULT_CASES;
}

/**
 * Prioridade: variáveis de ambiente → qa-assistant.env → .env (só na pasta atual, kits antigos).
 * Devolve { config } ou { errors }.
 */
export function loadConfig(cwd, env = process.env) {
  const dedicatedPath = findEnvFileUpwards(cwd);
  const dedicated = dedicatedPath ? parseEnvFile(readFileSync(dedicatedPath, "utf8")) : {};
  const legacyPath = path.join(cwd, ".env");
  const hasLegacy = existsSync(legacyPath);
  const legacy = hasLegacy ? parseEnvFile(readFileSync(legacyPath, "utf8")) : {};
  const get = (k) => String(env[k] ?? dedicated[k] ?? legacy[k] ?? "").trim();
  const url = get("QA_ASSISTANT_URL").replace(/\/+$/, "");
  const token = get("QA_ASSISTANT_TOKEN");
  const projectId = get("QA_ASSISTANT_PROJECT_ID");
  const envFile = dedicatedPath ?? (hasLegacy ? legacyPath : null);
  const baseDir = envFile ? path.dirname(envFile) : cwd;
  const cases = get("QA_ASSISTANT_CASES") || defaultCasesFolder(baseDir);

  const errors = [];
  if (!envFile && ENV_KEYS.every((k) => !env[k])) {
    errors.push(
      `Arquivo ${ENV_FILE} não encontrado a partir de ${cwd} (procurei também nas pastas acima). Copie o ${ENV_FILE} do kit para a raiz do projeto, que é a pasta que você abre na IDE, e rode o comando de lá (Terminal → New Terminal).`,
    );
  } else {
    if (!url) errors.push(`Falta QA_ASSISTANT_URL no ${ENV_FILE}.`);
    else if (!/^https?:\/\//i.test(url)) errors.push("QA_ASSISTANT_URL deve começar com http:// ou https://.");
    if (!token) errors.push(`Falta QA_ASSISTANT_TOKEN no ${ENV_FILE} (gere em Configurações → Integrações → Enviar casos pela IDE).`);
    else if (token === TOKEN_PLACEHOLDER) {
      errors.push(
        `Falta colar a sua chave: abra o arquivo ${ENV_FILE} e troque cole_aqui_sua_chave_qaa pela chave (gere em Configurações → Integrações → Enviar casos pela IDE).`,
      );
    } else if (!TOKEN_PATTERN.test(token)) {
      const extra = token.includes("qaa_") && !token.startsWith("qaa_") ? " Tem caracteres antes de «qaa_»: apague o que sobrou no começo." : "";
      errors.push(`QA_ASSISTANT_TOKEN em formato inválido: a chave começa com qaa_ e tem 47 caracteres. Confira se colou inteira.${extra}`);
    }
    if (!projectId) errors.push(`Falta QA_ASSISTANT_PROJECT_ID no ${ENV_FILE}.`);
  }
  if (errors.length > 0) return { errors };
  return { config: { url, token, projectId, cases, envFile, baseDir } };
}

/**
 * Avisa quando o arquivo com a chave não está no .gitignore (e pode ir para o Git).
 * Só fala se o Git existir e a pasta for um repositório. Devolve true se avisou.
 */
export function warnIfEnvNotIgnored(envFile, logError) {
  if (!envFile) return false;
  const result = spawnSync("git", ["check-ignore", "-q", path.basename(envFile)], {
    cwd: path.dirname(envFile),
    timeout: 3000,
    stdio: "ignore",
  });
  // 0 = ignorado · 1 = não ignorado · 128 = não é repositório · null = Git não instalado
  if (result.status !== 1) return false;
  const name = path.basename(envFile);
  logError(
    `⚠ Atenção: o arquivo ${name} tem a sua chave pessoal e NÃO está no .gitignore, então pode ir para o Git. O arquivo continua onde está; para protegê-lo, abra o .gitignore do projeto, vá para a última linha, escreva só o nome ${name} e salve (Ctrl+S).`,
  );
  return true;
}

/**
 * Procura, dentro do projeto, pastas com o mesmo nome (até 4 níveis; ignora node_modules e pastas ocultas).
 * Usado para dizer onde a pasta dos casos está quando QA_ASSISTANT_CASES não bate com a raiz.
 */
export function findFoldersByName(baseDir, name, { maxDepth = 4, maxVisited = 3000, maxFound = 3 } = {}) {
  const target = String(name).toLowerCase();
  const found = [];
  let visited = 0;
  const walk = (dir, depth) => {
    if (depth > maxDepth || found.length >= maxFound || visited > maxVisited) return;
    let entries;
    try {
      entries = readdirSync(dir, { withFileTypes: true }).sort((a, b) => a.name.localeCompare(b.name));
    } catch {
      return;
    }
    for (const entry of entries) {
      if (!entry.isDirectory() || entry.name.startsWith(".") || entry.name === "node_modules") continue;
      visited += 1;
      const full = path.join(dir, entry.name);
      if (entry.name.toLowerCase() === target) found.push(path.relative(baseDir, full).split(path.sep).join("/"));
      walk(full, depth + 1);
    }
  };
  walk(baseDir, 1);
  return found;
}

/** Texto de ajuda quando a pasta dos casos não existe na raiz: manda mover para a raiz (ou aponta onde achou). */
function casesFolderHint(config) {
  const similar = findFoldersByName(config.baseDir, path.basename(config.cases));
  if (similar.length > 0) {
    return `Achei uma pasta com esse nome em: ${similar.join(" · ")}. Mova-a para a raiz do projeto, ao lado do ${ENV_FILE}. (Quem prefere deixá-la onde está pode escrever o caminho em QA_ASSISTANT_CASES no ${ENV_FILE}.)`;
  }
  return `Crie a pasta ${config.cases} na raiz do projeto, ao lado do ${ENV_FILE}, e coloque nela os seus arquivos .feature.`;
}

/** Expande arquivos e pastas em uma lista de .feature (pastas: recursivo, ignora node_modules e ocultas). */
export function collectFeatureFiles(inputs, cwd) {
  const files = [];
  const missing = [];
  const walk = (dir) => {
    for (const name of readdirSync(dir).sort()) {
      if (name.startsWith(".") || name === "node_modules") continue;
      const full = path.join(dir, name);
      const st = statSync(full);
      if (st.isDirectory()) walk(full);
      else if (name.toLowerCase().endsWith(".feature")) files.push(full);
    }
  };
  for (const input of inputs) {
    const full = path.resolve(cwd, input);
    if (!existsSync(full)) {
      missing.push(input);
      continue;
    }
    if (statSync(full).isDirectory()) walk(full);
    else files.push(full);
  }
  return { files: [...new Set(files)], missing };
}

async function callApi(config, method, apiPath, body) {
  let res;
  try {
    res = await fetch(`${config.url}${apiPath}`, {
      method,
      headers: {
        Authorization: `Bearer ${config.token}`,
        ...(body ? { "Content-Type": "application/json" } : {}),
      },
      body: body ? JSON.stringify(body) : undefined,
    });
  } catch (e) {
    return {
      ok: false,
      status: 0,
      data: { message: `Não foi possível conectar em ${config.url} (${e?.cause?.code ?? e?.message ?? "erro de rede"}). Confira QA_ASSISTANT_URL e sua internet.` },
    };
  }
  let data = {};
  try {
    data = await res.json();
  } catch {
    data = { message: `Resposta inesperada do servidor (HTTP ${res.status}). Confira se QA_ASSISTANT_URL é o endereço da API.` };
  }
  return { ok: res.ok, status: res.status, data };
}

function printHelp(log) {
  log(`QA Assistant — enviar casos de teste pela IDE

  node qa-assistant-push.mjs                      envia todos os .feature da pasta testes_manuais (na raiz do projeto)
  node qa-assistant-push.mjs --check              confere chave e projeto (não envia nada)
  node qa-assistant-push.mjs arquivo.feature      envia um arquivo
  node qa-assistant-push.mjs pasta/               envia todos os .feature da pasta
  node qa-assistant-push.mjs a.feature b.feature  envia vários

O ${ENV_FILE} é procurado na pasta atual e nas pastas acima (copie pronto na aba Teste do projeto).
Depois de enviar, abra o projeto no QA Assistant, aba Teste, e clique em «Importar».`);
}

/** Executa o CLI. Devolve o código de saída (0 = tudo certo). */
export async function main(argv, { cwd = process.cwd(), env = process.env, log = console.log, logError = console.error } = {}) {
  const args = argv.filter(Boolean);
  if (args.includes("--help") || args.includes("-h")) {
    printHelp(log);
    return 0;
  }
  if (typeof fetch !== "function") {
    logError("✖ Node.js 18 ou mais novo é necessário (confira com: node -v).");
    return 1;
  }

  const loaded = loadConfig(cwd, env);
  if (loaded.errors) {
    for (const e of loaded.errors) logError(`✖ ${e}`);
    return 1;
  }
  const { config } = loaded;
  warnIfEnvNotIgnored(config.envFile, logError);

  if (args.includes("--check")) {
    const r = await callApi(config, "GET", `/api/ide/projects/${encodeURIComponent(config.projectId)}/check`);
    if (!r.ok) {
      logError(`✖ ${r.data.message ?? `Falha (HTTP ${r.status}).`}`);
      return 1;
    }
    log(`✔ Chave válida. Os casos vão para o projeto «${r.data.projectName}».`);
    const exists = existsSync(path.resolve(config.baseDir, config.cases));
    log(`  Pasta dos casos: ${config.cases}/ ${exists ? "(encontrada)" : "(NÃO existe na raiz do projeto)"}`);
    if (!exists) log(`  ${casesFolderHint(config)}`);
    return 0;
  }

  const inputs = args.filter((a) => !a.startsWith("--"));
  if (inputs.length === 0) {
    // Sem argumento: pasta dos casos da configuração (padrão: casos/), relativa à pasta do qa-assistant.env.
    const casesDir = path.resolve(config.baseDir, config.cases);
    if (!existsSync(casesDir)) {
      logError(
        `✖ Pasta ${config.cases}/ não encontrada em ${config.baseDir}. ${casesFolderHint(config)}`,
      );
      return 1;
    }
    inputs.push(casesDir);
  }
  const { files, missing } = collectFeatureFiles(inputs, cwd);
  for (const m of missing) logError(`✖ Não encontrado: ${m}`);
  if (files.length === 0) {
    logError("✖ Nenhum arquivo .feature para enviar.");
    return 1;
  }

  /** Nome mostrado e enviado: relativo à raiz (pasta do qa-assistant.env); fora dela, só o nome do arquivo. */
  const displayName = (file) => {
    const rel = path.relative(config.baseDir, file);
    if (!rel || rel.startsWith("..") || path.isAbsolute(rel)) return path.basename(file);
    return rel.split(path.sep).join("/");
  };

  let failures = missing.length;
  let sent = 0;
  let projectName = "";
  for (const file of files) {
    const rel = displayName(file);
    let gherkin;
    try {
      gherkin = readFileSync(file, "utf8");
    } catch (e) {
      logError(`✖ ${rel}: não foi possível ler (${e?.message ?? e}).`);
      failures += 1;
      continue;
    }
    const r = await callApi(config, "POST", "/api/ide/push", {
      projectId: config.projectId,
      fileName: rel,
      gherkin,
    });
    if (!r.ok) {
      logError(`✖ ${rel}: ${r.data.message ?? `falha (HTTP ${r.status}).`}`);
      failures += 1;
      // Chave / conta / projeto errados valem para todos os arquivos: não insistir.
      if (r.status === 401 || r.status === 403 || r.status === 404 || r.status === 0) break;
      continue;
    }
    sent += 1;
    projectName = r.data.projectName ?? projectName;
    log(`✔ ${rel}: ${r.data.scenarioCount} cenário(s) enviado(s).`);
  }

  if (sent > 0) {
    log(`\n${sent} arquivo(s) enviado(s) para «${projectName}». Abra o projeto no QA Assistant, aba Teste, e clique em «Importar».`);
  }
  return failures > 0 ? 1 : 0;
}

const isDirectRun = process.argv[1] && import.meta.url === pathToFileURL(path.resolve(process.argv[1])).href;
if (isDirectRun) {
  main(process.argv.slice(2)).then((code) => {
    process.exitCode = code;
  });
}
