% =========================================
% SKILL RECOMMENDATION SYSTEM
% =========================================

% -----------------------------------------
% DATABASE FACTS
% -----------------------------------------

% skill(SkillName, Domain, Difficulty, DemandLevel).
skill(python, ai, beginner, very_high).
skill(statistics, ai, beginner, high).
skill(linear_algebra, ai, intermediate, high).
skill(machine_learning, ai, intermediate, very_high).
skill(deep_learning, ai, advanced, very_high).
skill(nlp, ai, advanced, high).
skill(computer_vision, ai, advanced, high).
skill(prompt_engineering, ai, intermediate, very_high).
skill(data_structures, backend, intermediate, high).
skill(algorithms, backend, intermediate, high).
skill(html, web, beginner, high).
skill(css, web, beginner, high).
skill(javascript, web, beginner, very_high).
skill(react, web, intermediate, very_high).
skill(nodejs, backend, intermediate, very_high).
skill(rest_api, backend, intermediate, very_high).
skill(java, backend, intermediate, high).
skill(git, web, beginner, high).
skill(sql, database, beginner, very_high).
skill(database_design, database, intermediate, high).
skill(postgresql, database, intermediate, high).
skill(mongodb, database, intermediate, high).
skill(docker, cloud, intermediate, very_high).
skill(linux, cloud, beginner, high).
skill(aws, cloud, intermediate, very_high).
skill(kubernetes, cloud, advanced, high).
skill(networking, cybersecurity, intermediate, high).
skill(ethical_hacking, cybersecurity, advanced, high).
skill(cryptography, cybersecurity, advanced, high).
skill(system_design, backend, advanced, high).

% Dependencies are stored as lists. Recursive rules later expand these into
% direct and indirect prerequisites.
skill_requires(machine_learning, [python, statistics]).
skill_requires(deep_learning, [machine_learning, linear_algebra]).
skill_requires(nlp, [machine_learning, python]).
skill_requires(computer_vision, [deep_learning, linear_algebra]).
skill_requires(prompt_engineering, [python]).
skill_requires(react, [javascript]).
skill_requires(nodejs, [javascript]).
skill_requires(rest_api, [nodejs, database_design]).
skill_requires(database_design, [sql]).
skill_requires(postgresql, [sql]).
skill_requires(mongodb, [database_design]).
skill_requires(aws, [linux]).
skill_requires(docker, [linux]).
skill_requires(kubernetes, [docker, aws]).
skill_requires(ethical_hacking, [networking]).
skill_requires(cryptography, [networking]).
skill_requires(system_design, [data_structures, algorithms, database_design]).
skill_requires(java, [data_structures]).

% career(CareerName, Domain, Level).
career(data_scientist, ai, advanced).
career(ml_engineer, ai, advanced).
career(nlp_engineer, ai, advanced).
career(frontend_developer, web, intermediate).
career(backend_developer, backend, intermediate).
career(full_stack_developer, web, advanced).
career(cloud_engineer, cloud, advanced).
career(devops_engineer, cloud, advanced).
career(database_administrator, database, intermediate).
career(cybersecurity_analyst, cybersecurity, advanced).

% Each career is described by the skills usually required for that role.
career_profile(data_scientist, [python, sql, statistics, machine_learning, data_structures]).
career_profile(ml_engineer, [python, machine_learning, deep_learning, linear_algebra, sql, docker]).
career_profile(nlp_engineer, [python, machine_learning, nlp, deep_learning, prompt_engineering]).
career_profile(frontend_developer, [html, css, javascript, react, git]).
career_profile(backend_developer, [java, nodejs, rest_api, sql, database_design, git]).
career_profile(full_stack_developer, [html, css, javascript, react, nodejs, rest_api, sql, database_design, git]).
career_profile(cloud_engineer, [linux, docker, aws, kubernetes, networking]).
career_profile(devops_engineer, [linux, docker, aws, kubernetes, git, system_design]).
career_profile(database_administrator, [sql, database_design, postgresql, mongodb, linux]).
career_profile(cybersecurity_analyst, [linux, networking, ethical_hacking, cryptography, python]).

