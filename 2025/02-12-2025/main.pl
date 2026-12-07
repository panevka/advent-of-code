% Go over a list (number split into chars):
% - if list has uneven number of elements then it is not the "invalid id"
% - otherwise:
% - iterate over elements - take first one and check if the list contains another 1 same
% - if the list does then delete these two and iterate again
% - if the list is empty at the end then it is a fake id

read_file(File) :-
	open(File, read, Stream),
	get_char(Stream, Char1),
	process_stream(Char1, Stream),
	close(Stream).

process_stream(end_of_file, _) :- !.

process_stream(Char, Stream) :-
	write(Char),
	get_char(Stream, Char2),
	process_stream(Char2, Stream).

% has_duplicates(RangeStart, RangeEnd) :- 
%
% is_invalid_id([Head | Tail]) :-
% 	count(Head, [Head | Tail], HeadCount),
% 	even(HeadCount),
% 	exclude(Head, Tail, FilteredList),
% 	is_invalid_id(FilteredList).
% count occurrences of Element in List
% count(_, [], 0).
% count(E, [E|T], N) :- count(E, T, N1), N is N1 + 1.
% count(E, [H|T], N) :- E \= H, count(E, T, N).

% invalid ID: all numbers appear even number of times
% is_invalid_id([]).
%
is_invalid_id([]).
is_invalid_id([H|T]) :-
	% 0 is list_length([H|T], Len) mod 2.
    count([H|T], H, Count),
    % count([H|T], H, Count),
    % count([H|T], H, Count),
    0 is Count mod 2,
    remover(H, T, Rest),
    is_invalid_id(Rest).


is_invalid(String) :-
	string_to_list(String, List),
	list_length(List, Len),
	0 is Len mod 2,
	is_invalid_id(List).

string_to_list(String, List) :- 
	atom_chars(String, List).
	
	

% is_invalid_id([]).
% is_invalid_id([H|T]) :-
%     count([H|T], H, Count),
%     0 is Count mod 2,
%     remover(H, T, Rest),
%     is_invalid_id(Rest).

list_length([]     , 0 ).
list_length([_|Xs] , L ) :- list_length(Xs,N) , L is N+1 .

count([],X,0).
count([X|T],X,Y):- count(T,X,Z), Y is 1+Z.
count([X1|T],X,Z):- X1\=X,count(T,X,Z).

remover( _, [], []).
remover( R, [R|T], T2) :- remover( R, T, T2).
remover( R, [H|T], [H|T2]) :- H \= R, remover( R, T, T2).

split_list_into_lens(Len, Lst, Lsts) :-
    must_be(positive_integer, Len),
    split_list_into_lens_(Lst, Len, Lsts).

split_list_into_lens_([], _, []).
split_list_into_lens_([H|T], Len, [LstSplit|Lsts]) :-
    (   length(LstSplit, Len),
        append(LstSplit, LstRemainder, [H|T]) -> true
    ;   LstSplit = [H|T], 
        length(LstSplit, LenSplitFinal),
        LenSplitFinal < Len,
        LstRemainder = [] ),
    split_list_into_lens_(LstRemainder, Len, Lsts).


% exclude_element_from_list(ElementToExclude, [Head|Tail], NewList)
% 	Head == ElementToExclude,
% 	exc
	% NewList = 
	
	

% write_list

% all_numbers_occur_twice(String) :- 
% 	% atom_codes(A, String),
% 	atom_chars(A, Chars),
% 	.
% Prz
