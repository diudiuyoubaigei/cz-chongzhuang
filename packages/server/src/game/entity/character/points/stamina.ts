import Points from './points';

export default class Stamina extends Points {
    private staminaCallback?: () => void;

    public constructor(stamina: number, maxStamina?: number) {
        super(stamina, maxStamina || stamina);
    }

    public override increment(amount: number): void {
        super.increment(amount);

        this.staminaCallback?.();
    }

    public override decrement(amount: number): void {
        super.decrement(amount);

        this.staminaCallback?.();
    }

    public override reset(): void {
        super.reset();

        this.staminaCallback?.();
    }

    /**
     * Used when loading the player, the maximum depends on the skill that is loaded later on.
     * @param stamina The stamina that the player had when they logged out.
     */

    public updateStamina(stamina: number): void {
        super.updatePoints(stamina);
    }

    public setMaxStamina(maxStamina: number): void {
        super.setMaxPoints(maxStamina);
    }

    public getStamina(): number {
        return this.points;
    }

    public getMaxStamina(): number {
        return this.maxPoints;
    }

    public onStamina(callback: () => void): void {
        this.staminaCallback = callback;
    }
}
