text_sentence_i = 0
update_flag = 0
curr_dialogue = []
battle_dialogue = []

enum HEADS {
	NONE,
	AURORA,
	ALEXIS_1,
	ALEXIS_2,
	TORIEL,
}

head = HEADS.NONE

// ГГЛАВНАЯ БАЗА ДИАЛОГОВ В СТРУКТУРИРОВАННОМ ВИДЕ
dialogue_db = {
    bench : [" (It's a bench.)", " (A good place to sleep.)"],
    
    bench_imposter : ["* MWAHAHAHAHHAAHHAAHAHHHAH!!",
"* TREMBLE IN FEAR, FOR I AM THE KING OF BENCHES!!",
"* HAVING ONE SINGLE ADDITIONAL PIXEL IN YOUR SPRITE...",
"* CAN GIVE YOU FULL CONTROL OVER THIS BURNING,",
"* BLOODY UNIVERSE!!"],
    
    broken_glasses : [" (Aurora's glasses are broken... It would be nice to get the new ones.)"],
    
    choice_1 : ["* My duty as a royal guard is to capture you...",
"* ...and bring up to His Majesty-meow...",
"* But my duty as a cat is to ask:",
"* What are you doing here-meow?..."],
    
    choice_2 : ["* All I want is to learn the secrets of this place and get out. ",
"* And I'm not interested in your duties... ",
"* It's not like I can't persevere to get you out of my way..."],
    
    column_dark : [" (It seems that sunlight only reaches the top.)"],
    
    column_flag : [" (This emblem is strangely familiar...)",
" (Most likely it was in one of the library books.)",
" (Toriel has it on her outfit, too.)"],
    
    diary : [" (It is unlikely that this book will be accepted back into the library.)"],
    
    doors : ["* I heard that those royal guards don't even like what they're doing.",
"* Most likely they're threatening us because they are too obedient to Asgore.",
" (Aurora thought this information could be useful and wrote it down.)"],
    
    froggit_hm_1 : ["* Ribbit, ribbit. (This is HOME, the capital of monsters in the Underground.)",
"* Ribbit... (The royal family used to live here...)",
"* ...ribbit, ribbit. (...but then ASGORE moved to NEW HOME, the newly founded city.)",
"* Ribbit, ribbit... (That guard is standing near the central building...)",
"* ...ribbit... (I will not go any further, I am too scared to look into her eyes...)",
"* Ribbit, ribbit. (...By the way, if you do not know, she is a cat.)",
"* Ribbit. (Maybe trying to pet her will work?)",
" (Aurora thought this information could be useful and wrote it down.)"],
    
    froggit_hm_2 : ["* Ribbit, ribbit. (I hope you can handle it... Otherwise I will be LEFT ALONE...)"],
    
    froggit_th_1 : ["* Ribbit, ribbit. (Excuse me, human... It is rude of me, but I want to ask you for help.)",
"* Ribbit, ribbit... (This is about HOME...)",
"* ...ribbit... (One of the royal guards from NEW HOME recently arrived...)",
"* ...ribbit. (...and now she is trying to force the residents to leave HOME and resettle.)",
"* Ribbit, ribbit. (She threatens the residents of HOME, drives them out of their homes.)",
"* Ribbit, ribbit... (She also kicked me out of my house a few hours ago...)",
"* ...ribbit... (And now I do not have a place to live...)",
"* Ribbit, ribbit. (You are the only hope... Perhaps when she will see you, human...)",
"* Ribbit. (She will get scared and run away in fear.)",
"* Ribbit, ribbit. (Oh, you want details?)",
"* Ribbit, ribbit. (Well, her name is Alexis, and her stats are 7 ATK and 10 DEF.)",
"* Ribbit, ribbit. (Let's go, I want my house back.)",
" (Aurora thought this information could be useful and wrote it down.)"],
    
    froggit_th_2 : ["* Ribbit. (Please come quickly.)"],
    
    granite : [" (Inside the cracked column, Aurora found a suspiciously edible piece of granite.)",
" (Well, at least there are edible rocks in the Underground.)",
" (Aurora put Granite of Science in her inventory (can only use in-battle).)",
" (It restores 10 HP upon usage.)"],
    
    h1_tablet : [" You thought froggit would be here?",
" BUT IT WAS ME, TABLET LOVER!",
" -Sincerely, tablet lover."],
    
    h1_wall_tablet : [" \"The righteous path of light monsters desire cannot exist without humans' support.\"",
" \"Let us end this pointless war and unite.\""],
    
    h2_wall_tablet : [" \"Up ahead: HOME, the capital of the Monsterkind.\"",
" \"The greatest city in the Underground, founded by Her Majesty and His Majesty.\""],
    
    info_stand : [" \"Welcome Home.\"", 
" \"Do not forget to keep the city clean... Eat more vegetables...\"", 
" \"If you are a human, please...\"",
" (The rest of the text is unreadable.)",
" \(A little lower than the plate, there's a hand-painted text.)",
" \"...Surrender to the royal guards.\""],
    
    info_stand_back : [" Meow Meow Meow something to make a less-meowy meow, so you can adjust the meoweness of the meow.",
" Meow Meow something to decide which meow to meow in this type of meow.",
" Meow something you would need to meow, because meow can be different.",
" Oh, by the way, what was the fox that jumps over the lazy dog? Toby Fox?",
" Probably."],
    
    lantern : [" (It's a little lighthouse. Just joking, it's a lamp post.)"],
    
    lantern_note : [" (It's a little lighthouse. Just joking, it's a lamp post.)",
" (There's a note attached to the base of the lantern.)",
" \"MY GOSH, DOES THIS SPRITE REALLY SUCK SO MUCH THAT IT LOOKS LIKE A LIGHTHOUSE?!\""],
    
    niko : ["* I'm just a robot. I was eating delicious batteries, and then teleported here...",
"* I wanna eat pancakes instead, really...",
"* ...but I'm not sure if their nutritional value is higher than that of batteries...",
"* Actually, you can have these pancakes, they are cool, too!",
" (Aurora got Battery-shaped pancakes.)",
" (They restore 50% IQ upon usage.)"],
    
    niko_2 : ["* Hopefully, you'll like the pancakes."],
    
    one_piece_guy : ["* I don't care who you are, a royal guard or a human, but I ask you one thing:",
"* Please leave at once and let us live in peace.",
"* The one piece.",
"* Is real."],
    
    pages : [" (This paper is torn to shreds.)",
" (The only line Aurora could read is \"Caution... X... Run...\")"],
    
    planter : [" (It's a flowerbed.)",
" (The flowers are so bright that Aurora could almost see one of them smiling at her.)"],
    
    planter_donut : [" (It's a donut-shaped planter!)",
" (Every Blender user should have at least one in their house!)"],
    
    saving_star : [" (The extraordinary light attracts Aurora's attention.)",
" (Growing perseverance guides her through the path of knowledge and revelations...)",
" (The knowledge of magic flows into her mind and fills her with PERSEVERANCE.)",
" (HP is restored. Aurora learned to cast IQ Shield!)",
" (It's a magic barrier that gives 30% dmg. resistance for 4 turns in-battle.)"],
    
    sm_1 : ["* ...residents of HOME, this is my last warning to you-meow.",
"* Our great king has already moved to NEW HOME...", 
"* And you should do the same-meow...",
"* ...Huh?..."],
    
    sm_2 : ["* A human-meow?..",
"* I did not expect to meet a human here-meow..."],
    
    sm_5 : ["* One frog asked for my help. ",
"* And if duties of the royal guards include threatening peopl-",
"* Ahem, monsters...",
"* In that case, it's not like I can't persevere to teach you a lesson."],
    
    sm_6 : ["* Sassy kid-meow...",
"* Before I catch you, I'll give your face a good scratch-meow..."],
    
    sm_7 : ["* What a nonsense, a human cares about monsters-meow...",
"* For years, humans threatened our race...",
"* ...and you think you're an exception-meow?..",
"* I think I'm the one here who should teach you a lesson-meow..."],
    
    steampunk_cat : ["* What, are you surprised there's an enemy from the location that does not exist?",
"* I am actually doing my part-time job pretty well as a placeholder object.",
"* You know, giving everyone their daily rickroll. And here's yours:",
"* Never gonna give you up, never gonna let you down"],

	too_many_items : [" (Aurora carries too much in her inventory) "],
	
    to_fl : ["* Ah, hello young lady!",
"* I am glad I found you before you got lost here...",
"* Probably you do not know what is going on.",
"* I am TORIEL, caretaker of the RUINS.",
"* A thriving place with its peaceful residents...",
"* Do not worry, little one... I will protect you in this place.",
"* Come! Let me take you to your new home..."],
    
    to_th_1 : ["* This is your new home, but...",
"* I am sorry, my child, I did not prepare for visitors...",
"* I need to leave you alone for a while to put things in order...",
"* Do not go far from here and do not break your new glasses..."],
    
    to_th_2 : ["* Do not be afraid, young one.",
"* You can explore the courtyard or rest on one of the benches.",
"* Actually, you might be hungry, so I'll give you this.",
"* It's a jar of Cinnamon-flavored juice.",
"* It might be too sweet, but it'll help you recover right away!"],
    
    to_th_3 : ["* Do not be afraid, young one.",
"* You can explore the courtyard or rest on one of the benches."],
    
    tree : [" (Every time this old tree grows any leaves, they fall right off.)"],
    
    windowsill : [" (It's a windowsill... There are dead tress staring at Aurora in sorrow.)",
" (It seems they were once blossoming with these red leaves.)"],

	zf_mentioned : [" * Psst. Hey! ",
	" * If you`re reading this, then...",
	" * ...",
	" * ...",
	" * Say hello to Zent Friday for me"]
}

