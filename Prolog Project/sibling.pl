% ข้อเท็จจริงเกี่ยวกับบุคคล (name, gender, age, father, mother)
person(john, male, 25, bob, magaret).
person(sarah, female, 22, bob, magaret).
person(magaret, female, 50, joseph, carol).
person(cooper, male, 30, evan, sofia).

% กฎสำหรับการเป็นพี่น้องกัน (siblings)
sibling(PersonA, PersonB) :-
    person(PersonA, _, _, Father, Mother),
    person(PersonB, _, _, Father, Mother),
    PersonA \= PersonB.

% ฟังก์ชันตรวจสอบว่าใครแก่กว่า
older(PersonA, PersonB) :-
    person(PersonA, _, AgeA, _, _),
    person(PersonB, _, AgeB, _, _),
    AgeA > AgeB.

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
    halt.