% Multiple user profiles support testing and expert-system backtracking.
user_profile(rakesh, [python, sql, html, css, javascript, statistics, git]).
user_profile(anita, [html, css, javascript, react, git]).
user_profile(rohan, [linux, docker, aws, networking, git]).
user_profile(meera, [sql, database_design, postgresql, mongodb, linux]).
user_profile(vikram, [python, statistics, machine_learning, linear_algebra, sql]).
user_profile(sana, [python, linux, networking, ethical_hacking]).
user_profile(arjun, [java, nodejs, rest_api, sql, database_design, git]).

% user_skill(User, Skill).
user_skill(User, Skill) :-
    user_profile(User, Skills),
    my_member(Skill, Skills).

% interest(User, Domain).
interest(rakesh, ai).
interest(rakesh, web).
interest(rakesh, database).
interest(anita, web).
interest(rohan, cloud).
interest(rohan, cybersecurity).
interest(meera, database).
interest(vikram, ai).
interest(sana, cybersecurity).
interest(sana, cloud).
interest(arjun, backend).
interest(arjun, database).

% goal(User, Career).
goal(rakesh, data_scientist).
goal(anita, frontend_developer).
goal(rohan, cloud_engineer).
goal(meera, database_administrator).
goal(vikram, ml_engineer).
goal(sana, cybersecurity_analyst).
goal(arjun, backend_developer).

% project(ProjectName, Domain, Difficulty).
project(spam_classifier, ai, intermediate).
project(resume_screening_bot, ai, intermediate).
project(sentiment_dashboard, ai, advanced).
project(chatbot_nlp, ai, advanced).
project(image_classifier, ai, advanced).
project(portfolio_website, web, beginner).
project(task_manager_api, backend, intermediate).
project(ecommerce_frontend, web, intermediate).
project(cloud_deployment_pipeline, cloud, advanced).
project(kubernetes_log_monitor, cloud, advanced).
project(secure_password_auditor, cybersecurity, intermediate).
project(network_scanner, cybersecurity, advanced).
project(database_analytics_dashboard, database, intermediate).
project(full_stack_crm, web, advanced).

project_profile(spam_classifier, [python, statistics, machine_learning]).
project_profile(resume_screening_bot, [python, nlp, sql]).
project_profile(sentiment_dashboard, [python, nlp, sql, react]).
project_profile(chatbot_nlp, [python, nlp, deep_learning, prompt_engineering]).
project_profile(image_classifier, [python, computer_vision, deep_learning]).
project_profile(portfolio_website, [html, css, javascript, git]).
project_profile(task_manager_api, [nodejs, rest_api, sql, database_design]).
project_profile(ecommerce_frontend, [html, css, javascript, react]).
project_profile(cloud_deployment_pipeline, [linux, docker, aws, git]).
project_profile(kubernetes_log_monitor, [linux, docker, aws, kubernetes]).
project_profile(secure_password_auditor, [python, cryptography, linux]).
project_profile(network_scanner, [python, networking, ethical_hacking]).
project_profile(database_analytics_dashboard, [sql, postgresql, react]).
project_profile(full_stack_crm, [html, css, javascript, react, nodejs, rest_api, sql]).

% -----------------------------------------
% UTILITY PREDICATES
% -----------------------------------------

my_member(Item, [Item|_]).
my_member(Item, [_|Tail]) :-
    my_member(Item, Tail).

my_append([], List, List).
my_append([Head|Tail], List, [Head|Result]) :-
    my_append(Tail, List, Result).

my_length([], 0).
my_length([_|Tail], Length) :-
    my_length(Tail, TailLength),
    Length is TailLength + 1.

