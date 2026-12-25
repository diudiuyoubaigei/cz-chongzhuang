/**
 * 把中文译文写回服务端数据（packages/server/data）。
 *
 * - names.csv：所有名字（地名、怪物、NPC、任务、成就、物品……）。改译名只改这一个文件。
 * - strings/：对话和说明。每条带英文原文 `en` 和译文 `zh`，译文里的 `{英文名}` 会换成 names.csv 里的中文。
 *
 * 用法：node packages/tools/zh/apply.mjs          写回数据
 *       node packages/tools/zh/apply.mjs --check  只检查，不写文件
 */

import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

let root = path.dirname(fileURLToPath(import.meta.url)),
    dataPath = path.resolve(root, '../../server/data'),
    check = process.argv.includes('--check'),
    names = loadNames(),
    errors = [];

/** 读取 names.csv（支持带引号的单元格）。 */
function loadNames() {
    let text = fs.readFileSync(path.join(root, 'names.csv'), 'utf8').replace(/^\uFEFF/, ''),
        result = new Map();

    for (let line of text.split(/\r?\n/).slice(1)) {
        if (!line.trim()) continue;

        let [, english, chinese] = [...line.matchAll(/(?:^|,)(?:"((?:[^"]|"")*)"|([^,]*))/g)].map(
            (match) => (match[1] ?? match[2]).replaceAll('""', '"').trim()
        );

        result.set(english, chinese);
    }

    return result;
}

function getName(key, where) {
    let name = names.get(key);

    if (!name) errors.push(`${where}: names.csv 里缺少 “${key}”`);

    return name || key;
}

/**
 * 逐个替换 JSON 文本里的字符串，只动需要翻译的位置，保留文件原来的排版。
 * @param source JSON 文件的原文。
 * @param values 以路径（如 `apple/name`）为键的新值。
 */
function replaceStrings(source, values) {
    let output = '',
        last = 0,
        index = 0,
        found = new Set();

    let skip = () => {
        while (/\s/.test(source[index])) index++;
    };

    let readString = () => {
        let start = index++;

        while (source[index] !== '"') index += source[index] === '\\' ? 2 : 1;

        return [start, ++index];
    };

    let walk = (location) => {
        skip();

        let character = source[index];

        if (character === '{' || character === '[') {
            let close = character === '{' ? '}' : ']',
                position = 0;

            index++;
            skip();

            while (source[index] !== close) {
                let key = position++;

                if (character === '{') {
                    let [start, end] = readString();

                    key = JSON.parse(source.slice(start, end));

                    skip();
                    index++; // colon
                }

                walk(location === '' ? `${key}` : `${location}/${key}`);
                skip();

                if (source[index] === ',') index++;

                skip();
            }

            index++;
        } else if (character === '"') {
            let [start, end] = readString();

            if (values.has(location)) {
                output += source.slice(last, start) + JSON.stringify(values.get(location));
                last = end;
                found.add(location);
            }
        } else while (/[^\s,\]}]/.test(source[index] || ',')) index++;
    };

    walk('');

    return [output + source.slice(last), found];
}

let stringsPath = path.join(root, 'strings'),
    count = 0;

for (let file of fs.readdirSync(stringsPath, { recursive: true })) {
    if (!file.endsWith('.json')) continue;

    let entries = JSON.parse(fs.readFileSync(path.join(stringsPath, file), 'utf8')),
        target = path.join(dataPath, file),
        values = new Map();

    for (let [location, entry] of Object.entries(entries)) {
        let where = `${file} ${location}`;

        values.set(
            location,
            entry.name
                ? getName(entry.name, where)
                : entry.zh.replaceAll(/{([^}]+)}/g, (_, key) => getName(key, where))
        );
    }

    let source = fs.readFileSync(target, 'utf8'),
        [output, found] = replaceStrings(source, values);

    for (let location of values.keys())
        if (!found.has(location)) errors.push(`${file} ${location}: 数据里找不到这个位置`);

    JSON.parse(output); // 确认写回后仍是合法 JSON。

    if (check && output !== source) errors.push(`${file}: 数据和译文不一致，请运行 apply.mjs`);
    if (!check) fs.writeFileSync(target, output);

    count += found.size;
}

for (let error of errors) console.error(error);

console.log(`${check ? '检查' : '写入'} ${count} 条，${errors.length} 个问题。`);

if (errors.length > 0) process.exit(1);