actions = [
	{
		name: "Check",
		text: "Royal Guard - ATK ? DEF ? \nA strange guard who threatens\nto capture you.",
		custom_newline: true,
		found: 1,
		triggers: 0
	},
	{
		name: "Check",
		text: "ALEXIS - ATK 7 DEF 10 \nJust following the king's\norders. A little convincing\nwill make her retreat.",
		custom_newline: true,
		triggers: 0,
		found: 0
		
	},
	{
		name: "Try to reason",
		text: "* Must we really fight? If you think about it, this conflict can be resolved with words.",
		custom_newline: false,
		found: 1,
		triggers: 3,
		
	},
	{
		name: "What about the froggit?",
		text: "* That one froggit. You kicked him out of his house, and now he's homeless. How's that going to help your king?",
		custom_newline: false,
		triggers: 4,
		found: 0
	},
	{
		name: "Must you really do this?",
		text: "* Do you honestly like doing these atrocities? Or just lying to yourself? I mean, a cat this fluffy can't be that bad.",
		custom_newline: false,
		triggers: 5,
		found: 0
	},
	{
		name: "There are other ways.",
		text: "* You can do better things for your country, and you don't have to suffer through all this. Try being a teacher, it will likely improve both your situation and king's.",
		custom_newline: false,
		triggers: 6,
		found: 1
	},
	{
		name: "Pet",
		text: "I'm already regretting this.",
		custom_newline: false,
		triggers: 7,
		found: 1
	},
]

change_act = "ALEXIS - ATK 7 DEF 10 \nJust following the king's\norders."
change_act_2 = "ALEXIS - ATK 7 DEF 20 \n..."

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

inventory_items = []
