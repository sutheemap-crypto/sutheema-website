public class PokemonCenter {
	   private String centerName;

	    public PokemonCenter(String centerName) {
	        this.centerName = centerName;
	    }

	    public String getCenterName() {
	        return centerName;
	    }
	    
	    public void healPokemon(Pokemon pokemon) { //task 4
	        if (pokemon != null) {
	            pokemon.heal(30); // ****
	            //print (??????)
	        }
	    }

}
