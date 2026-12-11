
public class Main {

	public static void main(String[] args) {
		
		//task6 (1)
		Pokemon pikachu = new Pokemon("Pikachu", "Electric", 20, 100);
		Pokemon charmander = new Pokemon("Charmander", "Fire", 18, 95);
		Pokemon squirtle = new Pokemon("Squirtle", "Water", 17, 100);
		Pokemon bulbasaur = new Pokemon("Bulbasaur", "Grass", 16, 105);
		Pokemon eevee = new Pokemon("Eevee", "Normal", 15, 90);
		Pokemon snorlax = new Pokemon("Snorlax", "Normal", 25, 160);

		//task6 (2)
		Trainer ash = new Trainer("Ash");
		ash.addPokemon(pikachu);
		ash.addPokemon(charmander);
		ash.addPokemon(squirtle);
		ash.addPokemon(bulbasaur);
		ash.addPokemon(eevee);
		ash.addPokemon(snorlax);
		
		//task6 (3)
		int dmg1 = pikachu.useSkill();
		charmander.defence(dmg1);

		//task6 (4)
		pikachu.upSkill("Thunderbolt", 35);
		int dmg2 = pikachu.useSkill();
		charmander.defence(dmg2);

		//task6 (5)
		ash.showTeam();
		
		//task6 (6)
		PokemonCenter center = new PokemonCenter("Viridian City Center");
		ash.visitCenter(center);
		ash.showTeam();


	}

}
