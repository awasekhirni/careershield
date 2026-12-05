-- Relational Database Schema (PostgreSQL / SQLite compatible)
CREATE TABLE personality_archetypes (
    id INT PRIMARY KEY,
    type VARCHAR(50) NOT NULL UNIQUE,
    archetype_category VARCHAR(100),
    description TEXT NOT NULL,
    communication_style VARCHAR(255),
    management_tip TEXT,
    leadership_manifestation TEXT,
    managing_up_strategy TEXT,
    interview_question TEXT,
    interview_red_flag TEXT,
    interview_green_flag TEXT
);

CREATE TABLE archetype_traits (
    id SERIAL PRIMARY KEY,
    archetype_id INT REFERENCES personality_archetypes(id) ON DELETE CASCADE,
    trait_type VARCHAR(20) CHECK (trait_type IN ('positive', 'challenging')),
    trait_description TEXT NOT NULL
);

CREATE TABLE archetype_mbti_mappings (
    archetype_id INT REFERENCES personality_archetypes(id) ON DELETE CASCADE,
    mbti_code VARCHAR(30) NOT NULL,
    PRIMARY KEY (archetype_id, mbti_code)
);

CREATE TABLE team_pairing_matrix (
    archetype_a_id INT REFERENCES personality_archetypes(id) ON DELETE CASCADE,
    archetype_b_label VARCHAR(100) NOT NULL,
    interaction_type VARCHAR(20) CHECK (interaction_type IN ('complement', 'clash')),
    PRIMARY KEY (archetype_a_id, archetype_b_label, interaction_type)
);

INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (1, 'WHINER', 'Challenging / Energy Drainer', 'Whiners emphasize problems rather than explore possibilities. They blame and complain about unfairness, workloads or other people to avoid taking responsibility.', 'Passive-aggressive, defensive, complaint-driven', 'Acknowledge their concern briefly, then immediately pivot the conversation by asking, ''What solutions do you propose?''', 'Plays the victim to upper management, complains about lack of resources instead of advocating effectively, and publicly blames their own team when targets are missed.', 'Come to every 1-on-1 with pre-packaged solutions so they have nothing to vent about. Frame your updates around how your work shields them from upper-management scrutiny.', 'Tell me about a time a project failed or became unfair due to circumstances outside your control. How did you respond?', 'Blames management, peers, or tools entirely without mentioning a single action they took to adapt or solve the issue.', 'Acknowledges the obstacle objectively and focuses on how they pivoted or escalated constructively.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (1, 'positive', 'Quick to spot potential bottlenecks or unfair processes');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (1, 'positive', 'Vocalizes team frustrations that others might suppress');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (1, 'challenging', 'Focuses exclusively on problems rather than solutions');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (1, 'challenging', 'Deflects personal accountability');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (1, 'challenging', 'Lowers overall team morale');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (1, 'INFP (unhealthy)');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (1, 'ISFP (unhealthy)');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (1, 'ISFJ (stressed)');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (1, 'FIXER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (1, 'STRATEGIST', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (1, 'GO-GETTER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (1, 'ENERGIZER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (1, 'OPTIMIST', 'clash');
INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (2, 'MANIPULATOR', 'Challenging / Toxic', 'Manipulators use subtle persuasion tactics—often twisting facts or exaggerating details—to fool you. They''re skilled at exploiting your emotions to get what they want.', 'Indirect, persuasive, emotionally charged, strategic', 'Document all agreements in writing, rely strictly on objective facts, and maintain firm professional boundaries.', 'Uses guilt, moving goalposts, or triangulation (pitting direct reports against each other) to maintain control and take credit for wins.', 'Maintain a strict paper trail via follow-up emails after every verbal conversation. Keep interactions strictly professional, neutral, and data-backed without sharing personal vulnerabilities.', 'Describe a situation where you had to persuade a skeptical stakeholder to change their mind. What tactics worked best?', 'Brags about exploiting personal insecurities, withholding information, or pitting colleagues against one another.', 'Emphasizes transparent data, mutual alignment, and active listening.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (2, 'positive', 'High social awareness and emotional intelligence');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (2, 'positive', 'Persuasive and politically savvy');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (2, 'challenging', 'Twists facts and exaggerates details');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (2, 'challenging', 'Exploits others'' emotions for personal gain');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (2, 'challenging', 'Erodes psychological safety and trust');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (2, 'ENTP (unhealthy)');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (2, 'ENFJ (unhealthy)');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (2, 'INTJ (unhealthy)');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (2, 'STRATEGIST (in external negotiations only)', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (2, 'PEOPLE PLEASER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (2, 'OPTIMIST', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (2, 'SILENT ACHIEVER', 'clash');
INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (3, 'PEOPLE PLEASER', 'Supportive / Overextended', 'People pleasers will go out of their way to make you happy because they seek approval and validation. Their desire to be liked and accepted can lead to burnout and feelings of resentment in the long run.', 'Agreeable, warm, hesitant to disagree, validating', 'Monitor their workload closely, explicitly give them permission to push back, and reward honest feedback over mere agreement.', 'Over-commits their team to impossible deadlines to please executives, avoids giving tough performance feedback, and struggles to make unpopular decisions.', 'Proactively help them prioritize by presenting trade-offs clearly (''If we take on X, Y will slip by two weeks—which do you prefer?''). Reassure them when you deliver realistic timelines.', 'Tell me about a time you had to push back on an unrealistic deadline or say ''no'' to a senior stakeholder.', 'Admits they never say no and just worked 80-hour weeks to keep everyone happy.', 'Explains how they negotiated trade-offs politely while protecting quality and boundaries.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (3, 'positive', 'Highly cooperative, empathetic, and accommodating');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (3, 'positive', 'Fosters team harmony and avoids unnecessary conflict');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (3, 'positive', 'Willing to help teammates in need');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (3, 'challenging', 'Inability to say ''no'' leads to severe burnout');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (3, 'challenging', 'Avoids giving honest, constructive feedback');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (3, 'challenging', 'May harbor hidden resentment over time');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (3, 'ESFJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (3, 'ISFJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (3, 'ENFJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (3, 'INFP');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (3, 'STRATEGIST', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (3, 'SILENT ACHIEVER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (3, 'SLACKER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (3, 'MANIPULATOR', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (3, 'KNOW-IT-ALL', 'clash');
INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (4, 'NAYSAYER', 'Challenging / Skeptic', 'Naysayers are quick to reject ideas and point out flaws without offering solutions or support. Their negativity can kill enthusiasm to take risks and move forward boldly.', 'Blunt, critical, skeptical, risk-averse', 'Harness their critical eye during the risk-analysis phase, and require them to pair every critique with a potential fix.', 'Reflexively shoots down team proposals in brainstorms, creating a culture of fear where employees stop bringing forward new ideas.', 'Pre-wire big ideas by asking for their risk assessment early (''Before I finalize this, what flaws do you see?''). Present ideas as small, low-risk pilot experiments.', 'Think of a new initiative at a past job that you believed was flawed from the start. How did you handle it?', 'Took pride in shooting the idea down publicly or saying ''I told you so'' when it struggled.', 'Raised specific risk concerns privately along with a proposed mitigation plan.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (4, 'positive', 'Strong risk assessment and critical thinking skills');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (4, 'positive', 'Prevents the team from rushing into flawed plans');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (4, 'challenging', 'Dismisses new ideas prematurely');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (4, 'challenging', 'Offers criticism without constructive alternatives');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (4, 'challenging', 'Stifles innovation and risk-taking');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (4, 'ISTJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (4, 'INTJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (4, 'ISTP');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (4, 'OPTIMIST', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (4, 'GO-GETTER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (4, 'ENERGIZER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (4, 'CHARMER', 'clash');
INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (5, 'KNOW-IT-ALL', 'Dominant / Expert', 'Know-it-alls like to dominate conversations by sharing their knowledge and expertise. They don''t like to be challenged because questioning them attacks their ego.', 'Authoritative, lecturing, defensive when challenged', 'Validate their expertise publicly first, then frame alternative ideas as curious questions rather than direct challenges.', 'Micromanages execution because they believe only they know the ''right'' way, turning team meetings into one-way lectures.', 'Ask for their advice before pitching alternatives so they feel ownership. Frame your suggestions as building upon their established framework.', 'Tell me about a time a junior teammate proved your initial assumption wrong. What happened?', 'Struggles to recall an example or minimizes the other person''s contribution.', 'Openly credits the teammate and describes how they updated their approach.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (5, 'positive', 'Deep subject-matter expertise and thorough preparation');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (5, 'positive', 'Confident decision-maker in their domain');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (5, 'positive', 'Valuable resource for technical or complex questions');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (5, 'challenging', 'Monopolizes meetings and dismisses others'' input');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (5, 'challenging', 'Becomes defensive when questioned or corrected');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (5, 'challenging', 'Struggles with collaborative brainstorming');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (5, 'ENTJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (5, 'INTJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (5, 'ESTJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (5, 'INTP');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (5, 'SILENT ACHIEVER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (5, 'GO-GETTER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (5, 'KNOW-IT-ALL', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (5, 'CHARMER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (5, 'NAYSAYER', 'clash');
INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (6, 'SLACKER', 'Challenging / Underperformer', 'Slackers are great at dodging work and burdening others with extra tasks. They do the bare minimum and refuse to take accountability for not meeting expectations.', 'Evasive, casual, deflective', 'Set crystal-clear, measurable deliverables with strict deadlines and conduct frequent one-on-one progress checks.', 'Absentee manager who dumps their own strategic responsibilities onto senior reports while disappearing during crunch times.', 'Send concise weekly bullet summaries of decisions needed from them with a default action (''Unless I hear otherwise by Thursday, I will proceed with Option A'').', 'Walk me through a project where you had minimal supervision. How did you structure your daily output?', 'Gives vague ''we'' answers and cannot point to concrete personal deliverables or metrics.', 'Details self-imposed milestones, proactive check-ins, and measurable results.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (6, 'positive', 'Often finds shortcuts or ways to simplify overly complex tasks');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (6, 'positive', 'Remains calm and unbothered under pressure');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (6, 'challenging', 'Delegates their own responsibilities onto peers');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (6, 'challenging', 'Delivers bare-minimum quality');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (6, 'challenging', 'Avoids accountability for missed deadlines');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (6, 'INTP (unmotivated)');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (6, 'ISTP (unmotivated)');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (6, 'ESFP (unfocused)');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (6, 'STRATEGIST (for process automation)', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (6, 'PERFECTIONIST', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (6, 'GO-GETTER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (6, 'PEOPLE PLEASER', 'clash');
INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (7, 'CHARMER', 'Social / Persuasive', 'Charmers can light up a room with their warmth and aura. Their charisma can make you feel special even when they manipulate you with empty promises and statements that lack substance.', 'Charismatic, expressive, flattering, persuasive', 'Look past the charm to evaluate concrete output, and follow up verbal commitments with written action items.', 'Makes grand, inspiring promises in all-hands meetings and praises everyone warmly, but fails to follow through on promotions, budgets, or operational blockers.', 'Enjoy the rapport, but convert every verbal promise into a written recap email with clear dates and owners so commitments cannot quietly vanish.', 'Give me a specific, data-backed example of a project you delivered end-to-end without relying on a team to carry the execution.', 'Uses heavy buzzwords, flattery, and storytelling while dodging specific metrics or personal execution details.', 'Backs up strong interpersonal warmth with concrete KPIs and hands-on execution.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (7, 'positive', 'Builds instant rapport with clients and stakeholders');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (7, 'positive', 'Elevates the social energy of the room');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (7, 'positive', 'Skilled at networking and relationship building');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (7, 'challenging', 'Over-promises and under-delivers');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (7, 'challenging', 'Relies on charisma rather than substantive work');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (7, 'challenging', 'Can be superficially manipulative');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (7, 'ENFP');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (7, 'ESFP');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (7, 'ENTP');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (7, 'ENFJ');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (7, 'SILENT ACHIEVER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (7, 'PERFECTIONIST', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (7, 'NAYSAYER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (7, 'KNOW-IT-ALL', 'clash');
INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (8, 'PERFECTIONIST', 'Detail-Oriented / Methodical', 'Perfectionists have extremely high standards and can often get stuck in endless refinements or critiques that can delay projects and slow down progress.', 'Precise, analytical, detail-focused, critical', 'Define clear ''done is better than perfect'' criteria early on and set hard cut-off times for revisions.', 'Bottlenecks team velocity by rewriting every document, nitpicking minor formatting, and shifting quality standards at the eleventh hour.', 'Align explicitly on ''Definition of Done'' and quality tiers before starting work, and share early rough drafts to catch preferences before investing heavy effort.', 'Tell me about a time you had to ship a project at 80% readiness to hit a critical deadline. How did you decide what to cut?', 'States they would never ship anything less than 100% polished, even if it meant missing a business-critical launch.', 'Demonstrates clear prioritization between must-have quality standards and nice-to-have polish.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (8, 'positive', 'Produces exceptionally high-quality, error-free work');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (8, 'positive', 'Strong attention to detail and aesthetic or technical precision');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (8, 'positive', 'Raises the overall quality bar for the team');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (8, 'challenging', 'Struggles with perfectionism-induced procrastination');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (8, 'challenging', 'Misses deadlines due to endless tweaking');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (8, 'challenging', 'Can be overly critical of teammates'' work');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (8, 'ISTJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (8, 'INTJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (8, 'INFJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (8, 'ISFJ');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (8, 'GO-GETTER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (8, 'CHARMER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (8, 'SLACKER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (8, 'ENERGIZER', 'clash');
INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (9, 'GO-GETTER', 'Action-Oriented / Driver', 'Go-getters are highly action oriented and like to get things done. They''re often pulled in to get projects back on track, but their desire to move fast can make them overlook details or skip important steps.', 'Direct, fast-paced, results-oriented, concise', 'Pair them with a detail-oriented partner (like a Perfectionist or Strategist) to review quality before final delivery.', 'Drives relentless urgency, changes priorities mid-sprint without warning, and unintentionally burns out methodical team members.', 'Lead with the bottom line first (BLUF), keep updates brief and metric-focused, and flag critical risks in terms of how they threaten speed or delivery.', 'Tell me about a time moving too fast caused an unintended mistake or team friction. What did you learn?', 'Dismisses process, compliance, or teammates'' concerns as ''red tape'' that slows them down.', 'Values speed while actively building lightweight checklists or peer reviews to prevent blind spots.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (9, 'positive', 'High execution speed and relentless drive');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (9, 'positive', 'Thrives in fast-paced environments and rescues stalled projects');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (9, 'positive', 'Proactive and self-motivated');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (9, 'challenging', 'Overlooks critical details or compliance steps');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (9, 'challenging', 'May steamroll slower, more methodical teammates');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (9, 'challenging', 'Prone to rushing into execution without a full plan');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (9, 'ESTP');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (9, 'ENTJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (9, 'ESTJ');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (9, 'PERFECTIONIST', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (9, 'STRATEGIST', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (9, 'WHINER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (9, 'SLACKER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (9, 'STRATEGIST (if unaligned on pacing)', 'clash');
INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (10, 'FIXER', 'Action-Oriented / Rescuer', 'Fixers dive in with confidence into crisis situations or messy problems. Their behavior can often promote dependency instead of empowerment.', 'Reassuring, directive, pragmatic, solution-focused', 'Encourage them to transition from ''doing'' to ''coaching'' by guiding teammates to solve their own issues.', 'Jumps into individual contributor work whenever trouble hits, robbing direct reports of ownership and stalling their career growth.', 'When bringing them a problem, immediately state: ''I have a proposed fix—I just need your quick sanity check rather than you having to jump in.''', 'Describe a recurring crisis on your team. How did you solve it permanently rather than just putting out the fire yourself?', 'Enjoys being the indispensable hero who single-handedly rescues projects at midnight.', 'Focuses on documenting runbooks, training peers, and eliminating root causes.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (10, 'positive', 'Calm, confident, and decisive during emergencies');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (10, 'positive', 'Resourceful and quick to troubleshoot messy problems');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (10, 'positive', 'Reliable safety net when things go wrong');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (10, 'challenging', 'Creates team dependency by solving everything themselves');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (10, 'challenging', 'Prevents junior members from learning through struggle');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (10, 'challenging', 'Can become a bottleneck for problem resolution');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (10, 'ISTP');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (10, 'ESTP');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (10, 'ESTJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (10, 'ENFJ');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (10, 'WHINER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (10, 'OPTIMIST', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (10, 'KNOW-IT-ALL', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (10, 'PERFECTIONIST', 'clash');
INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (11, 'OPTIMIST', 'Visionary / Morale Booster', 'An optimist''s sunny outlook can lift team spirits by showing possibilities where others see obstacles. They need to balance optimism with facts though, because ignoring reality can often be disastrous.', 'Upbeat, encouraging, big-picture, enthusiastic', 'Value their morale-boosting energy while pairing them with realistic planners to ground ideas in hard data.', 'Sets wildly optimistic timelines, glosses over team burnout with motivational speeches, and avoids acknowledging failing metrics until it is too late.', 'Match their positive energy first (''I love the vision for Q3''), then anchor the conversation in concrete resource math (''To hit that safely, here are the two options'').', 'Tell me about a time a project you were excited about hit severe, unexpected data or budget constraints. How did you adjust?', 'Insists everything worked out fine through sheer positive attitude without acknowledging real trade-offs.', 'Maintained team morale while transparently adjusting scope and timelines based on facts.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (11, 'positive', 'Maintains high morale during difficult periods');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (11, 'positive', 'Reframes obstacles into creative opportunities');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (11, 'positive', 'Inspires hope and forward momentum');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (11, 'challenging', 'Can suffer from toxic positivity or denial of real risks');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (11, 'challenging', 'Underestimates timelines, budgets, or technical hurdles');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (11, 'challenging', 'May overlook objective data that contradicts their vision');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (11, 'ENFP');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (11, 'ESFP');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (11, 'ESFJ');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (11, 'NAYSAYER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (11, 'STRATEGIST', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (11, 'FIXER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (11, 'WHINER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (11, 'MANIPULATOR', 'clash');
INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (12, 'ENERGIZER', 'Social / Catalyst', 'Energizers bring infectious enthusiasm that gets projects moving and teams engaged. Their energy if not channeled properly can make team members feel exhausted and burnt out.', 'Animated, passionate, fast-talking, inspiring', 'Direct their high energy toward brainstorming sessions, launches, and client pitches while building in quiet focus time for the team.', 'Creates constant ''shiny object'' whiplash, schedules excessive high-energy brainstorms, and leaves introverted reports exhausted and unfocused.', 'Help them channel their ideas into a prioritized backlog, and proactively protect deep-work blocks on your calendar to execute their vision.', 'How do you adapt your working style when collaborating with quieter, highly methodical teammates?', 'Views quieter colleagues as unengaged or slow and tries to force everyone to match their pace.', 'Gives space for asynchronous reflection and channels enthusiasm without steamrolling.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (12, 'positive', 'Sparks high engagement and momentum at project kickoffs');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (12, 'positive', 'Motivates reluctant or sluggish team members');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (12, 'positive', 'Creates an exciting, dynamic workplace culture');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (12, 'challenging', 'Can overwhelm introverted or methodical colleagues');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (12, 'challenging', 'May create unsustainable pacing that leads to team burnout');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (12, 'challenging', 'Sometimes scatters focus across too many initiatives');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (12, 'ENFP');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (12, 'ENTP');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (12, 'ESFP');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (12, 'SILENT ACHIEVER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (12, 'STRATEGIST', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (12, 'PERFECTIONIST', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (12, 'NAYSAYER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (12, 'WHINER', 'clash');
INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (13, 'STRATEGIST', 'Analytical / Planner', 'Strategists are great at mapping out plans and providing clarity on how different pieces fit together. But they can also get stuck in analysis paralysis and fail to act when it''s needed the most.', 'Structured, logical, conceptual, methodical', 'Give them time to build the roadmap, then enforce clear ''decision deadlines'' to move them from planning into execution.', 'Traps the team in endless planning decks and theoretical debates while competitors or market shifts pass them by.', 'Present recommendations structured logically with clear frameworks, and propose low-cost, reversible pilot tests to help them pull the trigger.', 'Tell me about a time you had to make an important strategic decision with only 60% of the data you wanted.', 'Admits to delaying decisions indefinitely until every variable was modeled.', 'Explains how they identified reversible vs. irreversible decisions and acted decisively.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (13, 'positive', 'Exceptional long-term vision and systems thinking');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (13, 'positive', 'Brings structure and clarity to complex, ambiguous goals');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (13, 'positive', 'Anticipates downstream consequences before they happen');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (13, 'challenging', 'Prone to overthinking and analysis paralysis');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (13, 'challenging', 'Slow to pivot or take immediate action in fast-changing scenarios');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (13, 'challenging', 'May get frustrated by spontaneous, unplanned changes');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (13, 'INTJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (13, 'ENTJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (13, 'INTP');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (13, 'INFJ');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (13, 'GO-GETTER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (13, 'ENERGIZER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (13, 'OPTIMIST', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (13, 'SLACKER', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (13, 'GO-GETTER (if unaligned on planning)', 'clash');
INSERT INTO personality_archetypes (id, type, archetype_category, description, communication_style, management_tip, leadership_manifestation, managing_up_strategy, interview_question, interview_red_flag, interview_green_flag) VALUES (14, 'SILENT ACHIEVER', 'Steady / Backbone', 'Silent achievers contribute significantly while working behind the scenes because they''re not interested in self-promotion. But not putting in the effort to bring visibility to their work can mean their efforts go unrecognized.', 'Reserved, concise, thoughtful, understated', 'Actively spotlight their wins in public forums and create low-pressure ways for them to share updates.', 'Leads by quiet example and protects the team from drama, but may fail to advocate loudly enough for team headcount, raises, or executive visibility.', 'Equip them with concise, metric-rich impact summaries so they can easily showcase your team''s wins to senior leadership without feeling boastful.', 'What is a major behind-the-scenes contribution you made recently that didn''t get the spotlight it deserved?', 'Cannot articulate the business impact of their work even when prompted directly.', 'Quietly but clearly explains high-impact operational improvements they built.');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (14, 'positive', 'Delivers consistent, high-value output without drama or ego');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (14, 'positive', 'Deeply focused, self-sufficient, and dependable');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (14, 'positive', 'Stabilizes the team through steady execution');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (14, 'challenging', 'Frequently overlooked for promotions and leadership roles');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (14, 'challenging', 'May feel undervalued if managers aren''t paying close attention');
INSERT INTO archetype_traits (archetype_id, trait_type, trait_description) VALUES (14, 'challenging', 'Hesitant to speak up in loud group settings');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (14, 'ISTJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (14, 'ISFJ');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (14, 'INTP');
INSERT INTO archetype_mbti_mappings (archetype_id, mbti_code) VALUES (14, 'ISTP');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (14, 'CHARMER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (14, 'ENERGIZER', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (14, 'KNOW-IT-ALL', 'complement');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (14, 'MANIPULATOR', 'clash');
INSERT INTO team_pairing_matrix (archetype_a_id, archetype_b_label, interaction_type) VALUES (14, 'SLACKER', 'clash');