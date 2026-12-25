import esbuild from 'esbuild';

await esbuild.build({
    entryPoints: ['./src/main.ts'],
    outfile: './dist/main.js',
    minify: true,
    bundle: true,
    sourcemap: true,
    format: 'esm',
    platform: 'node',
    // Libraries that are only loaded when they're enabled stay out of the bundle.
    external: ['uws', 'discord.js', 'express', 'axios', '@sentry/node', '@sentry/tracing'],
    banner: {
        js: `
            import { createRequire as topLevelCreateRequire } from 'module';
            const require = topLevelCreateRequire(import.meta.url);
        `
    }
});
