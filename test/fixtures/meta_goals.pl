:- module(meta_goals, [p/1, q/1, r/1, guarded/1, each/2]).

:- meta_predicate guarded(0), each(1, ?).

%   One goal inside each meta-predicate argument Mutalog treats as a goal.

p(X) :-
    \+ a(X),
    call(a, X),
    once(a(X)),
    ignore(a(X)),
    forall(a(X), a(X)),
    findall(X, a(X), _),
    findall(X, a(X), _, []),
    aggregate_all(count, a(X), _),
    aggregate_all(count, X, a(X), _),
    catch(a(X), _, a(X)),
    setup_call_cleanup(a(X), a(X), a(X)),
    call_cleanup(a(X), a(X)),
    with_output_to(string(_), a(X)),
    limit(1, a(X)),
    offset(1, a(X)),
    order_by([asc(X)], a(X)),
    distinct(a(X)),
    distinct(X, a(X)),
    call_with_time_limit(1, a(X)),
    call_with_depth_limit(a(X), 10, _),
    call_with_inference_limit(a(X), 100, _),
    snapshot(a(X)),
    transaction(a(X)).

%   A soft cut is not a cut: the first clause can take an inserted one.

q(X) :- a(X), ( a(X) *-> true ; true ).
q(_).

%   One goal under each kind of meta argument that is not a plain goal
%   of the table: Var^Goal, built-ins, a lambda body, a declared one.

r(X) :-
    setof(X, Y^a(Y), _),
    bagof(X, a(X), _),
    aggregate(count, Y^a(Y), _),
    with_mutex(m, a(X)),
    catch_with_backtrace(a(X), _, a(X)),
    findnsols(1, X, a(X), _),
    maplist([Y]>>a(Y), [X]),
    foldl([Y,A0,A]>>(a(Y), A = A0), [X], 0, _),
    include(\Y^a(Y), [X], _),
    maplist(\[Y]^a(Y), [X]),
    maplist([X]/(\Y^a(Y)), [X]),
    aggregate(count, X, Y^a(Y), _),
    rdf_transaction(a(X)),
    exclude([Y]>>a(Y), [X], _),
    partition([Y]>>a(Y), [X], _, _),
    partition([Y,O]>>(a(Y), O = (=)), [X], _, _, _),
    convlist([Y,Y]>>a(Y), [X], _),
    maplist(_, [X]),
    setof(X, _, _),
    guarded(a(X)),
    each([Y]>>a(Y), [X]),
    each(plus(1), [X]),
    findall(A/(\B^a(B)), a(A), _),
    foreach(a(X), a(X)),
    concurrent_forall(a(X), a(X)).

guarded(G) :- call(G).

each(G, L) :- maplist(G, L).

a(1).
