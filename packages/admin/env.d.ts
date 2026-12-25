/// <reference types="astro/client" />

import type config from '@cz/common/config';

declare global {
    let globalConfig: typeof config;
}

export {};
