if update_flag == 0 {
	exit
}


reaction_lines = [
	{
		text: actions[1].found ? ["That frog... Always telling everyone information they should not know."] : ["My stats should not bother you."]
	},
	{
		text: ["Resisting is pointless."]
	},
	{
		text: ["You will pay greatly for this, human."]
	},
	{
		text: ["Even if this violence will lead to violence, it has to be this way.", "I must capture you."]
	},
	{
		text: ["They... Are an exception..", "There are monsters who will move to NEW HOME if we threa...", "...Ahem, ENCOURAGE them.."]
	},
	{
		text: ["I... Am just following orders of KING ASGORE.", "There is nothing wrong with trying to please your government.", "AND DON'T YOU EVER CALL ME \"FLUFFY CAT\"!!!",]
	},
	{
		text: ["Wh... I... Am not suffering...", "Why do you even-"]
	},
	{
		text: ["What are you-", "HEY, HANDS OFF MY HEAD YOU IDIOT!", "YOU WANT ME TO REMAIN IN THIS ROYAL GUARD FOR ANOTHER 510 YEARS", "FOR MESSING UP THE EQUIPMENT?!"]
	},
	{
		text: ["var add"]
	},
	{
		text: ["Your magic is futile."]
	},
	{
		text: ["I will shatter this barrier with a single attack."]
	},
	{
		text: ["You are only delaying the inevitable."]
	},
	{
		text: ["This is not going to work."]
	},
	{
		text: ["Maybe capturing you was not a good decision.", "Instead, I am just going to kill you and bring your SOUL", "to KING ASGORE myself.", "Now, accept your fate I just erase."]
	},
	{
		text: ["...Human.", "I am tired of running after you and throwing these shurikens.", "Do not get me wrong, I am a royal guard, and I must capture you...", "But for now, I am not in condition to fight you.", "So stay here and DON'T GO ANYWHERE UNTIL I RETURN!!"]
	},
	{
		text: ["I guess I need to... Rethink some of the choises I made.", "I am incapable of fighting you anymore, human.", "We will likely meet each other once again in a while...", "But for now, I will let you go."]
	},
]

flavour_text = [
	{
		text: actions[1].found ? ["Alexis looks a bit surprised."] : ["The royal guard is hiding her stats well. Maybe I should've asked the underground residents a bit more."]
	},
	{
		text: actions[1].found ? ["Alexis attacks you!"] : ["The royal Guard attacks you!"]
	},
	{
		text: ["The battle makes Aurora feel more alive than ever.", "The air above the battle field is filled with fur.", "Froggit watches the fight in a distance in astonishment.", "..."]
	},
	{
		text: actions[3].found ? ["Aurora wants to continue this conversation."] : ["Aurora couldn't think of a way to continue conversation. Perhaps, sht can still wear the enemy out. (survive 10 turns, counting from the start)."]
	},
	{
		text: actions[4].found ? (actions[1].found ? ["Aurora noticed that Alexis' attacks are becoming weaker."] : ["Aurora noticed that Royal Guards' attacks are becoming weaker."]) : ["Aurora couldn't think of a way to continue conversation. Perhaps, she can still wear the enemy out. (survive 10 turns, counting from the start)."]
	},
	{
		text: actions[5].found ? (actions[1].found ? ["Aurora noticed that Alexis' attacks are becoming even more weaker..."] : ["Aurora noticed that Royal Guards' attacks are becoming even more weaker..."]) : ["Aurora couldn't think of a way to continue conversation. Perhaps, she can still wear the enemy out. (survive 10 turns, counting from the start)."]
	},
	{
		text: actions[1].found ? ["...Alexis is nervous."] : ["...The royal guard is nervous."]
	},
	{
		text: actions[1].found ? ["If Aurora continues attacking, Alexis might not prefer a peaceful solution to this."] : ["If Aurora continues attacking, the royal guard might not prefer a peaceful solution to this."]
	},
]

update_flag = 0