my_reverse(List, Reversed) :-
    my_reverse_acc(List, [], Reversed).

my_reverse_acc([], Accumulator, Accumulator).
my_reverse_acc([Head|Tail], Accumulator, Reversed) :-
    my_reverse_acc(Tail, [Head|Accumulator], Reversed).

my_remove_duplicates([], []).
my_remove_duplicates([Head|Tail], Result) :-
    my_member(Head, Tail),
    !,
    my_remove_duplicates(Tail, Result).
my_remove_duplicates([Head|Tail], [Head|Result]) :-
    my_remove_duplicates(Tail, Result).

% Preserves left-to-right order by combining reverse and duplicate removal.
my_unique(List, Unique) :-
    my_reverse(List, Reversed),
    my_remove_duplicates(Reversed, ReversedUnique),
    my_reverse(ReversedUnique, Unique).

% -----------------------------------------
% RECOMMENDATION ENGINE
% -----------------------------------------

% missing_skill/3 uses negation-as-failure (\+) to mean that the system cannot
% prove the user already has the career skill in the current knowledge base.
missing_skill(User, Career, Skill) :-
    career_profile(Career, Skills),
    my_member(Skill, Skills),
    \+ user_skill(User, Skill).

% The dependency traversal is cycle-safe. Each search carries a visited list so
% the same skill is never expanded twice on one proof path. all_requirements/2
% remains the public interface and still supports natural backtracking.
all_requirements(Skill, Requirement) :-
    skill(Requirement, _, _, _),
    Skill \= Requirement,
    requirement_reachable_once(Skill, Requirement).

% The cut in requirement_reachable_once/2 keeps all_requirements/2 duplicate-free
% for a fixed Requirement. Backtracking still happens over different candidate
% requirements because enumeration is performed outside this helper.
requirement_reachable_once(Skill, Requirement) :-
    requirement_reachable(Skill, Requirement, [Skill]),
    !.

requirement_reachable(Current, Requirement, Visited) :-
    skill_requires(Current, DirectRequirements),
    my_member(NextSkill, DirectRequirements),
    \+ my_member(NextSkill, Visited),
    (
        Requirement = NextSkill
    ;
        requirement_reachable(NextSkill, Requirement, [NextSkill|Visited])
    ).

prerequisites_satisfied(_, Skill) :-
    \+ skill_requires(Skill, _),
    !.
prerequisites_satisfied(User, Skill) :-
    skill_requires(Skill, Requirements),
    user_has_all(User, Requirements).

user_has_all(_, []).
user_has_all(User, [Skill|Rest]) :-
    user_skill(User, Skill),
    user_has_all(User, Rest).

% recommend_reason/3 keeps the explanation layer small and easy to present.
recommend_reason(User, Skill, missing_goal_skill(Career)) :-
    goal(User, Career),
    roadmap(User, Career, Path),
    my_member(Skill, Path),
    \+ user_skill(User, Skill).
recommend_reason(User, Skill, interest_match(Domain)) :-
    interest(User, Domain),
    skill(Skill, Domain, _, _),
    prerequisites_satisfied(User, Skill),
    \+ user_skill(User, Skill).

% recommend_skill/2 uses direct fact enumeration. Backtracking explores every
% candidate skill, while negation removes skills the user already knows.
recommend_skill(User, Skill) :-
    skill(Skill, _, _, _),
    \+ user_skill(User, Skill),
    skill_has_recommendation_reason(User, Skill).

% This cut keeps recommend_skill/2 from returning the same skill repeatedly when
% several explanation rules prove the same recommendation.
skill_has_recommendation_reason(User, Skill) :-
    recommend_reason(User, Skill, _),
    !.

career_match(User, Career, Matched, Total) :-
    career_profile(Career, Skills),
    count_known_skills(User, Skills, Matched),
    my_length(Skills, Total).

