
//task 1
public class Skill {

	private String skillName;
	private int skillPower;
	
	public Skill(String name, int power) {
		this.skillName = name;
		this.skillPower = power;
	}
	
	public String getSkillName() { return this.skillName; }
	
	public int getSkillPower() { return this.skillPower; }
}
