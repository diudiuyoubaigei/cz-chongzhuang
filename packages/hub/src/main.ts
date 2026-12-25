import Console from './console';
import API from './controllers/api';
import Cache from './controllers/cache';
import Handler from './network/handler';
import Models from './controllers/models';
import Mailer from './controllers/mailer';

import log from '@cz/common/util/log';
import config from '@cz/common/config';

export default class Main {
    private cache: Cache = new Cache();
    private handler: Handler = new Handler(); // The network handler.
    private models: Models = new Models();
    private mailer: Mailer = new Mailer();

    public constructor() {
        log.notice(`Initializing ${config.name} Hub ${config.gver}.`);

        // Callbacks for the web socket server.
        this.handler.onConnection(this.models.connect.bind(this.models));
        this.handler.onDisconnect(this.models.remove.bind(this.models));

        // Callbacks for the server handler.
        this.models.onAdd(this.handleAdd.bind(this));
        this.models.onRemove(this.handleRemove.bind(this));
        this.models.onPlayer(this.handlePlayer.bind(this));

        if (this.handler.ready) log.notice(`Hub is now listening on port: ${config.hubWsPort}.`);

        new Console(this.models);
        new API(this.models, this.mailer, this.cache);
    }

    /**
     * Callback handler for when a new server is added.
     * @param serverId The id of the server we just added.
     */

    private handleAdd(id: number, name: string): void {
        log.notice(`${name} ${id} has come online!`);
    }

    /**
     * Callback handler for when a server times out.
     * @param serverId The id of the server that timed out.
     */

    private handleRemove(id: number, name: string): void {
        log.notice(`${name} ${id} has disconnected.`);
    }

    /**
     * Callback for when a player logs out or logs into any of the servers.
     * @param username The username of the player that logged in or out.
     * @param serverId The id of the server the player logged in or out of.
     * @param logout Whether or not the player logged out.
     * @param population The current population of all the servers.
     */

    private handlePlayer(
        username: string,
        serverId: number,
        logout: boolean,
        population: number
    ): void {
        log.notice(
            `${username} ${logout ? 'has logged out of' : 'has logged into'} server ${serverId}.`
        );
    }
}

new Main();
