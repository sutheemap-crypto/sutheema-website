public class Trainer {
    private String trainerName;
    private Pokemon[] team; //task3 (1)

    public Trainer(String trainerName) {
        this.trainerName = trainerName;
        this.team = new Pokemon[5]; //task3 (2)
    }
    
    public int getPokemonCount() { //task3 (3)
    	int count = 0;
    	for(Pokemon p:this.team) {
    		if(p != null) {count++;}
    	} 
    	return count;
    }
    
    public void addPokemon(Pokemon pokemon) { //task3 (4)
		for(int i=0; i<this.team.length; i++) {
    		if(this.team[i] == null) {
    			this.team[i] = pokemon;
    			//print (?????)
    			return;
    		}
    	}
		//print(?????)
    }
    
    public void showTeam() {
        //print(????)
        for (int i = 0; i < team.length; i++) {
            if (team[i] != null) {
                //print (???)
            }
        }
    }

	public void visitCenter(PokemonCenter center) { //task5
        //print (????)
        for (int i = 0; i < team.length; i++) {
            if (team[i] != null) {
                center.healPokemon(team[i]);
            }
        }
    }

    
}
