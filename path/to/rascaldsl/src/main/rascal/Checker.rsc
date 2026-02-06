module Checker

import Syntax;
 
extend analysis::typepal::TypePal;
import ParseTree;
import String;

data IdRole = personId();

data AType = personType();

data DefInfo(list[Person] person = []);

data Person = person(str role = "Employee", int age = 0);

public TModel modulesTModelFromTree(Tree pt) {
    if (pt has top) pt = pt.top;
    TypePalConfig a = getModulesConfig();
    c = newCollector("collectAndSolve", pt, a);
    collect(pt, c);
    return newSolver(pt, c.run()).run();
}
