
% ข้อเท็จจริงเกี่ยวกับบุคคล (name, gender, age, father, mother)
person(john, male, 25, bob, magaret).
person(sarah, female, 22, bob, magaret).
person(magaret, female, 50, joseph, carol).
person(bob, male, 52, frank, emily).
person(cooper, male, 30, evan, sofia).

% ปู่ ย่า ตา ยาย
person(joseph, male, 75, unknown, unknown).
person(carol, female, 73, unknown, unknown).
person(frank, male, 78, unknown, unknown).
person(emily, female, 76, unknown, unknown).
person(evan, male, 60, george, helen).
person(sofia, female, 58, unknown, unknown).
person(george, male, 80, unknown, unknown).
person(helen, female, 79, unknown, unknown).

% กฎ: เป็นพี่น้องกัน
sibling(PersonA, PersonB) :-
    person(PersonA, _, _, Father, Mother),
    person(PersonB, _, _, Father, Mother),
    PersonA \= PersonB.

% กฎ: ใครแก่กว่า
older(PersonA, PersonB) :-
    person(PersonA, _, AgeA, _, _),
    person(PersonB, _, AgeB, _, _),
    AgeA > AgeB.

% กฎ: ปู่ ย่า ตา ยาย โดยแยกบทบาท
grandfather(Grandfather, Grandchild) :-
    person(Grandchild, _, _, Father, Mother),
    (
        person(Father, _, _, Grandfather, _);
        person(Father, _, _, _, Grandfather);
        person(Mother, _, _, Grandfather, _);
        person(Mother, _, _, _, Grandfather)
    ),
    person(Grandfather, male, _, _, _).

grandmother(Grandmother, Grandchild) :-
    person(Grandchild, _, _, Father, Mother),
    (
        person(Father, _, _, Grandmother, _);
        person(Father, _, _, _, Grandmother);
        person(Mother, _, _, Grandmother, _);
        person(Mother, _, _, _, Grandmother)
    ),
    person(Grandmother, female, _, _, _).

% กฎ: บทบาทปู่ย่าตายาย
role_of_grandparent(Grandparent, Grandchild, Role) :-
    grandfather(Grandparent, Grandchild),
    (
        (person(Grandchild, _, _, Father, _), person(Father, _, _, Grandparent, _)) -> Role = 'paternal grandfather';
        (person(Grandchild, _, _, _, Mother), person(Mother, _, _, Grandparent, _)) -> Role = 'maternal grandfather'
    );
    grandmother(Grandparent, Grandchild),
    (
        (person(Grandchild, _, _, Father, _), person(Father, _, _, _, Grandparent)) -> Role = 'paternal grandmother';
        (person(Grandchild, _, _, _, Mother), person(Mother, _, _, _, Grandparent)) -> Role = 'maternal grandmother'
    ).

% เริ่มต้นโปรแกรม
:- initialization(main).

main :-
    ( sibling(sarah, john) ->
        write('Sarah and John are siblings'), nl;
        write('Sarah and John are NOT siblings'), nl
    ),
    ( older(john, sarah) ->
        write('John is older than Sarah'), nl;
        write('John is NOT older than Sarah'), nl
    ),
    write('John\'s grandparents:'), nl,
    forall(role_of_grandparent(GP, john, Role),
        (write('- '), write(GP), write(' is John\'s '), write(Role), nl)
    ),
    halt.
