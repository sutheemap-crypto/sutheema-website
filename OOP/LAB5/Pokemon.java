
public class Pokemon {
    private String name;
    private String type;
    private int attack_power;
    private int hp;
    
    //task 2 (1)
    private Skill skill; //Skill แรกคือชื่อคลาส skill คือ value


    public Pokemon(String name, String type, int power, int hp) {
        this.name = name;
        this.type = type;
        this.attack_power = power;
        this.hp = hp;
        this.skill = null; //task2 (2)
    }

    public String getName() { return name; }
    public String getType() { return type; }
    public int getAttack_power() { return attack_power; }
    public int getHp() { return hp; }

    //task 2(3)
    public void upSkill(String name, int power) {
    	this.skill = new Skill(name,power); //parameter ดูที่ class Skill
    	//System.out.print ( ????? )
    }
    
    //task2 (4)
    public int useSkill() {
    	if (this.skill == null) {
    		//System.out.print("[ชื่อโปเกม่อน] learned [ชื่อสกิล]!");
    		return 0;
    	} else {
    		//System.out.print("[ชื่อโปเกม่อน] uses [ชื่อสกิล]!");
    		return this.attack_power + this.skill.getSkillPower();
    	}
    }
    
    public int attack() {
        System.out.println(name + " attacks normally!");
        return attack_power;
    }

    private int isDodge() {
        int value = (int) (Math.random() * 2);
        if (value == 0) {
            System.out.println(name + " -> dodge fail");
        } else {
            System.out.println(name + " -> dodged!");
        }
        return value;
    }

    public void defence(int incomingPower) {
        int damage = incomingPower * (1 - isDodge());
        hp -= damage;
        if (hp < 0) hp = 0;
        System.out.println(name + " took " + damage + " damage. (Remaining HP: " + hp + ")");
    }

    public void heal(int amount) {
        hp += amount;
    }
}