count_known_skills(_, [], 0).
count_known_skills(User, [Skill|Rest], Count) :-
    user_skill(User, Skill),
    !,
    count_known_skills(User, Rest, RestCount),
    Count is RestCount + 1.
count_known_skills(User, [_|Rest], Count) :-
    count_known_skills(User, Rest, Count).

has_domain_skill(User, Domain) :-
    user_skill(User, Skill),
    skill(Skill, Domain, _, _).

career_domain_relevance(User, Domain) :-
    interest(User, Domain),
    !.
career_domain_relevance(User, Domain) :-
    has_domain_skill(User, Domain),
    !.
career_domain_relevance(User, Domain) :-
    goal(User, Career),
    career(Career, Domain, _).

career_threshold(beginner, Matched, _) :-
    Matched >= 2.
career_threshold(intermediate, Matched, Total) :-
    Matched * 2 >= Total.
career_threshold(advanced, Matched, Total) :-
    Matched * 2 >= Total,
    Matched >= 3.

suitable_career(User, Career) :-
    career(Career, Domain, Level),
    career_match(User, Career, Matched, Total),
    Matched > 0,
    career_threshold(Level, Matched, Total),
    career_domain_relevance(User, Domain).

% -----------------------------------------
% RECURSIVE ROADMAP ENGINE
% -----------------------------------------

% The roadmap builder mirrors dependency expansion but carries a visited list.
% This keeps recursion finite in the presence of cyclic prerequisite graphs and
% still produces an ordered learning sequence by recursively unfolding missing
% prerequisites before the target skill.
roadmap(User, Career, Path) :-
    career_profile(Career, TargetSkills),
    roadmap_for_list(User, TargetSkills, [], RawPath),
    my_unique(RawPath, Path).

roadmap_for_list(_, [], _, []).
roadmap_for_list(User, [Skill|Rest], Visited, Path) :-
    roadmap_for_skill(User, Skill, Visited, SkillPath),
    roadmap_for_list(User, Rest, Visited, RestPath),
    my_append(SkillPath, RestPath, Path).

roadmap_for_skill(User, Skill, _, []) :-
    user_skill(User, Skill),
    !.
roadmap_for_skill(_, Skill, Visited, []) :-
    my_member(Skill, Visited),
    !.
roadmap_for_skill(User, Skill, Visited, Path) :-
    skill_requires(Skill, Requirements),
    !,
    roadmap_for_list(User, Requirements, [Skill|Visited], RequirementPath),
    my_append(RequirementPath, [Skill], Path).
roadmap_for_skill(_, Skill, _, [Skill]).

learning_path(User, Career, Skill) :-
    roadmap(User, Career, Path),
    my_member(Skill, Path).

% -----------------------------------------
% PROJECT RECOMMENDATION ENGINE
% -----------------------------------------

% user_has_any/2 is a small recursive helper for project recommendation.
user_has_any(User, [Skill|_]) :-
    user_skill(User, Skill),
    !.
user_has_any(User, [_|Rest]) :-
    user_has_any(User, Rest).

project_domain_relevance(User, Domain) :-
    interest(User, Domain),
    !.
project_domain_relevance(User, Domain) :-
    goal(User, Career),
    career(Career, Domain, _),
    !.
project_domain_relevance(User, Domain) :-
    has_domain_skill(User, Domain).

recommend_project(User, Project) :-
    project(Project, Domain, _),
    project_profile(Project, Skills),
    project_domain_relevance(User, Domain),
    user_has_any(User, Skills).

% -----------------------------------------
% TEST QUERIES
% -----------------------------------------

% ?- recommend_skill(rakesh, X).
% ?- recommend_reason(rakesh, X, Why).
% ?- missing_skill(rakesh, data_scientist, X).
% ?- suitable_career(rakesh, X).
% ?- all_requirements(nlp, X).
% ?- roadmap(rakesh, data_scientist, X).
% ?- learning_path(rakesh, data_scientist, X).
% ?- recommend_project(rakesh, X).
