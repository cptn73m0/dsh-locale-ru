/**
 * Host half of the Russian language pack (dsh-locale-ru).
 *
 * DSH 0.2.2 ships official Russian dictionaries for every client namespace, so
 * the pack fills only the gaps the running build leaves. The host knows the
 * installation layout and can answer the browser half's probe.
 *
 * Draft only: the browser half ships a fixed fallback list because DSH exposes
 * no documented custom Host<->Client message channel. Wire this up when one
 * becomes available; the probe logic below is already testable in isolation.
 */

import fs from 'node:fs';

/** The only locale this pack supplies. */
const LOCALE = 'ru';
/** Extensions a shipped resource may use. */
const RESOURCE_EXTENSIONS = ['json', 'ts', 'js'];

/** Candidate packages that may ship official Russian text for a namespace. */
function candidatePackages(namespace) {
  const names = [`@deepseek-ai/dsh-client-ui-${namespace}`, `@deepseek-ai/${namespace}`];
  if (namespace === 'common' || namespace === 'settings.locale') names.push('@deepseek-ai/dsh-client-locale');
  return names;
}

/**
 * Whether the running build ships official Russian text for one namespace.
 * @param {string} modulesRoot absolute path of the runtime's node_modules
 * @param {string} namespace
 * @returns {boolean}
 */
export function hasOfficialRussian(modulesRoot, namespace) {
  for (const packageName of candidatePackages(namespace)) {
    for (const relative of ['locale', 'resources', `resources/${namespace}`, `locale/${namespace}`]) {
      for (const extension of RESOURCE_EXTENSIONS) {
        if (fs.existsSync(`${modulesRoot}/${packageName}/${relative}/${LOCALE}.${extension}`)) return true;
      }
    }
  }
  return false;
}

/**
 * Answer the probe for a list of namespaces.
 * @param {string} modulesRoot
 * @param {string[]} namespaces
 * @returns {string[]} the namespaces without official Russian
 */
export function probe(modulesRoot, namespaces) {
  return namespaces.filter((namespace) => {
    try {
      return !hasOfficialRussian(modulesRoot, namespace);
    } catch (error) {
      return true;
    }
  });
}

/** Host entry point; nothing to mount until a bridge exists. */
export function apply() {}
